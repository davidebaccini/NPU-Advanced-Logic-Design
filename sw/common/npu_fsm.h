#ifndef NPU_FSM_H
#define NPU_FSM_H

#include "npu_dualcore_ipc.h"
#include "xil_types.h"

/**
 * Explicit hardware-control FSM states for driving a 4-neuron npu_4n peripheral
 * over AXI4-Lite.
 */
typedef enum {
    NPU_FSM_IDLE       = 0,
    NPU_FSM_RESET      = 1,
    NPU_FSM_LOAD_BIAS  = 2,
    NPU_FSM_STREAM_MAC = 3,
    NPU_FSM_READ_OUT   = 4,
    NPU_FSM_DONE       = 5,
    NPU_FSM_ERROR      = 6
} npu_fsm_state_t;

/**
 * Per-core FSM instance context.
 */
typedef struct {
    UINTPTR base_addr;
    npu_fsm_state_t state;
    u32 step_idx;
    u32 num_inputs;
    const s8 *inputs;
    const s8 (*weights)[NPU_MAX_INPUTS];
    const s32 *biases;
    s32 outputs[NPU_NEURONS_PER_CORE];
    s32 error_code;
} npu_fsm_t;

/** Initialize an NPU FSM context bound to a specific npu_4n AXI base address. */
void npu_fsm_init(npu_fsm_t *fsm, UINTPTR base_addr);

/** Validate layer parameters and arm the FSM starting at NPU_FSM_RESET. */
int npu_fsm_start(npu_fsm_t *fsm,
                  u32 num_inputs,
                  const s8 *inputs,
                  const s8 weights[NPU_NEURONS_PER_CORE][NPU_MAX_INPUTS],
                  const s32 biases[NPU_NEURONS_PER_CORE]);

/** Advance the FSM by one state transition and perform its AXI4-Lite I/O. */
npu_fsm_state_t npu_fsm_tick(npu_fsm_t *fsm);

/** Run the FSM until NPU_FSM_DONE or NPU_FSM_ERROR; returns 0 on success. */
int npu_fsm_run_blocking(npu_fsm_t *fsm);

/**
 * Silent hardware self-test (safe to call from CPU1 without UART access).
 * Tests SCRATCH R/W and multi-step signed MAC + ReLU vectors.
 * Returns 0 on pass or a negative error code on failure.
 */
int npu_fsm_selftest(UINTPTR base_addr);

/** Return a human-readable string for an FSM state. */
const char *npu_fsm_state_name(npu_fsm_state_t state);

#endif /* NPU_FSM_H */
