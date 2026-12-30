#include "xil_mmu.h"
#include "xpseudo_asm.h"
#include "xtime_l.h"
#include "npu_dualcore_ipc.h"
#include "npu_fsm.h"

/*
 * Core 1 (ps7_cortexa9_1) Bare-Metal AMP Worker
 *   - Owns npu_4n_1 at 0x43C1_0000 (Hardware Neurons 4..7)
 *   - Does NOT touch UART, L2CC, or SCU global setup (compiled with -DUSE_AMP=1)
 *   - Receives layer jobs from Core 0 via non-cacheable shared DDR (0x1FF0_0000)
 */
int main(void)
{
    volatile npu_ipc_t *ipc = NPU_IPC;
    npu_fsm_t fsm;
    u32 last_seq = 0U;
    s8 local_inputs[NPU_MAX_INPUTS];
    s8 local_weights[NPU_NEURONS_PER_CORE][NPU_MAX_INPUTS];
    s32 local_biases[NPU_NEURONS_PER_CORE];

    /* Map the 1 MB shared IPC DDR section as non-cacheable before accessing it */
    Xil_SetTlbAttributes(SHARED_MEM_BASE, NORM_NONCACHE);

    npu_fsm_init(&fsm, NPU_CPU1_BASEADDR);

    /* Wait until Core 0 finishes clearing and initializing the shared IPC block */
    while (ipc->cpu0_magic != IPC_CPU0_MAGIC) {
        dmb();
    }

    ipc->done_seq       = 0U;
    ipc->status         = 0;
    ipc->cpu1_fsm_state = (u32)NPU_FSM_IDLE;
    dsb();
    ipc->cpu1_ready     = IPC_CPU1_READY_MAGIC;
    dsb();

    while (1) {
        u32 seq;
        u32 cmd;
        XTime t0 = 0ULL;
        XTime t1 = 0ULL;
        s32 rc = 0;

        /* Wait for a new sequence number from Core 0 */
        while (ipc->job_seq == last_seq) {
            dmb();
        }

        seq = ipc->job_seq;
        cmd = ipc->cmd;
        dmb();

        /* Read-only access to the shared Zynq Global Timer (never call XTime_SetTime) */
        XTime_GetTime(&t0);

        if (cmd == (u32)IPC_CMD_SELFTEST) {
            rc = npu_fsm_selftest(NPU_CPU1_BASEADDR);
            ipc->cpu1_fsm_state = (u32)((rc == 0) ? NPU_FSM_DONE : NPU_FSM_ERROR);
        } else if (cmd == (u32)IPC_CMD_RUN_LAYER) {
            u32 n_in = ipc->num_inputs;
            u32 k;
            u32 n;

            if (n_in == 0U || n_in > NPU_MAX_INPUTS) {
                rc = -2;
                fsm.state = NPU_FSM_ERROR;
            } else {
                for (k = 0U; k < n_in; k++) {
                    local_inputs[k] = ipc->inputs[k];
                }
                for (n = 0U; n < NPU_NEURONS_PER_CORE; n++) {
                    local_biases[n] = ipc->biases_core1[n];
                    for (k = 0U; k < n_in; k++) {
                        local_weights[n][k] = ipc->weights_core1[n][k];
                    }
                }

                rc = npu_fsm_start(&fsm, n_in, local_inputs, local_weights, local_biases);
                if (rc == 0) {
                    while (fsm.state != NPU_FSM_DONE && fsm.state != NPU_FSM_ERROR) {
                        ipc->cpu1_fsm_state = (u32)fsm.state;
                        npu_fsm_tick(&fsm);
                    }
                    rc = (fsm.state == NPU_FSM_DONE) ? 0 : fsm.error_code;
                }

                if (rc == 0) {
                    for (n = 0U; n < NPU_NEURONS_PER_CORE; n++) {
                        ipc->results_core1[n] = fsm.outputs[n];
                    }
                }
            }
        } else {
            rc = -99;
        }

        XTime_GetTime(&t1);

        ipc->status         = rc;
        ipc->cpu1_ticks     = (u64)(t1 - t0);
        ipc->cpu1_fsm_state = (u32)fsm.state;
        dsb();
        ipc->done_seq       = seq;
        dsb();

        last_seq = seq;
    }

    return 0;
}
