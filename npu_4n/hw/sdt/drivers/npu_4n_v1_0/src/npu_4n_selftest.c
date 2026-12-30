/***************************** Include Files *******************************/
#include "npu_4n.h"
#include "xparameters.h"
#include "xil_printf.h"
#include "xil_io.h"

/************************** Constant Definitions ***************************/
#define READ_WRITE_MUL_FACTOR 0x10

/************************** Function Definitions ***************************/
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
XStatus NPU_4N_Reg_SelfTest(void * baseaddr_p)
{
	UINTPTR baseaddr;
	int write_loop_index;
	int read_loop_index;
	s32 results[4];

	baseaddr = (UINTPTR) baseaddr_p;

	xil_printf("******************************\n\r");
	xil_printf("* User Peripheral Self Test\n\r");
	xil_printf("******************************\n\n\r");

	/*
	 * 1. Write to user logic slave module register(s) and read back
	 */
	xil_printf("User logic slave module test...\n\r");

	for (write_loop_index = 0 ; write_loop_index < 4; write_loop_index++)
	  NPU_4N_mWriteReg (baseaddr, write_loop_index*4, (write_loop_index+1)*READ_WRITE_MUL_FACTOR);
	for (read_loop_index = 0 ; read_loop_index < 4; read_loop_index++)
	  if ( NPU_4N_mReadReg (baseaddr, read_loop_index*4) != (u32)((read_loop_index+1)*READ_WRITE_MUL_FACTOR)){
	    xil_printf ("Error reading register value at address %x\n\r", (unsigned int)(baseaddr + read_loop_index*4));
	    return XST_FAILURE;
	  }

	/*
	 * 2. Functional 4-neuron MAC + ReLU verification
	 *    Step 1: b = [10, -20, 0, 5], x = 4, w = [3, 2, -5, -1]
	 *            pre_act = [10 + 12 = 22, -20 + 8 = -12, 0 - 20 = -20, 5 - 4 = 1]
	 *            post_act (ReLU) = [22, 0, 0, 1]
	 */
	NPU_4N_Reset(baseaddr);
	NPU_4N_Enable(baseaddr);
	NPU_4N_SetBiases(baseaddr, 10, -20, 0, 5);
	NPU_4N_Step(baseaddr, 4, 3, 2, -5, -1);
	NPU_4N_ReadResults(baseaddr, results);

	if (results[0] != 22 || results[1] != 0 || results[2] != 0 || results[3] != 1) {
	    xil_printf("Error in NPU MAC/ReLU step 1: got [%d, %d, %d, %d], expected [22, 0, 0, 1]\n\r",
	               (int)results[0], (int)results[1], (int)results[2], (int)results[3]);
	    return XST_FAILURE;
	}

	/*
	 *    Step 2: x = -3, w = [-2, -10, -8, 4]
	 *            pre_act = [22 + 6 = 28, -12 + 30 = 18, -20 + 24 = 4, 1 - 12 = -11]
	 *            post_act (ReLU) = [28, 18, 4, 0]
	 */
	NPU_4N_Step(baseaddr, -3, -2, -10, -8, 4);
	NPU_4N_ReadResults(baseaddr, results);

	if (results[0] != 28 || results[1] != 18 || results[2] != 4 || results[3] != 0) {
	    xil_printf("Error in NPU MAC/ReLU step 2: got [%d, %d, %d, %d], expected [28, 18, 4, 0]\n\r",
	               (int)results[0], (int)results[1], (int)results[2], (int)results[3]);
	    return XST_FAILURE;
	}

	xil_printf("   - slave register write/read and NPU MAC/ReLU test passed\n\n\r");

	return XST_SUCCESS;
}
