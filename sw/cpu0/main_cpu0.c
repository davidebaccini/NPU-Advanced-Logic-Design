#include "xil_printf.h"
#include "xil_io.h"
#include "xil_mmu.h"
#include "xil_cache.h"
#include "xpseudo_asm.h"
#include "xtime_l.h"
#include "sleep.h"
#include "npu_dualcore_ipc.h"
#include "npu_fsm.h"

/*
 * Core 0 (ps7_cortexa9_0) Master Coordinator
 *   - Owns npu_4n_0 at 0x43C0_0000 (Hardware Neurons 0..3)
 *   - Owns UART1 console, orchestrates Core 1 (npu_4n_1 at 0x43C1_0000, Neurons 4..7)
 *   - Verifies all 8 hardware outputs against a pure-C golden model
 */

static void ipc_clear(volatile npu_ipc_t *ipc)
{
    u32 i;
    u32 k;

    ipc->cpu0_magic     = 0U;
    ipc->cpu1_ready     = 0U;
    ipc->cmd            = (u32)IPC_CMD_NOP;
    ipc->job_seq        = 0U;
    ipc->done_seq       = 0U;
    ipc->status         = 0;
    ipc->cpu1_fsm_state = (u32)NPU_FSM_IDLE;
    ipc->num_inputs     = 0U;
    ipc->cpu1_ticks     = 0ULL;

    for (i = 0U; i < NPU_MAX_INPUTS; i++) {
        ipc->inputs[i] = 0;
    }
    for (i = 0U; i < NPU_NEURONS_PER_CORE; i++) {
        ipc->biases_core1[i]  = 0;
        ipc->results_core1[i] = 0;
        for (k = 0U; k < NPU_MAX_INPUTS; k++) {
            ipc->weights_core1[i][k] = 0;
        }
    }
}

static void wakeup_cpu1(void)
{
    /* Write CPU1 entry address to Zynq bootrom wakeup vector (for QSPI/SD boot) */
    Xil_Out32(CPU1_WAKEUP_VECTOR_ADDR, CPU1_START_ADDR);
    Xil_DCacheFlushRange(CPU1_WAKEUP_VECTOR_ADDR, 4U);
    dsb();
    NPU_SEV();
}

static void wait_for_cpu1_ready(volatile npu_ipc_t *ipc)
{
    XTime t_start = 0ULL;
    XTime t_now   = 0ULL;
    u32 warned    = 0U;

    XTime_GetTime(&t_start);

    while (ipc->cpu1_ready != IPC_CPU1_READY_MAGIC) {
        dmb();
        XTime_GetTime(&t_now);
        if (warned == 0U && ((t_now - t_start) >= (5ULL * (u64)COUNTS_PER_SECOND))) {
            xil_printf("[CPU0] Waiting for CPU1 (npu_cpu1.elf on ps7_cortexa9_1)...\n\r");
            xil_printf("[CPU0] If running via JTAG, launch both npu_cpu0.elf and npu_cpu1.elf.\n\r");
            warned = 1U;
        }
        usleep(1000U);
    }

    xil_printf("[CPU0] CPU1 handshake complete (ready=0x%08X).\n\r",
               (unsigned int)ipc->cpu1_ready);
}

static int run_dualcore_selftest(volatile npu_ipc_t *ipc)
{
    u32 seq;
    int rc0;
    int rc1;

    xil_printf("\n--- Step 1: Dual-Core Parallel Hardware Self-Test ---\n\r");

    ipc->cmd = (u32)IPC_CMD_SELFTEST;
    dsb();
    seq = ipc->job_seq + 1U;
    ipc->job_seq = seq;
    dsb();
    NPU_SEV();

    /* Run Core 0 self-test in parallel with Core 1 */
    rc0 = npu_fsm_selftest(NPU_CPU0_BASEADDR);

    while (ipc->done_seq != seq) {
        dmb();
    }
    rc1 = (int)ipc->status;

    xil_printf("  npu_4n_0 (Core 0 @ 0x%08X): %s (rc=%d)\n\r",
               (unsigned int)NPU_CPU0_BASEADDR,
               (rc0 == 0) ? "PASS" : "FAIL",
               rc0);
    xil_printf("  npu_4n_1 (Core 1 @ 0x%08X): %s (rc=%d, %u timer ticks)\n\r",
               (unsigned int)NPU_CPU1_BASEADDR,
               (rc1 == 0) ? "PASS" : "FAIL",
               rc1,
               (unsigned int)ipc->cpu1_ticks);

    return (rc0 == 0 && rc1 == 0) ? 0 : -1;
}

