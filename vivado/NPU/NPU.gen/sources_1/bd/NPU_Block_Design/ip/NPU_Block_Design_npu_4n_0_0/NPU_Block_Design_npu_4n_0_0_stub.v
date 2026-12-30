// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2025.2 (win64) Build 6299465 Fri Nov 14 19:35:11 GMT 2025
// Date        : Mon Nov 23 15:52:01 2026
// Host        : Book4-Davide-Baccini running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode synth_stub
//               c:/Users/david/NPU-Advanced-Logic-Design/vivado/NPU/NPU.gen/sources_1/bd/NPU_Block_Design/ip/NPU_Block_Design_npu_4n_0_0/NPU_Block_Design_npu_4n_0_0_stub.v
// Design      : NPU_Block_Design_npu_4n_0_0
// Purpose     : Stub declaration of top-level module interface
// Device      : xc7z020clg484-1
// --------------------------------------------------------------------------------

// This empty module with port declaration file causes synthesis tools to infer a black box for IP.
// The synthesis directives are for Synopsys Synplify support to prevent IO buffer insertion.
// Please paste the declaration into a Verilog source file or add the file as an additional source.
(* CHECK_LICENSE_TYPE = "NPU_Block_Design_npu_4n_0_0,npu_4n,{}" *) (* core_generation_info = "NPU_Block_Design_npu_4n_0_0,npu_4n,{x_ipProduct=Vivado 2025.2,x_ipVendor=xilinx.com,x_ipLibrary=user,x_ipName=npu_4n,x_ipVersion=1.0,x_ipCoreRevision=3,x_ipLanguage=VHDL,x_ipSimLanguage=MIXED,C_npu_4n_DATA_WIDTH=32,C_npu_4n_ADDR_WIDTH=6}" *) (* downgradeipidentifiedwarnings = "yes" *) 
(* x_core_info = "npu_4n,Vivado 2025.2" *) 
module NPU_Block_Design_npu_4n_0_0(npu_4n_awaddr, npu_4n_awprot, npu_4n_awvalid, 
  npu_4n_awready, npu_4n_wdata, npu_4n_wstrb, npu_4n_wvalid, npu_4n_wready, npu_4n_bresp, 
  npu_4n_bvalid, npu_4n_bready, npu_4n_araddr, npu_4n_arprot, npu_4n_arvalid, npu_4n_arready, 
  npu_4n_rdata, npu_4n_rresp, npu_4n_rvalid, npu_4n_rready, npu_4n_aclk, npu_4n_aresetn)
/* synthesis syn_black_box black_box_pad_pin="npu_4n_awaddr[5:0],npu_4n_awprot[2:0],npu_4n_awvalid,npu_4n_awready,npu_4n_wdata[31:0],npu_4n_wstrb[3:0],npu_4n_wvalid,npu_4n_wready,npu_4n_bresp[1:0],npu_4n_bvalid,npu_4n_bready,npu_4n_araddr[5:0],npu_4n_arprot[2:0],npu_4n_arvalid,npu_4n_arready,npu_4n_rdata[31:0],npu_4n_rresp[1:0],npu_4n_rvalid,npu_4n_rready,npu_4n_aresetn" */
/* synthesis syn_force_seq_prim="npu_4n_aclk" */;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 npu_4n AWADDR" *) (* x_interface_mode = "slave npu_4n" *) (* x_interface_parameter = "XIL_INTERFACENAME npu_4n, WIZ_DATA_WIDTH 32, WIZ_NUM_REG 12, SUPPORTS_NARROW_BURST 0, DATA_WIDTH 32, PROTOCOL AXI4LITE, FREQ_HZ 1e+08, ID_WIDTH 0, ADDR_WIDTH 6, AWUSER_WIDTH 0, ARUSER_WIDTH 0, WUSER_WIDTH 0, RUSER_WIDTH 0, BUSER_WIDTH 0, READ_WRITE_MODE READ_WRITE, HAS_BURST 0, HAS_LOCK 0, HAS_PROT 1, HAS_CACHE 0, HAS_QOS 0, HAS_REGION 0, HAS_WSTRB 1, HAS_BRESP 1, HAS_RRESP 1, NUM_READ_OUTSTANDING 8, NUM_WRITE_OUTSTANDING 8, MAX_BURST_LENGTH 1, PHASE 0.0, CLK_DOMAIN NPU_Block_Design_processing_system7_0_0_FCLK_CLK0, NUM_READ_THREADS 1, NUM_WRITE_THREADS 1, RUSER_BITS_PER_BYTE 0, WUSER_BITS_PER_BYTE 0, INSERT_VIP 0" *) input [5:0]npu_4n_awaddr;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 npu_4n AWPROT" *) input [2:0]npu_4n_awprot;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 npu_4n AWVALID" *) input npu_4n_awvalid;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 npu_4n AWREADY" *) output npu_4n_awready;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 npu_4n WDATA" *) input [31:0]npu_4n_wdata;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 npu_4n WSTRB" *) input [3:0]npu_4n_wstrb;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 npu_4n WVALID" *) input npu_4n_wvalid;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 npu_4n WREADY" *) output npu_4n_wready;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 npu_4n BRESP" *) output [1:0]npu_4n_bresp;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 npu_4n BVALID" *) output npu_4n_bvalid;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 npu_4n BREADY" *) input npu_4n_bready;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 npu_4n ARADDR" *) input [5:0]npu_4n_araddr;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 npu_4n ARPROT" *) input [2:0]npu_4n_arprot;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 npu_4n ARVALID" *) input npu_4n_arvalid;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 npu_4n ARREADY" *) output npu_4n_arready;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 npu_4n RDATA" *) output [31:0]npu_4n_rdata;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 npu_4n RRESP" *) output [1:0]npu_4n_rresp;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 npu_4n RVALID" *) output npu_4n_rvalid;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 npu_4n RREADY" *) input npu_4n_rready;
  (* x_interface_info = "xilinx.com:signal:clock:1.0 npu_4n_CLK CLK" *) (* x_interface_mode = "slave npu_4n_CLK" *) (* x_interface_parameter = "XIL_INTERFACENAME npu_4n_CLK, ASSOCIATED_BUSIF npu_4n, ASSOCIATED_RESET npu_4n_aresetn, FREQ_HZ 1e+08, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN NPU_Block_Design_processing_system7_0_0_FCLK_CLK0, INSERT_VIP 0" *) input npu_4n_aclk /* synthesis syn_isclock = 1 */;
  (* x_interface_info = "xilinx.com:signal:reset:1.0 npu_4n_RST RST" *) (* x_interface_mode = "slave npu_4n_RST" *) (* x_interface_parameter = "XIL_INTERFACENAME npu_4n_RST, POLARITY ACTIVE_LOW, INSERT_VIP 0" *) input npu_4n_aresetn;
endmodule
