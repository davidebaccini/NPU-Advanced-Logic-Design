#include "npu_fsm.h"
#include "npu_4n.h"
#include <stddef.h>

void npu_fsm_init(npu_fsm_t *fsm, UINTPTR base_addr)
{
    u32 i;

    if (fsm == NULL) {
        return;
    }

    fsm->base_addr  = base_addr;
    fsm->state      = NPU_FSM_IDLE;
    fsm->step_idx   = 0U;
    fsm->num_inputs = 0U;
    fsm->inputs     = NULL;
    fsm->weights    = NULL;
    fsm->biases     = NULL;
    fsm->error_code = 0;

    for (i = 0U; i < NPU_NEURONS_PER_CORE; i++) {
        fsm->outputs[i] = 0;
    }
}

int npu_fsm_start(npu_fsm_t *fsm,
                  u32 num_inputs,
                  const s8 *inputs,
                  const s8 weights[NPU_NEURONS_PER_CORE][NPU_MAX_INPUTS],
                  const s32 biases[NPU_NEURONS_PER_CORE])
{
    u32 i;

    if (fsm == NULL) {
        return -1;
    }

    if (fsm->base_addr == (UINTPTR)0U ||
        inputs == NULL ||
        weights == NULL ||
        biases == NULL ||
        num_inputs == 0U ||
        num_inputs > NPU_MAX_INPUTS) {
        fsm->state      = NPU_FSM_ERROR;
        fsm->error_code = -1;
        return -1;
    }

    fsm->step_idx   = 0U;
    fsm->num_inputs = num_inputs;
    fsm->inputs     = inputs;
    fsm->weights    = weights;
    fsm->biases     = biases;
    fsm->error_code = 0;

    for (i = 0U; i < NPU_NEURONS_PER_CORE; i++) {
        fsm->outputs[i] = 0;
    }

    fsm->state = NPU_FSM_RESET;
    return 0;
}

npu_fsm_state_t npu_fsm_tick(npu_fsm_t *fsm)
{
    u32 k;

    if (fsm == NULL) {
        return NPU_FSM_ERROR;
    }

    switch (fsm->state) {
    case NPU_FSM_IDLE:
    case NPU_FSM_DONE:
    case NPU_FSM_ERROR:
        break;

    case NPU_FSM_RESET:
        /* Assert synchronous reset (CTRL[0]=0), then enable NPU (CTRL[0]=1) */
        NPU_4N_Reset(fsm->base_addr);
        NPU_4N_Enable(fsm->base_addr);
        fsm->state = NPU_FSM_LOAD_BIAS;
        break;

    case NPU_FSM_LOAD_BIAS:
        NPU_4N_SetBiases(fsm->base_addr,
                         fsm->biases[0],
                         fsm->biases[1],
                         fsm->biases[2],
                         fsm->biases[3]);
        fsm->step_idx = 0U;
        fsm->state    = NPU_FSM_STREAM_MAC;
        break;

    case NPU_FSM_STREAM_MAC:
        if (fsm->step_idx < fsm->num_inputs) {
            k = fsm->step_idx;
            NPU_4N_Step(fsm->base_addr,
                        fsm->inputs[k],
                        fsm->weights[0][k],
                        fsm->weights[1][k],
                        fsm->weights[2][k],
                        fsm->weights[3][k]);
            fsm->step_idx++;
            if (fsm->step_idx >= fsm->num_inputs) {
                fsm->state = NPU_FSM_READ_OUT;
            }
        } else {
            fsm->state = NPU_FSM_READ_OUT;
        }
        break;

    case NPU_FSM_READ_OUT:
        /* Hardware holds BVALID until the DSP48E1 pipeline settles, so RES0..3 are ready */
        NPU_4N_ReadResults(fsm->base_addr, fsm->outputs);
        fsm->state = NPU_FSM_DONE;
        break;

    default:
        fsm->error_code = -2;
        fsm->state      = NPU_FSM_ERROR;
        break;
    }

    return fsm->state;
}

int npu_fsm_run_blocking(npu_fsm_t *fsm)
{
    if (fsm == NULL) {
        return -1;
    }

    if (fsm->state == NPU_FSM_IDLE) {
        fsm->error_code = -3;
        fsm->state      = NPU_FSM_ERROR;
        return fsm->error_code;
    }

    while (fsm->state != NPU_FSM_DONE && fsm->state != NPU_FSM_ERROR) {
        npu_fsm_tick(fsm);
    }

    return (fsm->state == NPU_FSM_DONE) ? 0 : fsm->error_code;
}

