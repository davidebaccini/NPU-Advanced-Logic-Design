

proc generate {drv_handle} {
	xdefine_include_file $drv_handle "xparameters.h" "npu_4n" "NUM_INSTANCES" "DEVICE_ID"  "C_npu_4n_BASEADDR" "C_npu_4n_HIGHADDR"
}