static int run_8neuron_layer(volatile npu_ipc_t *ipc,
                             u32 num_inputs,
                             const s8 *inputs,
                             const s8 weights[NPU_TOTAL_NEURONS][NPU_MAX_INPUTS],
                             const s32 biases[NPU_TOTAL_NEURONS],
                             s32 outputs[NPU_TOTAL_NEURONS])
{
    npu_fsm_t fsm0;
    u32 k;
    u32 n;
    u32 seq;
    XTime t_start = 0ULL;
    XTime t_cpu0_end = 0ULL;
    XTime t_total_end = 0ULL;
    int rc0;
    int rc1;

    if (num_inputs == 0U || num_inputs > NPU_MAX_INPUTS) {
        return -1;
    }

    /* Stage inputs and Neuron 4..7 parameters into shared non-cacheable IPC */
    ipc->num_inputs = num_inputs;
    for (k = 0U; k < num_inputs; k++) {
        ipc->inputs[k] = inputs[k];
    }
    for (n = 0U; n < NPU_NEURONS_PER_CORE; n++) {
        ipc->biases_core1[n] = biases[NPU_NEURONS_PER_CORE + n];
        for (k = 0U; k < num_inputs; k++) {
            ipc->weights_core1[n][k] = weights[NPU_NEURONS_PER_CORE + n][k];
        }
    }

    dsb();
    ipc->cmd = (u32)IPC_CMD_RUN_LAYER;
    dsb();

    XTime_GetTime(&t_start);

    /* Trigger Core 1 (Neurons 4..7) */
    seq = ipc->job_seq + 1U;
    ipc->job_seq = seq;
    dsb();
    NPU_SEV();

    /* Simultaneously execute Core 0 FSM (Neurons 0..3) */
    npu_fsm_init(&fsm0, NPU_CPU0_BASEADDR);
    rc0 = npu_fsm_start(&fsm0, num_inputs, inputs, &weights[0], &biases[0]);
    if (rc0 == 0) {
        rc0 = npu_fsm_run_blocking(&fsm0);
    }
    XTime_GetTime(&t_cpu0_end);

    /* Wait for Core 1 completion */
    while (ipc->done_seq != seq) {
        dmb();
    }
    XTime_GetTime(&t_total_end);
    rc1 = (int)ipc->status;

    for (n = 0U; n < NPU_NEURONS_PER_CORE; n++) {
        outputs[n] = fsm0.outputs[n];
        outputs[NPU_NEURONS_PER_CORE + n] = ipc->results_core1[n];
    }

    xil_printf("  Timing (Global Timer @ %u Hz): Core0=%u ticks, Core1=%u ticks, ParallelWall=%u ticks\n\r",
               (unsigned int)COUNTS_PER_SECOND,
               (unsigned int)(t_cpu0_end - t_start),
               (unsigned int)ipc->cpu1_ticks,
               (unsigned int)(t_total_end - t_start));

    if (rc0 != 0 || rc1 != 0) {
        xil_printf("  ERROR: Core0 rc=%d (%s), Core1 rc=%d (state=%s)\n\r",
                   rc0,
                   npu_fsm_state_name(fsm0.state),
                   rc1,
                   npu_fsm_state_name((npu_fsm_state_t)ipc->cpu1_fsm_state));
        return -1;
    }

    return 0;
}

