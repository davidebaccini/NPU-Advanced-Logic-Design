/***************************** Include Files *******************************/
#include "npu_4n.h"

/************************** Function Definitions ***************************/

void NPU_4N_Reset(UINTPTR BaseAddress)
{
    NPU_4N_mWriteReg(BaseAddress, NPU_4N_CTRL_OFFSET, 0x0U);
}

void NPU_4N_Enable(UINTPTR BaseAddress)
{
    NPU_4N_mWriteReg(BaseAddress, NPU_4N_CTRL_OFFSET, NPU_4N_CTRL_NRST_MASK);
}

void NPU_4N_SetBiases(UINTPTR BaseAddress, s32 b0, s32 b1, s32 b2, s32 b3)
{
    NPU_4N_mWriteReg(BaseAddress, NPU_4N_BIAS0_OFFSET, (u32)b0);
    NPU_4N_mWriteReg(BaseAddress, NPU_4N_BIAS1_OFFSET, (u32)b1);
    NPU_4N_mWriteReg(BaseAddress, NPU_4N_BIAS2_OFFSET, (u32)b2);
    NPU_4N_mWriteReg(BaseAddress, NPU_4N_BIAS3_OFFSET, (u32)b3);
}

void NPU_4N_Step(UINTPTR BaseAddress, s8 x, s8 w0, s8 w1, s8 w2, s8 w3)
{
    NPU_4N_mWriteReg(BaseAddress, NPU_4N_X_OFFSET, (u32)((u8)x));
    NPU_4N_mWriteReg(BaseAddress, NPU_4N_WPACK_OFFSET, NPU_4N_PACK_WEIGHTS(w0, w1, w2, w3));
}

void NPU_4N_ReadResults(UINTPTR BaseAddress, s32 results[4])
{
    results[0] = (s32)NPU_4N_mReadReg(BaseAddress, NPU_4N_RES0_OFFSET);
    results[1] = (s32)NPU_4N_mReadReg(BaseAddress, NPU_4N_RES1_OFFSET);
    results[2] = (s32)NPU_4N_mReadReg(BaseAddress, NPU_4N_RES2_OFFSET);
    results[3] = (s32)NPU_4N_mReadReg(BaseAddress, NPU_4N_RES3_OFFSET);
}
