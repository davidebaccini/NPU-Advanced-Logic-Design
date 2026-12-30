#ifndef NPU_4N_H
#define NPU_4N_H


/****************** Include Files ********************/
#include "xil_types.h"
#include "xstatus.h"
#include "xil_io.h"

#define NPU_4N_npu_4n_SLV_REG0_OFFSET 0
#define NPU_4N_npu_4n_SLV_REG1_OFFSET 4
#define NPU_4N_npu_4n_SLV_REG2_OFFSET 8
#define NPU_4N_npu_4n_SLV_REG3_OFFSET 12
#define NPU_4N_npu_4n_SLV_REG4_OFFSET 16
#define NPU_4N_npu_4n_SLV_REG5_OFFSET 20
#define NPU_4N_npu_4n_SLV_REG6_OFFSET 24
#define NPU_4N_npu_4n_SLV_REG7_OFFSET 28
#define NPU_4N_npu_4n_SLV_REG8_OFFSET 32
#define NPU_4N_npu_4n_SLV_REG9_OFFSET 36
#define NPU_4N_npu_4n_SLV_REG10_OFFSET 40
#define NPU_4N_npu_4n_SLV_REG11_OFFSET 44

/* Semantic register offset aliases */
#define NPU_4N_CTRL_OFFSET   NPU_4N_npu_4n_SLV_REG0_OFFSET
#define NPU_4N_X_OFFSET      NPU_4N_npu_4n_SLV_REG1_OFFSET
#define NPU_4N_WPACK_OFFSET  NPU_4N_npu_4n_SLV_REG2_OFFSET
#define NPU_4N_BIAS0_OFFSET  NPU_4N_npu_4n_SLV_REG4_OFFSET
#define NPU_4N_BIAS1_OFFSET  NPU_4N_npu_4n_SLV_REG5_OFFSET
#define NPU_4N_BIAS2_OFFSET  NPU_4N_npu_4n_SLV_REG6_OFFSET
#define NPU_4N_BIAS3_OFFSET  NPU_4N_npu_4n_SLV_REG7_OFFSET
#define NPU_4N_RES0_OFFSET   NPU_4N_npu_4n_SLV_REG8_OFFSET
#define NPU_4N_RES1_OFFSET   NPU_4N_npu_4n_SLV_REG9_OFFSET
#define NPU_4N_RES2_OFFSET   NPU_4N_npu_4n_SLV_REG10_OFFSET
#define NPU_4N_RES3_OFFSET   NPU_4N_npu_4n_SLV_REG11_OFFSET

#define NPU_4N_CTRL_NRST_MASK 0x00000001U

#define NPU_4N_PACK_WEIGHTS(w0, w1, w2, w3) \
    ((((u32)((u8)(w0))) & 0xFFU) | \
     ((((u32)((u8)(w1))) & 0xFFU) << 8) | \
     ((((u32)((u8)(w2))) & 0xFFU) << 16) | \
     ((((u32)((u8)(w3))) & 0xFFU) << 24))


/**************************** Type Definitions *****************************/
/**
 *
 * Write a value to a NPU_4N register. A 32 bit write is performed.
 * If the component is implemented in a smaller width, only the least
 * significant data is written.
 *
 * @param   BaseAddress is the base address of the NPU_4Ndevice.
 * @param   RegOffset is the register offset from the base to write to.
 * @param   Data is the data written to the register.
 *
 * @return  None.
 *
 * @note
 * C-style signature:
 * 	void NPU_4N_mWriteReg(u32 BaseAddress, unsigned RegOffset, u32 Data)
 *
 */
#define NPU_4N_mWriteReg(BaseAddress, RegOffset, Data) \
  	Xil_Out32((BaseAddress) + (RegOffset), (u32)(Data))

/**
 *
 * Read a value from a NPU_4N register. A 32 bit read is performed.
 * If the component is implemented in a smaller width, only the least
 * significant data is read from the register. The most significant data
 * will be read as 0.
 *
 * @param   BaseAddress is the base address of the NPU_4N device.
 * @param   RegOffset is the register offset from the base to write to.
 *
 * @return  Data is the data from the register.
 *
 * @note
 * C-style signature:
 * 	u32 NPU_4N_mReadReg(u32 BaseAddress, unsigned RegOffset)
 *
 */
#define NPU_4N_mReadReg(BaseAddress, RegOffset) \
    Xil_In32((BaseAddress) + (RegOffset))

/************************** Function Prototypes ****************************/
void NPU_4N_Reset(UINTPTR BaseAddress);
void NPU_4N_Enable(UINTPTR BaseAddress);
void NPU_4N_SetBiases(UINTPTR BaseAddress, s32 b0, s32 b1, s32 b2, s32 b3);
void NPU_4N_Step(UINTPTR BaseAddress, s8 x, s8 w0, s8 w1, s8 w2, s8 w3);
void NPU_4N_ReadResults(UINTPTR BaseAddress, s32 results[4]);

/**
 *
 * Run a self-test on the driver/device. Note this may be a destructive test if
 * resets of the device are performed.
 *
 * If the hardware system is not built correctly, this function may never
 * return to the caller.
 *
 * @param   baseaddr_p is the base address of the NPU_4N instance to be worked on.
 *
 * @return
 *
 *    - XST_SUCCESS   if all self-test code passed
 *    - XST_FAILURE   if any self-test code failed
 *
 * @note    Caching must be turned off for this function to work.
 * @note    Self test may fail if data memory and device are not on the same bus.
 *
 */
XStatus NPU_4N_Reg_SelfTest(void * baseaddr_p);

#endif // NPU_4N_H