int npu_fsm_selftest(UINTPTR base_addr)
{
    npu_fsm_t fsm;
    u32 readback;
    s32 results[NPU_NEURONS_PER_CORE];
    const s8 x_vec[2] = { 4, -3 };
    const s8 w_mat[NPU_NEURONS_PER_CORE][NPU_MAX_INPUTS] = {
        {  3,  -2 },
        {  2, -10 },
        { -5,  -8 },
        { -1,   4 }
    };
    const s32 b_vec[NPU_NEURONS_PER_CORE] = { 10, -20, 0, 5 };

    if (base_addr == (UINTPTR)0U) {
        return -1;
    }

    /* 1. Verify AXI4-Lite SCRATCH register (offset 0x0C) R/W */
    NPU_4N_mWriteReg(base_addr, NPU_4N_npu_4n_SLV_REG3_OFFSET, 0xA55A1234U);
    readback = NPU_4N_mReadReg(base_addr, NPU_4N_npu_4n_SLV_REG3_OFFSET);
    if (readback != 0xA55A1234U) {
        return -10;
    }

    NPU_4N_mWriteReg(base_addr, NPU_4N_npu_4n_SLV_REG3_OFFSET, 0x5AA5FEDCU);
    readback = NPU_4N_mReadReg(base_addr, NPU_4N_npu_4n_SLV_REG3_OFFSET);
    if (readback != 0x5AA5FEDCU) {
        return -11;
    }

    /*
     * 2. Verify Step 1 + Step 2 MAC & ReLU sequence matching npu_4n_selftest.c:
     *    b = [10, -20, 0, 5]
     *    Step 1: x = 4, w = [3, 2, -5, -1]
     *            acc = [22, -12, -20, 1] -> ReLU = [22, 0, 0, 1]
     */
    NPU_4N_Reset(base_addr);
    NPU_4N_Enable(base_addr);
    NPU_4N_SetBiases(base_addr, b_vec[0], b_vec[1], b_vec[2], b_vec[3]);
    NPU_4N_Step(base_addr, x_vec[0], w_mat[0][0], w_mat[1][0], w_mat[2][0], w_mat[3][0]);
    NPU_4N_ReadResults(base_addr, results);
    if (results[0] != 22 || results[1] != 0 || results[2] != 0 || results[3] != 1) {
        return -12;
    }

    /*
     *    Step 2: x = -3, w = [-2, -10, -8, 4]
     *            acc = [28, 18, 4, -11] -> ReLU = [28, 18, 4, 0]
     */
    NPU_4N_Step(base_addr, x_vec[1], w_mat[0][1], w_mat[1][1], w_mat[2][1], w_mat[3][1]);
    NPU_4N_ReadResults(base_addr, results);
    if (results[0] != 28 || results[1] != 18 || results[2] != 4 || results[3] != 0) {
        return -13;
    }

    /* 3. Verify the same 2-input sequence executed through the FSM driver */
    npu_fsm_init(&fsm, base_addr);
    if (npu_fsm_start(&fsm, 2U, x_vec, w_mat, b_vec) != 0) {
        return -14;
    }
    if (npu_fsm_run_blocking(&fsm) != 0) {
        return -15;
    }
    if (fsm.outputs[0] != 28 || fsm.outputs[1] != 18 ||
        fsm.outputs[2] != 4  || fsm.outputs[3] != 0) {
        return -16;
    }

    /* 4. Verify synchronous reset clears all outputs */
    NPU_4N_Reset(base_addr);
    NPU_4N_ReadResults(base_addr, results);
    if (results[0] != 0 || results[1] != 0 || results[2] != 0 || results[3] != 0) {
        return -17;
    }

    return 0;
}

const char *npu_fsm_state_name(npu_fsm_state_t state)
{
    switch (state) {
    case NPU_FSM_IDLE:       return "IDLE";
    case NPU_FSM_RESET:      return "RESET";
    case NPU_FSM_LOAD_BIAS:  return "LOAD_BIAS";
    case NPU_FSM_STREAM_MAC: return "STREAM_MAC";
    case NPU_FSM_READ_OUT:   return "READ_OUT";
    case NPU_FSM_DONE:       return "DONE";
    case NPU_FSM_ERROR:      return "ERROR";
    default:                 return "UNKNOWN";
    }
}
