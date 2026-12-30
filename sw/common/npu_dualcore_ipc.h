#ifndef NPU_DUALCORE_IPC_H
#define NPU_DUALCORE_IPC_H

#include "xil_types.h"
#include "xparameters.h"

/*
 * Dual-instance NPU base addresses on Zynq M_AXI_GP0:
 *   - npu_4n_0 (Neurons 0..3) owned exclusively by ps7_cortexa9_0
 *   - npu_4n_1 (Neurons 4..7) owned exclusively by ps7_cortexa9_1
 */
#ifdef XPAR_NPU_4N_0_BASEADDR
#define NPU_CPU0_BASEADDR ((UINTPTR)XPAR_NPU_4N_0_BASEADDR)
#else
#define NPU_CPU0_BASEADDR ((UINTPTR)0x43C00000U)
#endif

#ifdef XPAR_NPU_4N_1_BASEADDR
#define NPU_CPU1_BASEADDR ((UINTPTR)XPAR_NPU_4N_1_BASEADDR)
#else
#define NPU_CPU1_BASEADDR ((UINTPTR)0x43C10000U)
#endif

/*
 * Dual-core AMP DDR memory partition (512 MB total on ZedBoard: 0x0010_0000..0x1FFF_FFFF):
 *   - Core 0 DDR : 0x0010_0000 .. 0x0FFF_FFFF (255 MB)
 *   - Core 1 DDR : 0x1000_0000 .. 0x1FEF_FFFF (255 MB)
 *   - Shared IPC : 0x1FF0_0000 .. 0x1FFF_FFFF (1 MB MMU section marked NORM_NONCACHE)
 */
#define CPU0_DDR_BASE           0x00100000U
#define CPU0_DDR_SIZE           0x0FF00000U
#define CPU1_DDR_BASE           0x10000000U
#define CPU1_DDR_SIZE           0x0FF00000U
#define SHARED_MEM_BASE         0x1FF00000U
#define CPU1_START_ADDR         0x10000000U
#define CPU1_WAKEUP_VECTOR_ADDR 0xFFFFFFF0U

#define IPC_CPU0_MAGIC          0x4E505530U /* "NPU0" */
#define IPC_CPU1_READY_MAGIC    0x4E505531U /* "NPU1" */

#define NPU_MAX_INPUTS          256U
#define NPU_NEURONS_PER_CORE    4U
#define NPU_TOTAL_NEURONS       8U

typedef enum {
    IPC_CMD_NOP       = 0,
    IPC_CMD_SELFTEST  = 1,
    IPC_CMD_RUN_LAYER = 2
} npu_ipc_cmd_t;

/*
 * Shared IPC control block placed in non-cacheable DDR at SHARED_MEM_BASE.
 * Both cores call Xil_SetTlbAttributes(SHARED_MEM_BASE, NORM_NONCACHE) before use.
 */
typedef struct {
    volatile u32 cpu0_magic;
    volatile u32 cpu1_ready;
    volatile u32 cmd;
    volatile u32 job_seq;
    volatile u32 done_seq;
    volatile s32 status;
    volatile u32 cpu1_fsm_state;
    volatile u32 num_inputs;
    s8 inputs[NPU_MAX_INPUTS];
    s8 weights_core1[NPU_NEURONS_PER_CORE][NPU_MAX_INPUTS];
    s32 biases_core1[NPU_NEURONS_PER_CORE];
    volatile s32 results_core1[NPU_NEURONS_PER_CORE];
    volatile u64 cpu1_ticks;
} npu_ipc_t;

#ifndef NPU_IPC
#define NPU_IPC ((volatile npu_ipc_t *)(UINTPTR)SHARED_MEM_BASE)
#endif

#ifndef NPU_SEV
#define NPU_SEV() __asm__ volatile("sev")
#endif

#endif /* NPU_DUALCORE_IPC_H */