static void golden_8neuron_layer(u32 num_inputs,
                                 const s8 *inputs,
                                 const s8 weights[NPU_TOTAL_NEURONS][NPU_MAX_INPUTS],
                                 const s32 biases[NPU_TOTAL_NEURONS],
                                 s32 golden[NPU_TOTAL_NEURONS])
{
    u32 n;
    u32 k;

    for (n = 0U; n < NPU_TOTAL_NEURONS; n++) {
        s32 acc = biases[n];
        for (k = 0U; k < num_inputs; k++) {
            acc += ((s32)inputs[k]) * ((s32)weights[n][k]);
        }
        golden[n] = (acc < 0) ? 0 : acc;
    }
}

static s8 quantize_relu_to_int8(s32 val, u32 rshift)
{
    s32 scaled;

    if (val <= 0) {
        return 0;
    }

    scaled = val >> rshift;
    if (scaled > 127) {
        scaled = 127;
    }
    return (s8)scaled;
}

static int verify_layer_outputs(const char *label,
                                  const s32 actual[NPU_TOTAL_NEURONS],
                                  const s32 golden[NPU_TOTAL_NEURONS])
{
    u32 n;
    int mismatches = 0;

    xil_printf("  %s results (Core0: N0..3, Core1: N4..7):\n\r", label);
    for (n = 0U; n < NPU_TOTAL_NEURONS; n++) {
        const char *owner = (n < NPU_NEURONS_PER_CORE) ? "CPU0/npu_4n_0" : "CPU1/npu_4n_1";
        int ok = (actual[n] == golden[n]);
        if (!ok) {
            mismatches++;
        }
        xil_printf("    Neuron %u (%s): hw=%d, golden=%d [%s]\n\r",
                   (unsigned int)n,
                   owner,
                   (int)actual[n],
                   (int)golden[n],
                   ok ? "OK" : "MISMATCH");
    }

    return (mismatches == 0) ? 0 : -1;
}

int main(void)
{
    volatile npu_ipc_t *ipc = NPU_IPC;
    s32 layer1_out[NPU_TOTAL_NEURONS];
    s32 layer1_gold[NPU_TOTAL_NEURONS];
    s8  layer2_in[NPU_MAX_INPUTS];
    s32 layer2_out[NPU_TOTAL_NEURONS];
    s32 layer2_gold[NPU_TOTAL_NEURONS];
    u32 i;

    /* Layer 1: 4 inputs -> 8 hidden neurons (mixed signs + negative ReLU clamping on both cores) */
    const s8 layer1_in[4] = { 12, -5, 8, -10 };
    const s8 layer1_w[NPU_TOTAL_NEURONS][NPU_MAX_INPUTS] = {
        /* Core 0 (Neurons 0..3) */
        {  2, -4,  3,  1 }, /* 10 + (24 + 20 + 24 - 10) = 68 */
        { -3,  2, -5,  4 }, /* -20 + (-36 - 10 - 40 - 40) = -146 -> ReLU 0 */
        {  5,  1, -2, -6 }, /* 0 + (60 - 5 - 16 + 60) = 99 */
        { -1, -2,  4,  3 }, /* 15 + (-12 + 10 + 32 - 30) = 15 */
        /* Core 1 (Neurons 4..7) */
        {  4, -3,  2, -2 }, /* 5 + (48 + 15 + 16 + 20) = 104 */
        { -6,  1, -3,  5 }, /* 12 + (-72 - 5 - 24 - 50) = -139 -> ReLU 0 */
        {  1, -8,  6, -1 }, /* -15 + (12 + 40 + 48 + 10) = 95 */
        { -2,  4, -1, -3 }  /* -30 + (-24 - 20 - 8 + 30) = -52 -> ReLU 0 */
    };
    const s32 layer1_b[NPU_TOTAL_NEURONS] = {
        10, -20, 0, 15,
        5,  12, -15, -30
    };

    /* Layer 2: 8 quantized hidden outputs -> 8 output neurons */
    const s8 layer2_w[NPU_TOTAL_NEURONS][NPU_MAX_INPUTS] = {
        {  3,  1, -2,  4,  2, -1,  1,  3 },
        { -4,  2,  1, -3, -1,  5,  2, -2 },
        {  1, -5,  3,  2, -2,  1,  4, -1 },
        { -2, -1, -1,  5,  3,  2, -3,  4 },
        {  2,  3,  1, -4,  5, -2,  1, -3 },
        { -5, -2,  2,  1, -3,  4, -4,  2 },
        {  4, -1,  2,  3,  1, -3,  2,  1 },
        { -1,  4, -3, -2,  2,  1, -5,  2 }
    };
    const s32 layer2_b[NPU_TOTAL_NEURONS] = {
        -50, 200, 10, -40,
        25, 400, -100, 350
    };

    /* Map shared IPC DDR section as non-cacheable before accessing */
    Xil_SetTlbAttributes(SHARED_MEM_BASE, NORM_NONCACHE);

    xil_printf("\n==============================================================\n\r");
    xil_printf(" ZedBoard Dual-Core 8-Neuron NPU (AMP Bare-Metal C FSM)\n\r");
    xil_printf("   Core 0 (ps7_cortexa9_0) -> npu_4n_0 @ 0x%08X (N0..N3)\n\r",
               (unsigned int)NPU_CPU0_BASEADDR);
    xil_printf("   Core 1 (ps7_cortexa9_1) -> npu_4n_1 @ 0x%08X (N4..N7)\n\r",
               (unsigned int)NPU_CPU1_BASEADDR);
    xil_printf("   Shared IPC (NONCACHE)   -> 0x%08X\n\r",
               (unsigned int)SHARED_MEM_BASE);
    xil_printf("==============================================================\n\r");

    ipc_clear(ipc);
    dsb();
    ipc->cpu0_magic = IPC_CPU0_MAGIC;
    dsb();

    wakeup_cpu1();
    wait_for_cpu1_ready(ipc);

    if (run_dualcore_selftest(ipc) != 0) {
        xil_printf("\nFAILED: Dual-core hardware self-test failed!\n\r");
        return -1;
    }

    xil_printf("\n--- Step 2: Layer 1 (4 inputs -> 8 hidden neurons) ---\n\r");
    if (run_8neuron_layer(ipc, 4U, layer1_in, layer1_w, layer1_b, layer1_out) != 0) {
        xil_printf("\nFAILED: Layer 1 execution error!\n\r");
        return -1;
    }
    golden_8neuron_layer(4U, layer1_in, layer1_w, layer1_b, layer1_gold);
    if (verify_layer_outputs("Layer 1", layer1_out, layer1_gold) != 0) {
        xil_printf("\nFAILED: Layer 1 golden comparison failed!\n\r");
        return -1;
    }

    /* Quantize Layer 1 ReLU outputs down by >> 2 into int8 activations [0..127] */
    xil_printf("\n--- Step 3: Layer 2 (8 quantized inputs -> 8 output neurons) ---\n\r");
    for (i = 0U; i < NPU_TOTAL_NEURONS; i++) {
        layer2_in[i] = quantize_relu_to_int8(layer1_out[i], 2U);
    }
    xil_printf("  Quantized Layer 2 inputs: [%d, %d, %d, %d, %d, %d, %d, %d]\n\r",
               (int)layer2_in[0], (int)layer2_in[1], (int)layer2_in[2], (int)layer2_in[3],
               (int)layer2_in[4], (int)layer2_in[5], (int)layer2_in[6], (int)layer2_in[7]);

    if (run_8neuron_layer(ipc, NPU_TOTAL_NEURONS, layer2_in, layer2_w, layer2_b, layer2_out) != 0) {
        xil_printf("\nFAILED: Layer 2 execution error!\n\r");
        return -1;
    }
    golden_8neuron_layer(NPU_TOTAL_NEURONS, layer2_in, layer2_w, layer2_b, layer2_gold);
    if (verify_layer_outputs("Layer 2", layer2_out, layer2_gold) != 0) {
        xil_printf("\nFAILED: Layer 2 golden comparison failed!\n\r");
        return -1;
    }

    xil_printf("\n==============================================================\n\r");
    xil_printf(" ALL DUAL-CORE 8-NEURON NPU TESTS PASSED!\n\r");
    xil_printf("==============================================================\n\r");

    return 0;
}
