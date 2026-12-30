// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2025.2 (win64) Build 6299465 Fri Nov 14 19:35:11 GMT 2025
// Date        : Mon Nov 23 15:52:01 2026
// Host        : Book4-Davide-Baccini running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim
//               c:/Users/david/NPU-Advanced-Logic-Design/vivado/NPU/NPU.gen/sources_1/bd/NPU_Block_Design/ip/NPU_Block_Design_npu_4n_0_0/NPU_Block_Design_npu_4n_0_0_sim_netlist.v
// Design      : NPU_Block_Design_npu_4n_0_0
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7z020clg484-1
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "NPU_Block_Design_npu_4n_0_0,npu_4n,{}" *) (* downgradeipidentifiedwarnings = "yes" *) (* x_core_info = "npu_4n,Vivado 2025.2" *) 
(* NotValidForBitStream *)
module NPU_Block_Design_npu_4n_0_0
   (npu_4n_awaddr,
    npu_4n_awprot,
    npu_4n_awvalid,
    npu_4n_awready,
    npu_4n_wdata,
    npu_4n_wstrb,
    npu_4n_wvalid,
    npu_4n_wready,
    npu_4n_bresp,
    npu_4n_bvalid,
    npu_4n_bready,
    npu_4n_araddr,
    npu_4n_arprot,
    npu_4n_arvalid,
    npu_4n_arready,
    npu_4n_rdata,
    npu_4n_rresp,
    npu_4n_rvalid,
    npu_4n_rready,
    npu_4n_aclk,
    npu_4n_aresetn);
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
  (* x_interface_info = "xilinx.com:signal:clock:1.0 npu_4n_CLK CLK" *) (* x_interface_mode = "slave npu_4n_CLK" *) (* x_interface_parameter = "XIL_INTERFACENAME npu_4n_CLK, ASSOCIATED_BUSIF npu_4n, ASSOCIATED_RESET npu_4n_aresetn, FREQ_HZ 1e+08, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN NPU_Block_Design_processing_system7_0_0_FCLK_CLK0, INSERT_VIP 0" *) input npu_4n_aclk;
  (* x_interface_info = "xilinx.com:signal:reset:1.0 npu_4n_RST RST" *) (* x_interface_mode = "slave npu_4n_RST" *) (* x_interface_parameter = "XIL_INTERFACENAME npu_4n_RST, POLARITY ACTIVE_LOW, INSERT_VIP 0" *) input npu_4n_aresetn;

  wire \<const0> ;
  wire npu_4n_aclk;
  wire [5:0]npu_4n_araddr;
  wire npu_4n_aresetn;
  wire npu_4n_arready;
  wire npu_4n_arvalid;
  wire [5:0]npu_4n_awaddr;
  wire npu_4n_awready;
  wire npu_4n_awvalid;
  wire npu_4n_bready;
  wire npu_4n_bvalid;
  wire [31:0]npu_4n_rdata;
  wire npu_4n_rready;
  wire npu_4n_rvalid;
  wire [31:0]npu_4n_wdata;
  wire npu_4n_wready;
  wire [3:0]npu_4n_wstrb;
  wire npu_4n_wvalid;

  assign npu_4n_bresp[1] = \<const0> ;
  assign npu_4n_bresp[0] = \<const0> ;
  assign npu_4n_rresp[1] = \<const0> ;
  assign npu_4n_rresp[0] = \<const0> ;
  GND GND
       (.G(\<const0> ));
  NPU_Block_Design_npu_4n_0_0_npu_4n U0
       (.axi_arready_reg(npu_4n_arready),
        .axi_awready_reg(npu_4n_awready),
        .axi_bvalid_reg(npu_4n_bvalid),
        .axi_rvalid_reg(npu_4n_rvalid),
        .axi_wready_reg(npu_4n_wready),
        .npu_4n_aclk(npu_4n_aclk),
        .npu_4n_araddr(npu_4n_araddr[5:2]),
        .npu_4n_aresetn(npu_4n_aresetn),
        .npu_4n_arvalid(npu_4n_arvalid),
        .npu_4n_awaddr(npu_4n_awaddr[5:2]),
        .npu_4n_awvalid(npu_4n_awvalid),
        .npu_4n_bready(npu_4n_bready),
        .npu_4n_rdata(npu_4n_rdata),
        .npu_4n_rready(npu_4n_rready),
        .npu_4n_wdata(npu_4n_wdata),
        .npu_4n_wstrb(npu_4n_wstrb),
        .npu_4n_wvalid(npu_4n_wvalid));
endmodule

(* ORIG_REF_NAME = "mac" *) 
module NPU_Block_Design_npu_4n_0_0_mac
   (RSTP,
    D,
    \awaddr_lat_reg[4] ,
    \wdata_lat_reg[31] ,
    \awaddr_lat_reg[5] ,
    p_0_in__0,
    Q,
    \axi_rdata_reg[0] ,
    \axi_rdata_reg[0]_0 ,
    \axi_rdata_reg[0]_1 ,
    npu_4n_araddr,
    \axi_rdata_reg[1] ,
    \axi_rdata_reg[1]_0 ,
    \axi_rdata_reg[1]_1 ,
    \axi_rdata_reg[2] ,
    \axi_rdata_reg[2]_0 ,
    \axi_rdata_reg[2]_1 ,
    \axi_rdata_reg[3] ,
    \axi_rdata_reg[3]_0 ,
    \axi_rdata_reg[3]_1 ,
    \axi_rdata_reg[4] ,
    \axi_rdata_reg[4]_0 ,
    \axi_rdata_reg[4]_1 ,
    \axi_rdata_reg[5] ,
    \axi_rdata_reg[5]_0 ,
    \axi_rdata_reg[5]_1 ,
    \axi_rdata_reg[6] ,
    \axi_rdata_reg[6]_0 ,
    \axi_rdata_reg[6]_1 ,
    \axi_rdata_reg[7] ,
    \axi_rdata_reg[7]_0 ,
    \axi_rdata_reg[7]_1 ,
    \axi_rdata_reg[8] ,
    \axi_rdata_reg[8]_0 ,
    \axi_rdata_reg[8]_1 ,
    \axi_rdata_reg[9] ,
    \axi_rdata_reg[9]_0 ,
    \axi_rdata_reg[9]_1 ,
    \axi_rdata_reg[10] ,
    \axi_rdata_reg[10]_0 ,
    \axi_rdata_reg[10]_1 ,
    \axi_rdata_reg[11] ,
    \axi_rdata_reg[11]_0 ,
    \axi_rdata_reg[11]_1 ,
    \axi_rdata_reg[12] ,
    \axi_rdata_reg[12]_0 ,
    \axi_rdata_reg[12]_1 ,
    \axi_rdata_reg[13] ,
    \axi_rdata_reg[13]_0 ,
    \axi_rdata_reg[13]_1 ,
    \axi_rdata_reg[14] ,
    \axi_rdata_reg[14]_0 ,
    \axi_rdata_reg[14]_1 ,
    \axi_rdata_reg[15] ,
    \axi_rdata_reg[15]_0 ,
    \axi_rdata_reg[15]_1 ,
    \axi_rdata_reg[16] ,
    \axi_rdata_reg[16]_0 ,
    \axi_rdata_reg[16]_1 ,
    \axi_rdata_reg[17] ,
    \axi_rdata_reg[17]_0 ,
    \axi_rdata_reg[17]_1 ,
    \axi_rdata_reg[18] ,
    \axi_rdata_reg[18]_0 ,
    \axi_rdata_reg[18]_1 ,
    \axi_rdata_reg[19] ,
    \axi_rdata_reg[19]_0 ,
    \axi_rdata_reg[19]_1 ,
    \axi_rdata_reg[20] ,
    \axi_rdata_reg[20]_0 ,
    \axi_rdata_reg[20]_1 ,
    \axi_rdata_reg[21] ,
    \axi_rdata_reg[21]_0 ,
    \axi_rdata_reg[21]_1 ,
    \axi_rdata_reg[22] ,
    \axi_rdata_reg[22]_0 ,
    \axi_rdata_reg[22]_1 ,
    \axi_rdata_reg[23] ,
    \axi_rdata_reg[23]_0 ,
    \axi_rdata_reg[23]_1 ,
    \axi_rdata_reg[24] ,
    \axi_rdata_reg[24]_0 ,
    \axi_rdata_reg[24]_1 ,
    \axi_rdata_reg[25] ,
    \axi_rdata_reg[25]_0 ,
    \axi_rdata_reg[25]_1 ,
    \axi_rdata_reg[26] ,
    \axi_rdata_reg[26]_0 ,
    \axi_rdata_reg[26]_1 ,
    \axi_rdata_reg[27] ,
    \axi_rdata_reg[27]_0 ,
    \axi_rdata_reg[27]_1 ,
    \axi_rdata_reg[28] ,
    \axi_rdata_reg[28]_0 ,
    \axi_rdata_reg[28]_1 ,
    \axi_rdata_reg[29] ,
    \axi_rdata_reg[29]_0 ,
    \axi_rdata_reg[29]_1 ,
    \axi_rdata_reg[30] ,
    \axi_rdata_reg[30]_0 ,
    \axi_rdata_reg[30]_1 ,
    P,
    acc0_0,
    acc0_1,
    npu_4n_wstrb,
    npu_4n_aresetn,
    p_0_in,
    acc0_2,
    \loadb_reg[3] ,
    \loadb_reg[3]_0 ,
    npu_4n_awaddr,
    \slv_reg3_reg[31] ,
    npu_4n_wdata,
    E,
    npu_4n_aclk,
    B,
    acc0_3,
    DUMMY_MUX_Z);
  output RSTP;
  output [30:0]D;
  output \awaddr_lat_reg[4] ;
  output [7:0]\wdata_lat_reg[31] ;
  output [0:0]\awaddr_lat_reg[5] ;
  output p_0_in__0;
  input [0:0]Q;
  input \axi_rdata_reg[0] ;
  input \axi_rdata_reg[0]_0 ;
  input \axi_rdata_reg[0]_1 ;
  input [3:0]npu_4n_araddr;
  input \axi_rdata_reg[1] ;
  input \axi_rdata_reg[1]_0 ;
  input \axi_rdata_reg[1]_1 ;
  input \axi_rdata_reg[2] ;
  input \axi_rdata_reg[2]_0 ;
  input \axi_rdata_reg[2]_1 ;
  input \axi_rdata_reg[3] ;
  input \axi_rdata_reg[3]_0 ;
  input \axi_rdata_reg[3]_1 ;
  input \axi_rdata_reg[4] ;
  input \axi_rdata_reg[4]_0 ;
  input \axi_rdata_reg[4]_1 ;
  input \axi_rdata_reg[5] ;
  input \axi_rdata_reg[5]_0 ;
  input \axi_rdata_reg[5]_1 ;
  input \axi_rdata_reg[6] ;
  input \axi_rdata_reg[6]_0 ;
  input \axi_rdata_reg[6]_1 ;
  input \axi_rdata_reg[7] ;
  input \axi_rdata_reg[7]_0 ;
  input \axi_rdata_reg[7]_1 ;
  input \axi_rdata_reg[8] ;
  input \axi_rdata_reg[8]_0 ;
  input \axi_rdata_reg[8]_1 ;
  input \axi_rdata_reg[9] ;
  input \axi_rdata_reg[9]_0 ;
  input \axi_rdata_reg[9]_1 ;
  input \axi_rdata_reg[10] ;
  input \axi_rdata_reg[10]_0 ;
  input \axi_rdata_reg[10]_1 ;
  input \axi_rdata_reg[11] ;
  input \axi_rdata_reg[11]_0 ;
  input \axi_rdata_reg[11]_1 ;
  input \axi_rdata_reg[12] ;
  input \axi_rdata_reg[12]_0 ;
  input \axi_rdata_reg[12]_1 ;
  input \axi_rdata_reg[13] ;
  input \axi_rdata_reg[13]_0 ;
  input \axi_rdata_reg[13]_1 ;
  input \axi_rdata_reg[14] ;
  input \axi_rdata_reg[14]_0 ;
  input \axi_rdata_reg[14]_1 ;
  input \axi_rdata_reg[15] ;
  input \axi_rdata_reg[15]_0 ;
  input \axi_rdata_reg[15]_1 ;
  input \axi_rdata_reg[16] ;
  input \axi_rdata_reg[16]_0 ;
  input \axi_rdata_reg[16]_1 ;
  input \axi_rdata_reg[17] ;
  input \axi_rdata_reg[17]_0 ;
  input \axi_rdata_reg[17]_1 ;
  input \axi_rdata_reg[18] ;
  input \axi_rdata_reg[18]_0 ;
  input \axi_rdata_reg[18]_1 ;
  input \axi_rdata_reg[19] ;
  input \axi_rdata_reg[19]_0 ;
  input \axi_rdata_reg[19]_1 ;
  input \axi_rdata_reg[20] ;
  input \axi_rdata_reg[20]_0 ;
  input \axi_rdata_reg[20]_1 ;
  input \axi_rdata_reg[21] ;
  input \axi_rdata_reg[21]_0 ;
  input \axi_rdata_reg[21]_1 ;
  input \axi_rdata_reg[22] ;
  input \axi_rdata_reg[22]_0 ;
  input \axi_rdata_reg[22]_1 ;
  input \axi_rdata_reg[23] ;
  input \axi_rdata_reg[23]_0 ;
  input \axi_rdata_reg[23]_1 ;
  input \axi_rdata_reg[24] ;
  input \axi_rdata_reg[24]_0 ;
  input \axi_rdata_reg[24]_1 ;
  input \axi_rdata_reg[25] ;
  input \axi_rdata_reg[25]_0 ;
  input \axi_rdata_reg[25]_1 ;
  input \axi_rdata_reg[26] ;
  input \axi_rdata_reg[26]_0 ;
  input \axi_rdata_reg[26]_1 ;
  input \axi_rdata_reg[27] ;
  input \axi_rdata_reg[27]_0 ;
  input \axi_rdata_reg[27]_1 ;
  input \axi_rdata_reg[28] ;
  input \axi_rdata_reg[28]_0 ;
  input \axi_rdata_reg[28]_1 ;
  input \axi_rdata_reg[29] ;
  input \axi_rdata_reg[29]_0 ;
  input \axi_rdata_reg[29]_1 ;
  input \axi_rdata_reg[30] ;
  input \axi_rdata_reg[30]_0 ;
  input \axi_rdata_reg[30]_1 ;
  input [31:0]P;
  input [0:0]acc0_0;
  input acc0_1;
  input [0:0]npu_4n_wstrb;
  input npu_4n_aresetn;
  input [2:0]p_0_in;
  input acc0_2;
  input [0:0]\loadb_reg[3] ;
  input \loadb_reg[3]_0 ;
  input [0:0]npu_4n_awaddr;
  input [7:0]\slv_reg3_reg[31] ;
  input [7:0]npu_4n_wdata;
  input [0:0]E;
  input npu_4n_aclk;
  input [7:0]B;
  input [31:0]acc0_3;
  input DUMMY_MUX_Z;

  wire [7:0]B;
  wire [30:0]D;
  wire DUMMY_MUX_Z;
  wire [0:0]E;
  wire [31:0]P;
  wire [0:0]Q;
  wire RSTP;
  wire [0:0]acc0_0;
  wire acc0_1;
  wire acc0_2;
  wire [31:0]acc0_3;
  wire acc0_i_1__1_n_0;
  wire acc0_i_2__2_n_0;
  wire acc0_i_3__1_n_0;
  wire acc0_i_4__1_n_0;
  wire acc0_i_5__1_n_0;
  wire acc0_i_6__1_n_0;
  wire acc0_i_7__1_n_0;
  wire acc0_i_8__1_n_0;
  wire acc0_i_9_n_0;
  wire [31:0]acc_reg;
  wire \awaddr_lat_reg[4] ;
  wire [0:0]\awaddr_lat_reg[5] ;
  wire \axi_rdata[0]_i_4_n_0 ;
  wire \axi_rdata[10]_i_4_n_0 ;
  wire \axi_rdata[11]_i_4_n_0 ;
  wire \axi_rdata[12]_i_4_n_0 ;
  wire \axi_rdata[13]_i_4_n_0 ;
  wire \axi_rdata[14]_i_4_n_0 ;
  wire \axi_rdata[15]_i_4_n_0 ;
  wire \axi_rdata[16]_i_4_n_0 ;
  wire \axi_rdata[17]_i_4_n_0 ;
  wire \axi_rdata[18]_i_4_n_0 ;
  wire \axi_rdata[19]_i_4_n_0 ;
  wire \axi_rdata[1]_i_4_n_0 ;
  wire \axi_rdata[20]_i_4_n_0 ;
  wire \axi_rdata[21]_i_4_n_0 ;
  wire \axi_rdata[22]_i_4_n_0 ;
  wire \axi_rdata[23]_i_4_n_0 ;
  wire \axi_rdata[24]_i_4_n_0 ;
  wire \axi_rdata[25]_i_4_n_0 ;
  wire \axi_rdata[26]_i_4_n_0 ;
  wire \axi_rdata[27]_i_4_n_0 ;
  wire \axi_rdata[28]_i_4_n_0 ;
  wire \axi_rdata[29]_i_4_n_0 ;
  wire \axi_rdata[2]_i_4_n_0 ;
  wire \axi_rdata[30]_i_4_n_0 ;
  wire \axi_rdata[3]_i_4_n_0 ;
  wire \axi_rdata[4]_i_4_n_0 ;
  wire \axi_rdata[5]_i_4_n_0 ;
  wire \axi_rdata[6]_i_4_n_0 ;
  wire \axi_rdata[7]_i_4_n_0 ;
  wire \axi_rdata[8]_i_4_n_0 ;
  wire \axi_rdata[9]_i_4_n_0 ;
  wire \axi_rdata_reg[0] ;
  wire \axi_rdata_reg[0]_0 ;
  wire \axi_rdata_reg[0]_1 ;
  wire \axi_rdata_reg[10] ;
  wire \axi_rdata_reg[10]_0 ;
  wire \axi_rdata_reg[10]_1 ;
  wire \axi_rdata_reg[11] ;
  wire \axi_rdata_reg[11]_0 ;
  wire \axi_rdata_reg[11]_1 ;
  wire \axi_rdata_reg[12] ;
  wire \axi_rdata_reg[12]_0 ;
  wire \axi_rdata_reg[12]_1 ;
  wire \axi_rdata_reg[13] ;
  wire \axi_rdata_reg[13]_0 ;
  wire \axi_rdata_reg[13]_1 ;
  wire \axi_rdata_reg[14] ;
  wire \axi_rdata_reg[14]_0 ;
  wire \axi_rdata_reg[14]_1 ;
  wire \axi_rdata_reg[15] ;
  wire \axi_rdata_reg[15]_0 ;
  wire \axi_rdata_reg[15]_1 ;
  wire \axi_rdata_reg[16] ;
  wire \axi_rdata_reg[16]_0 ;
  wire \axi_rdata_reg[16]_1 ;
  wire \axi_rdata_reg[17] ;
  wire \axi_rdata_reg[17]_0 ;
  wire \axi_rdata_reg[17]_1 ;
  wire \axi_rdata_reg[18] ;
  wire \axi_rdata_reg[18]_0 ;
  wire \axi_rdata_reg[18]_1 ;
  wire \axi_rdata_reg[19] ;
  wire \axi_rdata_reg[19]_0 ;
  wire \axi_rdata_reg[19]_1 ;
  wire \axi_rdata_reg[1] ;
  wire \axi_rdata_reg[1]_0 ;
  wire \axi_rdata_reg[1]_1 ;
  wire \axi_rdata_reg[20] ;
  wire \axi_rdata_reg[20]_0 ;
  wire \axi_rdata_reg[20]_1 ;
  wire \axi_rdata_reg[21] ;
  wire \axi_rdata_reg[21]_0 ;
  wire \axi_rdata_reg[21]_1 ;
  wire \axi_rdata_reg[22] ;
  wire \axi_rdata_reg[22]_0 ;
  wire \axi_rdata_reg[22]_1 ;
  wire \axi_rdata_reg[23] ;
  wire \axi_rdata_reg[23]_0 ;
  wire \axi_rdata_reg[23]_1 ;
  wire \axi_rdata_reg[24] ;
  wire \axi_rdata_reg[24]_0 ;
  wire \axi_rdata_reg[24]_1 ;
  wire \axi_rdata_reg[25] ;
  wire \axi_rdata_reg[25]_0 ;
  wire \axi_rdata_reg[25]_1 ;
  wire \axi_rdata_reg[26] ;
  wire \axi_rdata_reg[26]_0 ;
  wire \axi_rdata_reg[26]_1 ;
  wire \axi_rdata_reg[27] ;
  wire \axi_rdata_reg[27]_0 ;
  wire \axi_rdata_reg[27]_1 ;
  wire \axi_rdata_reg[28] ;
  wire \axi_rdata_reg[28]_0 ;
  wire \axi_rdata_reg[28]_1 ;
  wire \axi_rdata_reg[29] ;
  wire \axi_rdata_reg[29]_0 ;
  wire \axi_rdata_reg[29]_1 ;
  wire \axi_rdata_reg[2] ;
  wire \axi_rdata_reg[2]_0 ;
  wire \axi_rdata_reg[2]_1 ;
  wire \axi_rdata_reg[30] ;
  wire \axi_rdata_reg[30]_0 ;
  wire \axi_rdata_reg[30]_1 ;
  wire \axi_rdata_reg[3] ;
  wire \axi_rdata_reg[3]_0 ;
  wire \axi_rdata_reg[3]_1 ;
  wire \axi_rdata_reg[4] ;
  wire \axi_rdata_reg[4]_0 ;
  wire \axi_rdata_reg[4]_1 ;
  wire \axi_rdata_reg[5] ;
  wire \axi_rdata_reg[5]_0 ;
  wire \axi_rdata_reg[5]_1 ;
  wire \axi_rdata_reg[6] ;
  wire \axi_rdata_reg[6]_0 ;
  wire \axi_rdata_reg[6]_1 ;
  wire \axi_rdata_reg[7] ;
  wire \axi_rdata_reg[7]_0 ;
  wire \axi_rdata_reg[7]_1 ;
  wire \axi_rdata_reg[8] ;
  wire \axi_rdata_reg[8]_0 ;
  wire \axi_rdata_reg[8]_1 ;
  wire \axi_rdata_reg[9] ;
  wire \axi_rdata_reg[9]_0 ;
  wire \axi_rdata_reg[9]_1 ;
  wire [0:0]\loadb_reg[3] ;
  wire \loadb_reg[3]_0 ;
  wire npu_4n_aclk;
  wire [3:0]npu_4n_araddr;
  wire npu_4n_aresetn;
  wire [0:0]npu_4n_awaddr;
  wire [7:0]npu_4n_wdata;
  wire [0:0]npu_4n_wstrb;
  wire [2:0]p_0_in;
  wire p_0_in__0;
  wire [7:0]\slv_reg3_reg[31] ;
  wire [7:0]\wdata_lat_reg[31] ;
  wire NLW_acc0_CARRYCASCOUT_UNCONNECTED;
  wire NLW_acc0_MULTSIGNOUT_UNCONNECTED;
  wire NLW_acc0_OVERFLOW_UNCONNECTED;
  wire NLW_acc0_PATTERNBDETECT_UNCONNECTED;
  wire NLW_acc0_PATTERNDETECT_UNCONNECTED;
  wire NLW_acc0_UNDERFLOW_UNCONNECTED;
  wire [29:0]NLW_acc0_ACOUT_UNCONNECTED;
  wire [17:0]NLW_acc0_BCOUT_UNCONNECTED;
  wire [3:0]NLW_acc0_CARRYOUT_UNCONNECTED;
  wire [47:32]NLW_acc0_P_UNCONNECTED;
  wire [47:0]NLW_acc0_PCOUT_UNCONNECTED;

  DSP48E1 #(
    .ACASCREG(1),
    .ADREG(1),
    .ALUMODEREG(0),
    .AREG(1),
    .AUTORESET_PATDET("NO_RESET"),
    .A_INPUT("DIRECT"),
    .BCASCREG(1),
    .BREG(1),
    .B_INPUT("DIRECT"),
    .CARRYINREG(0),
    .CARRYINSELREG(0),
    .CREG(0),
    .DREG(1),
    .INMODEREG(0),
    .MASK(48'h3FFFFFFFFFFF),
    .MREG(1),
    .OPMODEREG(0),
    .PATTERN(48'h000000000000),
    .PREG(1),
    .SEL_MASK("MASK"),
    .SEL_PATTERN("PATTERN"),
    .USE_DPORT("FALSE"),
    .USE_MULT("MULTIPLY"),
    .USE_PATTERN_DETECT("NO_PATDET"),
    .USE_SIMD("ONE48")) 
    acc0
       (.A({acc0_i_1__1_n_0,acc0_i_1__1_n_0,acc0_i_1__1_n_0,acc0_i_1__1_n_0,acc0_i_1__1_n_0,acc0_i_1__1_n_0,acc0_i_1__1_n_0,acc0_i_1__1_n_0,acc0_i_1__1_n_0,acc0_i_1__1_n_0,acc0_i_1__1_n_0,acc0_i_1__1_n_0,acc0_i_1__1_n_0,acc0_i_1__1_n_0,acc0_i_1__1_n_0,acc0_i_1__1_n_0,acc0_i_1__1_n_0,acc0_i_1__1_n_0,acc0_i_1__1_n_0,acc0_i_1__1_n_0,acc0_i_1__1_n_0,acc0_i_1__1_n_0,acc0_i_1__1_n_0,acc0_i_2__2_n_0,acc0_i_3__1_n_0,acc0_i_4__1_n_0,acc0_i_5__1_n_0,acc0_i_6__1_n_0,acc0_i_7__1_n_0,acc0_i_8__1_n_0}),
        .ACIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ACOUT(NLW_acc0_ACOUT_UNCONNECTED[29:0]),
        .ALUMODE({1'b0,1'b0,1'b0,1'b0}),
        .B({B[7],B[7],B[7],B[7],B[7],B[7],B[7],B[7],B[7],B[7],B}),
        .BCIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .BCOUT(NLW_acc0_BCOUT_UNCONNECTED[17:0]),
        .C({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,acc0_3}),
        .CARRYCASCIN(1'b0),
        .CARRYCASCOUT(NLW_acc0_CARRYCASCOUT_UNCONNECTED),
        .CARRYIN(1'b0),
        .CARRYINSEL({1'b0,1'b0,1'b0}),
        .CARRYOUT(NLW_acc0_CARRYOUT_UNCONNECTED[3:0]),
        .CEA1(1'b0),
        .CEA2(1'b1),
        .CEAD(1'b0),
        .CEALUMODE(1'b0),
        .CEB1(1'b0),
        .CEB2(E),
        .CEC(1'b0),
        .CECARRYIN(1'b0),
        .CECTRL(1'b0),
        .CED(1'b0),
        .CEINMODE(1'b0),
        .CEM(1'b1),
        .CEP(1'b1),
        .CLK(npu_4n_aclk),
        .D({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .INMODE({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .MULTSIGNIN(1'b0),
        .MULTSIGNOUT(NLW_acc0_MULTSIGNOUT_UNCONNECTED),
        .OPMODE({1'b0,1'b1,DUMMY_MUX_Z,1'b0,acc0_i_9_n_0,1'b0,acc0_i_9_n_0}),
        .OVERFLOW(NLW_acc0_OVERFLOW_UNCONNECTED),
        .P({NLW_acc0_P_UNCONNECTED[47:32],acc_reg}),
        .PATTERNBDETECT(NLW_acc0_PATTERNBDETECT_UNCONNECTED),
        .PATTERNDETECT(NLW_acc0_PATTERNDETECT_UNCONNECTED),
        .PCIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .PCOUT(NLW_acc0_PCOUT_UNCONNECTED[47:0]),
        .RSTA(1'b0),
        .RSTALLCARRYIN(1'b0),
        .RSTALUMODE(1'b0),
        .RSTB(p_0_in__0),
        .RSTC(1'b0),
        .RSTCTRL(1'b0),
        .RSTD(1'b0),
        .RSTINMODE(1'b0),
        .RSTM(RSTP),
        .RSTP(RSTP),
        .UNDERFLOW(NLW_acc0_UNDERFLOW_UNCONNECTED));
  LUT6 #(
    .INIT(64'hB800000000000000)) 
    acc0_i_1__1
       (.I0(acc0_0),
        .I1(acc0_1),
        .I2(npu_4n_wstrb),
        .I3(\awaddr_lat_reg[4] ),
        .I4(npu_4n_aresetn),
        .I5(\wdata_lat_reg[31] [7]),
        .O(acc0_i_1__1_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    acc0_i_2
       (.I0(Q),
        .O(RSTP));
  LUT5 #(
    .INIT(32'h00100000)) 
    acc0_i_25
       (.I0(p_0_in[2]),
        .I1(p_0_in[0]),
        .I2(p_0_in[1]),
        .I3(\awaddr_lat_reg[5] ),
        .I4(acc0_2),
        .O(\awaddr_lat_reg[4] ));
  LUT6 #(
    .INIT(64'hB800000000000000)) 
    acc0_i_2__2
       (.I0(acc0_0),
        .I1(acc0_1),
        .I2(npu_4n_wstrb),
        .I3(\awaddr_lat_reg[4] ),
        .I4(npu_4n_aresetn),
        .I5(\wdata_lat_reg[31] [6]),
        .O(acc0_i_2__2_n_0));
  LUT6 #(
    .INIT(64'hB800000000000000)) 
    acc0_i_3__1
       (.I0(acc0_0),
        .I1(acc0_1),
        .I2(npu_4n_wstrb),
        .I3(\awaddr_lat_reg[4] ),
        .I4(npu_4n_aresetn),
        .I5(\wdata_lat_reg[31] [5]),
        .O(acc0_i_3__1_n_0));
  LUT6 #(
    .INIT(64'hB800000000000000)) 
    acc0_i_4__1
       (.I0(acc0_0),
        .I1(acc0_1),
        .I2(npu_4n_wstrb),
        .I3(\awaddr_lat_reg[4] ),
        .I4(npu_4n_aresetn),
        .I5(\wdata_lat_reg[31] [4]),
        .O(acc0_i_4__1_n_0));
  LUT6 #(
    .INIT(64'hB800000000000000)) 
    acc0_i_5__1
       (.I0(acc0_0),
        .I1(acc0_1),
        .I2(npu_4n_wstrb),
        .I3(\awaddr_lat_reg[4] ),
        .I4(npu_4n_aresetn),
        .I5(\wdata_lat_reg[31] [3]),
        .O(acc0_i_5__1_n_0));
  LUT6 #(
    .INIT(64'hB800000000000000)) 
    acc0_i_6__1
       (.I0(acc0_0),
        .I1(acc0_1),
        .I2(npu_4n_wstrb),
        .I3(\awaddr_lat_reg[4] ),
        .I4(npu_4n_aresetn),
        .I5(\wdata_lat_reg[31] [2]),
        .O(acc0_i_6__1_n_0));
  LUT6 #(
    .INIT(64'hB800000000000000)) 
    acc0_i_7__1
       (.I0(acc0_0),
        .I1(acc0_1),
        .I2(npu_4n_wstrb),
        .I3(\awaddr_lat_reg[4] ),
        .I4(npu_4n_aresetn),
        .I5(\wdata_lat_reg[31] [1]),
        .O(acc0_i_7__1_n_0));
  LUT6 #(
    .INIT(64'hB800000000000000)) 
    acc0_i_8__1
       (.I0(acc0_0),
        .I1(acc0_1),
        .I2(npu_4n_wstrb),
        .I3(\awaddr_lat_reg[4] ),
        .I4(npu_4n_aresetn),
        .I5(\wdata_lat_reg[31] [0]),
        .O(acc0_i_8__1_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    acc0_i_9
       (.I0(DUMMY_MUX_Z),
        .O(acc0_i_9_n_0));
  LUT6 #(
    .INIT(64'h0000CCCCFFF0AAAA)) 
    \axi_rdata[0]_i_1 
       (.I0(\axi_rdata_reg[0] ),
        .I1(\axi_rdata_reg[0]_0 ),
        .I2(\axi_rdata[0]_i_4_n_0 ),
        .I3(\axi_rdata_reg[0]_1 ),
        .I4(npu_4n_araddr[3]),
        .I5(npu_4n_araddr[2]),
        .O(D[0]));
  LUT6 #(
    .INIT(64'h2200000022F00000)) 
    \axi_rdata[0]_i_4 
       (.I0(acc_reg[0]),
        .I1(acc_reg[31]),
        .I2(P[0]),
        .I3(npu_4n_araddr[1]),
        .I4(npu_4n_araddr[0]),
        .I5(P[31]),
        .O(\axi_rdata[0]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'h0000CCCCFFF0AAAA)) 
    \axi_rdata[10]_i_1 
       (.I0(\axi_rdata_reg[10] ),
        .I1(\axi_rdata_reg[10]_0 ),
        .I2(\axi_rdata[10]_i_4_n_0 ),
        .I3(\axi_rdata_reg[10]_1 ),
        .I4(npu_4n_araddr[3]),
        .I5(npu_4n_araddr[2]),
        .O(D[10]));
  LUT6 #(
    .INIT(64'h2200000022F00000)) 
    \axi_rdata[10]_i_4 
       (.I0(acc_reg[10]),
        .I1(acc_reg[31]),
        .I2(P[10]),
        .I3(npu_4n_araddr[1]),
        .I4(npu_4n_araddr[0]),
        .I5(P[31]),
        .O(\axi_rdata[10]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'h0000CCCCFFF0AAAA)) 
    \axi_rdata[11]_i_1 
       (.I0(\axi_rdata_reg[11] ),
        .I1(\axi_rdata_reg[11]_0 ),
        .I2(\axi_rdata[11]_i_4_n_0 ),
        .I3(\axi_rdata_reg[11]_1 ),
        .I4(npu_4n_araddr[3]),
        .I5(npu_4n_araddr[2]),
        .O(D[11]));
  LUT6 #(
    .INIT(64'h2200000022F00000)) 
    \axi_rdata[11]_i_4 
       (.I0(acc_reg[11]),
        .I1(acc_reg[31]),
        .I2(P[11]),
        .I3(npu_4n_araddr[1]),
        .I4(npu_4n_araddr[0]),
        .I5(P[31]),
        .O(\axi_rdata[11]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'h0000CCCCFFF0AAAA)) 
    \axi_rdata[12]_i_1 
       (.I0(\axi_rdata_reg[12] ),
        .I1(\axi_rdata_reg[12]_0 ),
        .I2(\axi_rdata[12]_i_4_n_0 ),
        .I3(\axi_rdata_reg[12]_1 ),
        .I4(npu_4n_araddr[3]),
        .I5(npu_4n_araddr[2]),
        .O(D[12]));
  LUT6 #(
    .INIT(64'h2200000022F00000)) 
    \axi_rdata[12]_i_4 
       (.I0(acc_reg[12]),
        .I1(acc_reg[31]),
        .I2(P[12]),
        .I3(npu_4n_araddr[1]),
        .I4(npu_4n_araddr[0]),
        .I5(P[31]),
        .O(\axi_rdata[12]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'h0000CCCCFFF0AAAA)) 
    \axi_rdata[13]_i_1 
       (.I0(\axi_rdata_reg[13] ),
        .I1(\axi_rdata_reg[13]_0 ),
        .I2(\axi_rdata[13]_i_4_n_0 ),
        .I3(\axi_rdata_reg[13]_1 ),
        .I4(npu_4n_araddr[3]),
        .I5(npu_4n_araddr[2]),
        .O(D[13]));
  LUT6 #(
    .INIT(64'h2200000022F00000)) 
    \axi_rdata[13]_i_4 
       (.I0(acc_reg[13]),
        .I1(acc_reg[31]),
        .I2(P[13]),
        .I3(npu_4n_araddr[1]),
        .I4(npu_4n_araddr[0]),
        .I5(P[31]),
        .O(\axi_rdata[13]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'h0000CCCCFFF0AAAA)) 
    \axi_rdata[14]_i_1 
       (.I0(\axi_rdata_reg[14] ),
        .I1(\axi_rdata_reg[14]_0 ),
        .I2(\axi_rdata[14]_i_4_n_0 ),
        .I3(\axi_rdata_reg[14]_1 ),
        .I4(npu_4n_araddr[3]),
        .I5(npu_4n_araddr[2]),
        .O(D[14]));
  LUT6 #(
    .INIT(64'h2200000022F00000)) 
    \axi_rdata[14]_i_4 
       (.I0(acc_reg[14]),
        .I1(acc_reg[31]),
        .I2(P[14]),
        .I3(npu_4n_araddr[1]),
        .I4(npu_4n_araddr[0]),
        .I5(P[31]),
        .O(\axi_rdata[14]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'h0000CCCCFFF0AAAA)) 
    \axi_rdata[15]_i_1 
       (.I0(\axi_rdata_reg[15] ),
        .I1(\axi_rdata_reg[15]_0 ),
        .I2(\axi_rdata[15]_i_4_n_0 ),
        .I3(\axi_rdata_reg[15]_1 ),
        .I4(npu_4n_araddr[3]),
        .I5(npu_4n_araddr[2]),
        .O(D[15]));
  LUT6 #(
    .INIT(64'h2200000022F00000)) 
    \axi_rdata[15]_i_4 
       (.I0(acc_reg[15]),
        .I1(acc_reg[31]),
        .I2(P[15]),
        .I3(npu_4n_araddr[1]),
        .I4(npu_4n_araddr[0]),
        .I5(P[31]),
        .O(\axi_rdata[15]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'h0000CCCCFFF0AAAA)) 
    \axi_rdata[16]_i_1 
       (.I0(\axi_rdata_reg[16] ),
        .I1(\axi_rdata_reg[16]_0 ),
        .I2(\axi_rdata[16]_i_4_n_0 ),
        .I3(\axi_rdata_reg[16]_1 ),
        .I4(npu_4n_araddr[3]),
        .I5(npu_4n_araddr[2]),
        .O(D[16]));
  LUT6 #(
    .INIT(64'h2200000022F00000)) 
    \axi_rdata[16]_i_4 
       (.I0(acc_reg[16]),
        .I1(acc_reg[31]),
        .I2(P[16]),
        .I3(npu_4n_araddr[1]),
        .I4(npu_4n_araddr[0]),
        .I5(P[31]),
        .O(\axi_rdata[16]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'h0000CCCCFFF0AAAA)) 
    \axi_rdata[17]_i_1 
       (.I0(\axi_rdata_reg[17] ),
        .I1(\axi_rdata_reg[17]_0 ),
        .I2(\axi_rdata[17]_i_4_n_0 ),
        .I3(\axi_rdata_reg[17]_1 ),
        .I4(npu_4n_araddr[3]),
        .I5(npu_4n_araddr[2]),
        .O(D[17]));
  LUT6 #(
    .INIT(64'h2200000022F00000)) 
    \axi_rdata[17]_i_4 
       (.I0(acc_reg[17]),
        .I1(acc_reg[31]),
        .I2(P[17]),
        .I3(npu_4n_araddr[1]),
        .I4(npu_4n_araddr[0]),
        .I5(P[31]),
        .O(\axi_rdata[17]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'h0000CCCCFFF0AAAA)) 
    \axi_rdata[18]_i_1 
       (.I0(\axi_rdata_reg[18] ),
        .I1(\axi_rdata_reg[18]_0 ),
        .I2(\axi_rdata[18]_i_4_n_0 ),
        .I3(\axi_rdata_reg[18]_1 ),
        .I4(npu_4n_araddr[3]),
        .I5(npu_4n_araddr[2]),
        .O(D[18]));
  LUT6 #(
    .INIT(64'h2200000022F00000)) 
    \axi_rdata[18]_i_4 
       (.I0(acc_reg[18]),
        .I1(acc_reg[31]),
        .I2(P[18]),
        .I3(npu_4n_araddr[1]),
        .I4(npu_4n_araddr[0]),
        .I5(P[31]),
        .O(\axi_rdata[18]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'h0000CCCCFFF0AAAA)) 
    \axi_rdata[19]_i_1 
       (.I0(\axi_rdata_reg[19] ),
        .I1(\axi_rdata_reg[19]_0 ),
        .I2(\axi_rdata[19]_i_4_n_0 ),
        .I3(\axi_rdata_reg[19]_1 ),
        .I4(npu_4n_araddr[3]),
        .I5(npu_4n_araddr[2]),
        .O(D[19]));
  LUT6 #(
    .INIT(64'h2200000022F00000)) 
    \axi_rdata[19]_i_4 
       (.I0(acc_reg[19]),
        .I1(acc_reg[31]),
        .I2(P[19]),
        .I3(npu_4n_araddr[1]),
        .I4(npu_4n_araddr[0]),
        .I5(P[31]),
        .O(\axi_rdata[19]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'h0000CCCCFFF0AAAA)) 
    \axi_rdata[1]_i_1 
       (.I0(\axi_rdata_reg[1] ),
        .I1(\axi_rdata_reg[1]_0 ),
        .I2(\axi_rdata[1]_i_4_n_0 ),
        .I3(\axi_rdata_reg[1]_1 ),
        .I4(npu_4n_araddr[3]),
        .I5(npu_4n_araddr[2]),
        .O(D[1]));
  LUT6 #(
    .INIT(64'h2200000022F00000)) 
    \axi_rdata[1]_i_4 
       (.I0(acc_reg[1]),
        .I1(acc_reg[31]),
        .I2(P[1]),
        .I3(npu_4n_araddr[1]),
        .I4(npu_4n_araddr[0]),
        .I5(P[31]),
        .O(\axi_rdata[1]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'h0000CCCCFFF0AAAA)) 
    \axi_rdata[20]_i_1 
       (.I0(\axi_rdata_reg[20] ),
        .I1(\axi_rdata_reg[20]_0 ),
        .I2(\axi_rdata[20]_i_4_n_0 ),
        .I3(\axi_rdata_reg[20]_1 ),
        .I4(npu_4n_araddr[3]),
        .I5(npu_4n_araddr[2]),
        .O(D[20]));
  LUT6 #(
    .INIT(64'h2200000022F00000)) 
    \axi_rdata[20]_i_4 
       (.I0(acc_reg[20]),
        .I1(acc_reg[31]),
        .I2(P[20]),
        .I3(npu_4n_araddr[1]),
        .I4(npu_4n_araddr[0]),
        .I5(P[31]),
        .O(\axi_rdata[20]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'h0000CCCCFFF0AAAA)) 
    \axi_rdata[21]_i_1 
       (.I0(\axi_rdata_reg[21] ),
        .I1(\axi_rdata_reg[21]_0 ),
        .I2(\axi_rdata[21]_i_4_n_0 ),
        .I3(\axi_rdata_reg[21]_1 ),
        .I4(npu_4n_araddr[3]),
        .I5(npu_4n_araddr[2]),
        .O(D[21]));
  LUT6 #(
    .INIT(64'h2200000022F00000)) 
    \axi_rdata[21]_i_4 
       (.I0(acc_reg[21]),
        .I1(acc_reg[31]),
        .I2(P[21]),
        .I3(npu_4n_araddr[1]),
        .I4(npu_4n_araddr[0]),
        .I5(P[31]),
        .O(\axi_rdata[21]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'h0000CCCCFFF0AAAA)) 
    \axi_rdata[22]_i_1 
       (.I0(\axi_rdata_reg[22] ),
        .I1(\axi_rdata_reg[22]_0 ),
        .I2(\axi_rdata[22]_i_4_n_0 ),
        .I3(\axi_rdata_reg[22]_1 ),
        .I4(npu_4n_araddr[3]),
        .I5(npu_4n_araddr[2]),
        .O(D[22]));
  LUT6 #(
    .INIT(64'h2200000022F00000)) 
    \axi_rdata[22]_i_4 
       (.I0(acc_reg[22]),
        .I1(acc_reg[31]),
        .I2(P[22]),
        .I3(npu_4n_araddr[1]),
        .I4(npu_4n_araddr[0]),
        .I5(P[31]),
        .O(\axi_rdata[22]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'h0000CCCCFFF0AAAA)) 
    \axi_rdata[23]_i_1 
       (.I0(\axi_rdata_reg[23] ),
        .I1(\axi_rdata_reg[23]_0 ),
        .I2(\axi_rdata[23]_i_4_n_0 ),
        .I3(\axi_rdata_reg[23]_1 ),
        .I4(npu_4n_araddr[3]),
        .I5(npu_4n_araddr[2]),
        .O(D[23]));
  LUT6 #(
    .INIT(64'h2200000022F00000)) 
    \axi_rdata[23]_i_4 
       (.I0(acc_reg[23]),
        .I1(acc_reg[31]),
        .I2(P[23]),
        .I3(npu_4n_araddr[1]),
        .I4(npu_4n_araddr[0]),
        .I5(P[31]),
        .O(\axi_rdata[23]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'h0000CCCCFFF0AAAA)) 
    \axi_rdata[24]_i_1 
       (.I0(\axi_rdata_reg[24] ),
        .I1(\axi_rdata_reg[24]_0 ),
        .I2(\axi_rdata[24]_i_4_n_0 ),
        .I3(\axi_rdata_reg[24]_1 ),
        .I4(npu_4n_araddr[3]),
        .I5(npu_4n_araddr[2]),
        .O(D[24]));
  LUT6 #(
    .INIT(64'h2200000022F00000)) 
    \axi_rdata[24]_i_4 
       (.I0(acc_reg[24]),
        .I1(acc_reg[31]),
        .I2(P[24]),
        .I3(npu_4n_araddr[1]),
        .I4(npu_4n_araddr[0]),
        .I5(P[31]),
        .O(\axi_rdata[24]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'h0000CCCCFFF0AAAA)) 
    \axi_rdata[25]_i_1 
       (.I0(\axi_rdata_reg[25] ),
        .I1(\axi_rdata_reg[25]_0 ),
        .I2(\axi_rdata[25]_i_4_n_0 ),
        .I3(\axi_rdata_reg[25]_1 ),
        .I4(npu_4n_araddr[3]),
        .I5(npu_4n_araddr[2]),
        .O(D[25]));
  LUT6 #(
    .INIT(64'h2200000022F00000)) 
    \axi_rdata[25]_i_4 
       (.I0(acc_reg[25]),
        .I1(acc_reg[31]),
        .I2(P[25]),
        .I3(npu_4n_araddr[1]),
        .I4(npu_4n_araddr[0]),
        .I5(P[31]),
        .O(\axi_rdata[25]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'h0000CCCCFFF0AAAA)) 
    \axi_rdata[26]_i_1 
       (.I0(\axi_rdata_reg[26] ),
        .I1(\axi_rdata_reg[26]_0 ),
        .I2(\axi_rdata[26]_i_4_n_0 ),
        .I3(\axi_rdata_reg[26]_1 ),
        .I4(npu_4n_araddr[3]),
        .I5(npu_4n_araddr[2]),
        .O(D[26]));
  LUT6 #(
    .INIT(64'h2200000022F00000)) 
    \axi_rdata[26]_i_4 
       (.I0(acc_reg[26]),
        .I1(acc_reg[31]),
        .I2(P[26]),
        .I3(npu_4n_araddr[1]),
        .I4(npu_4n_araddr[0]),
        .I5(P[31]),
        .O(\axi_rdata[26]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'h0000CCCCFFF0AAAA)) 
    \axi_rdata[27]_i_1 
       (.I0(\axi_rdata_reg[27] ),
        .I1(\axi_rdata_reg[27]_0 ),
        .I2(\axi_rdata[27]_i_4_n_0 ),
        .I3(\axi_rdata_reg[27]_1 ),
        .I4(npu_4n_araddr[3]),
        .I5(npu_4n_araddr[2]),
        .O(D[27]));
  LUT6 #(
    .INIT(64'h2200000022F00000)) 
    \axi_rdata[27]_i_4 
       (.I0(acc_reg[27]),
        .I1(acc_reg[31]),
        .I2(P[27]),
        .I3(npu_4n_araddr[1]),
        .I4(npu_4n_araddr[0]),
        .I5(P[31]),
        .O(\axi_rdata[27]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'h0000CCCCFFF0AAAA)) 
    \axi_rdata[28]_i_1 
       (.I0(\axi_rdata_reg[28] ),
        .I1(\axi_rdata_reg[28]_0 ),
        .I2(\axi_rdata[28]_i_4_n_0 ),
        .I3(\axi_rdata_reg[28]_1 ),
        .I4(npu_4n_araddr[3]),
        .I5(npu_4n_araddr[2]),
        .O(D[28]));
  LUT6 #(
    .INIT(64'h2200000022F00000)) 
    \axi_rdata[28]_i_4 
       (.I0(acc_reg[28]),
        .I1(acc_reg[31]),
        .I2(P[28]),
        .I3(npu_4n_araddr[1]),
        .I4(npu_4n_araddr[0]),
        .I5(P[31]),
        .O(\axi_rdata[28]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'h0000CCCCFFF0AAAA)) 
    \axi_rdata[29]_i_1 
       (.I0(\axi_rdata_reg[29] ),
        .I1(\axi_rdata_reg[29]_0 ),
        .I2(\axi_rdata[29]_i_4_n_0 ),
        .I3(\axi_rdata_reg[29]_1 ),
        .I4(npu_4n_araddr[3]),
        .I5(npu_4n_araddr[2]),
        .O(D[29]));
  LUT6 #(
    .INIT(64'h2200000022F00000)) 
    \axi_rdata[29]_i_4 
       (.I0(acc_reg[29]),
        .I1(acc_reg[31]),
        .I2(P[29]),
        .I3(npu_4n_araddr[1]),
        .I4(npu_4n_araddr[0]),
        .I5(P[31]),
        .O(\axi_rdata[29]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'h0000CCCCFFF0AAAA)) 
    \axi_rdata[2]_i_1 
       (.I0(\axi_rdata_reg[2] ),
        .I1(\axi_rdata_reg[2]_0 ),
        .I2(\axi_rdata[2]_i_4_n_0 ),
        .I3(\axi_rdata_reg[2]_1 ),
        .I4(npu_4n_araddr[3]),
        .I5(npu_4n_araddr[2]),
        .O(D[2]));
  LUT6 #(
    .INIT(64'h2200000022F00000)) 
    \axi_rdata[2]_i_4 
       (.I0(acc_reg[2]),
        .I1(acc_reg[31]),
        .I2(P[2]),
        .I3(npu_4n_araddr[1]),
        .I4(npu_4n_araddr[0]),
        .I5(P[31]),
        .O(\axi_rdata[2]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'h0000CCCCFFF0AAAA)) 
    \axi_rdata[30]_i_1 
       (.I0(\axi_rdata_reg[30] ),
        .I1(\axi_rdata_reg[30]_0 ),
        .I2(\axi_rdata[30]_i_4_n_0 ),
        .I3(\axi_rdata_reg[30]_1 ),
        .I4(npu_4n_araddr[3]),
        .I5(npu_4n_araddr[2]),
        .O(D[30]));
  LUT6 #(
    .INIT(64'h2200000022F00000)) 
    \axi_rdata[30]_i_4 
       (.I0(acc_reg[30]),
        .I1(acc_reg[31]),
        .I2(P[30]),
        .I3(npu_4n_araddr[1]),
        .I4(npu_4n_araddr[0]),
        .I5(P[31]),
        .O(\axi_rdata[30]_i_4_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \axi_rdata[31]_i_1 
       (.I0(npu_4n_aresetn),
        .O(p_0_in__0));
  LUT6 #(
    .INIT(64'h0000CCCCFFF0AAAA)) 
    \axi_rdata[3]_i_1 
       (.I0(\axi_rdata_reg[3] ),
        .I1(\axi_rdata_reg[3]_0 ),
        .I2(\axi_rdata[3]_i_4_n_0 ),
        .I3(\axi_rdata_reg[3]_1 ),
        .I4(npu_4n_araddr[3]),
        .I5(npu_4n_araddr[2]),
        .O(D[3]));
  LUT6 #(
    .INIT(64'h2200000022F00000)) 
    \axi_rdata[3]_i_4 
       (.I0(acc_reg[3]),
        .I1(acc_reg[31]),
        .I2(P[3]),
        .I3(npu_4n_araddr[1]),
        .I4(npu_4n_araddr[0]),
        .I5(P[31]),
        .O(\axi_rdata[3]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'h0000CCCCFFF0AAAA)) 
    \axi_rdata[4]_i_1 
       (.I0(\axi_rdata_reg[4] ),
        .I1(\axi_rdata_reg[4]_0 ),
        .I2(\axi_rdata[4]_i_4_n_0 ),
        .I3(\axi_rdata_reg[4]_1 ),
        .I4(npu_4n_araddr[3]),
        .I5(npu_4n_araddr[2]),
        .O(D[4]));
  LUT6 #(
    .INIT(64'h2200000022F00000)) 
    \axi_rdata[4]_i_4 
       (.I0(acc_reg[4]),
        .I1(acc_reg[31]),
        .I2(P[4]),
        .I3(npu_4n_araddr[1]),
        .I4(npu_4n_araddr[0]),
        .I5(P[31]),
        .O(\axi_rdata[4]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'h0000CCCCFFF0AAAA)) 
    \axi_rdata[5]_i_1 
       (.I0(\axi_rdata_reg[5] ),
        .I1(\axi_rdata_reg[5]_0 ),
        .I2(\axi_rdata[5]_i_4_n_0 ),
        .I3(\axi_rdata_reg[5]_1 ),
        .I4(npu_4n_araddr[3]),
        .I5(npu_4n_araddr[2]),
        .O(D[5]));
  LUT6 #(
    .INIT(64'h2200000022F00000)) 
    \axi_rdata[5]_i_4 
       (.I0(acc_reg[5]),
        .I1(acc_reg[31]),
        .I2(P[5]),
        .I3(npu_4n_araddr[1]),
        .I4(npu_4n_araddr[0]),
        .I5(P[31]),
        .O(\axi_rdata[5]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'h0000CCCCFFF0AAAA)) 
    \axi_rdata[6]_i_1 
       (.I0(\axi_rdata_reg[6] ),
        .I1(\axi_rdata_reg[6]_0 ),
        .I2(\axi_rdata[6]_i_4_n_0 ),
        .I3(\axi_rdata_reg[6]_1 ),
        .I4(npu_4n_araddr[3]),
        .I5(npu_4n_araddr[2]),
        .O(D[6]));
  LUT6 #(
    .INIT(64'h2200000022F00000)) 
    \axi_rdata[6]_i_4 
       (.I0(acc_reg[6]),
        .I1(acc_reg[31]),
        .I2(P[6]),
        .I3(npu_4n_araddr[1]),
        .I4(npu_4n_araddr[0]),
        .I5(P[31]),
        .O(\axi_rdata[6]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'h0000CCCCFFF0AAAA)) 
    \axi_rdata[7]_i_1 
       (.I0(\axi_rdata_reg[7] ),
        .I1(\axi_rdata_reg[7]_0 ),
        .I2(\axi_rdata[7]_i_4_n_0 ),
        .I3(\axi_rdata_reg[7]_1 ),
        .I4(npu_4n_araddr[3]),
        .I5(npu_4n_araddr[2]),
        .O(D[7]));
  LUT6 #(
    .INIT(64'h2200000022F00000)) 
    \axi_rdata[7]_i_4 
       (.I0(acc_reg[7]),
        .I1(acc_reg[31]),
        .I2(P[7]),
        .I3(npu_4n_araddr[1]),
        .I4(npu_4n_araddr[0]),
        .I5(P[31]),
        .O(\axi_rdata[7]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'h0000CCCCFFF0AAAA)) 
    \axi_rdata[8]_i_1 
       (.I0(\axi_rdata_reg[8] ),
        .I1(\axi_rdata_reg[8]_0 ),
        .I2(\axi_rdata[8]_i_4_n_0 ),
        .I3(\axi_rdata_reg[8]_1 ),
        .I4(npu_4n_araddr[3]),
        .I5(npu_4n_araddr[2]),
        .O(D[8]));
  LUT6 #(
    .INIT(64'h2200000022F00000)) 
    \axi_rdata[8]_i_4 
       (.I0(acc_reg[8]),
        .I1(acc_reg[31]),
        .I2(P[8]),
        .I3(npu_4n_araddr[1]),
        .I4(npu_4n_araddr[0]),
        .I5(P[31]),
        .O(\axi_rdata[8]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'h0000CCCCFFF0AAAA)) 
    \axi_rdata[9]_i_1 
       (.I0(\axi_rdata_reg[9] ),
        .I1(\axi_rdata_reg[9]_0 ),
        .I2(\axi_rdata[9]_i_4_n_0 ),
        .I3(\axi_rdata_reg[9]_1 ),
        .I4(npu_4n_araddr[3]),
        .I5(npu_4n_araddr[2]),
        .O(D[9]));
  LUT6 #(
    .INIT(64'h2200000022F00000)) 
    \axi_rdata[9]_i_4 
       (.I0(acc_reg[9]),
        .I1(acc_reg[31]),
        .I2(P[9]),
        .I3(npu_4n_araddr[1]),
        .I4(npu_4n_araddr[0]),
        .I5(P[31]),
        .O(\axi_rdata[9]_i_4_n_0 ));
  LUT3 #(
    .INIT(8'hB8)) 
    \loadb[3]_i_3 
       (.I0(\loadb_reg[3] ),
        .I1(\loadb_reg[3]_0 ),
        .I2(npu_4n_awaddr),
        .O(\awaddr_lat_reg[5] ));
  (* SOFT_HLUTNM = "soft_lutpair12" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \slv_reg0[24]_i_1 
       (.I0(\slv_reg3_reg[31] [0]),
        .I1(acc0_1),
        .I2(npu_4n_wdata[0]),
        .O(\wdata_lat_reg[31] [0]));
  (* SOFT_HLUTNM = "soft_lutpair12" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \slv_reg0[25]_i_1 
       (.I0(\slv_reg3_reg[31] [1]),
        .I1(acc0_1),
        .I2(npu_4n_wdata[1]),
        .O(\wdata_lat_reg[31] [1]));
  (* SOFT_HLUTNM = "soft_lutpair11" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \slv_reg0[26]_i_1 
       (.I0(\slv_reg3_reg[31] [2]),
        .I1(acc0_1),
        .I2(npu_4n_wdata[2]),
        .O(\wdata_lat_reg[31] [2]));
  (* SOFT_HLUTNM = "soft_lutpair11" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \slv_reg0[27]_i_1 
       (.I0(\slv_reg3_reg[31] [3]),
        .I1(acc0_1),
        .I2(npu_4n_wdata[3]),
        .O(\wdata_lat_reg[31] [3]));
  (* SOFT_HLUTNM = "soft_lutpair10" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \slv_reg0[28]_i_1 
       (.I0(\slv_reg3_reg[31] [4]),
        .I1(acc0_1),
        .I2(npu_4n_wdata[4]),
        .O(\wdata_lat_reg[31] [4]));
  (* SOFT_HLUTNM = "soft_lutpair10" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \slv_reg0[29]_i_1 
       (.I0(\slv_reg3_reg[31] [5]),
        .I1(acc0_1),
        .I2(npu_4n_wdata[5]),
        .O(\wdata_lat_reg[31] [5]));
  (* SOFT_HLUTNM = "soft_lutpair9" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \slv_reg0[30]_i_1 
       (.I0(\slv_reg3_reg[31] [6]),
        .I1(acc0_1),
        .I2(npu_4n_wdata[6]),
        .O(\wdata_lat_reg[31] [6]));
  (* SOFT_HLUTNM = "soft_lutpair9" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \slv_reg0[31]_i_2 
       (.I0(\slv_reg3_reg[31] [7]),
        .I1(acc0_1),
        .I2(npu_4n_wdata[7]),
        .O(\wdata_lat_reg[31] [7]));
endmodule

(* ORIG_REF_NAME = "mac" *) 
module NPU_Block_Design_npu_4n_0_0_mac_3
   (acc0_0,
    acc0_1,
    acc0_2,
    acc0_3,
    acc0_4,
    acc0_5,
    acc0_6,
    acc0_7,
    acc0_8,
    acc0_9,
    acc0_10,
    acc0_11,
    acc0_12,
    acc0_13,
    acc0_14,
    acc0_15,
    acc0_16,
    acc0_17,
    acc0_18,
    acc0_19,
    acc0_20,
    acc0_21,
    acc0_22,
    acc0_23,
    acc0_24,
    acc0_25,
    acc0_26,
    acc0_27,
    acc0_28,
    acc0_29,
    acc0_30,
    D,
    P,
    npu_4n_araddr,
    Q,
    acc0_31,
    npu_4n_wstrb,
    acc0_32,
    npu_4n_aresetn,
    \slv_reg3_reg[23] ,
    npu_4n_wdata,
    E,
    npu_4n_aclk,
    p_0_in__0,
    RSTP,
    B,
    acc0_33,
    DUMMY_MUX_Z);
  output acc0_0;
  output acc0_1;
  output acc0_2;
  output acc0_3;
  output acc0_4;
  output acc0_5;
  output acc0_6;
  output acc0_7;
  output acc0_8;
  output acc0_9;
  output acc0_10;
  output acc0_11;
  output acc0_12;
  output acc0_13;
  output acc0_14;
  output acc0_15;
  output acc0_16;
  output acc0_17;
  output acc0_18;
  output acc0_19;
  output acc0_20;
  output acc0_21;
  output acc0_22;
  output acc0_23;
  output acc0_24;
  output acc0_25;
  output acc0_26;
  output acc0_27;
  output acc0_28;
  output acc0_29;
  output acc0_30;
  output [7:0]D;
  input [31:0]P;
  input [1:0]npu_4n_araddr;
  input [0:0]Q;
  input acc0_31;
  input [0:0]npu_4n_wstrb;
  input acc0_32;
  input npu_4n_aresetn;
  input [7:0]\slv_reg3_reg[23] ;
  input [7:0]npu_4n_wdata;
  input [0:0]E;
  input npu_4n_aclk;
  input p_0_in__0;
  input RSTP;
  input [7:0]B;
  input [31:0]acc0_33;
  input DUMMY_MUX_Z;

  wire [7:0]B;
  wire [7:0]D;
  wire DUMMY_MUX_Z;
  wire [0:0]E;
  wire [31:0]P;
  wire [0:0]Q;
  wire RSTP;
  wire acc0_0;
  wire acc0_1;
  wire acc0_10;
  wire acc0_11;
  wire acc0_12;
  wire acc0_13;
  wire acc0_14;
  wire acc0_15;
  wire acc0_16;
  wire acc0_17;
  wire acc0_18;
  wire acc0_19;
  wire acc0_2;
  wire acc0_20;
  wire acc0_21;
  wire acc0_22;
  wire acc0_23;
  wire acc0_24;
  wire acc0_25;
  wire acc0_26;
  wire acc0_27;
  wire acc0_28;
  wire acc0_29;
  wire acc0_3;
  wire acc0_30;
  wire acc0_31;
  wire acc0_32;
  wire [31:0]acc0_33;
  wire acc0_4;
  wire acc0_5;
  wire acc0_6;
  wire acc0_7;
  wire acc0_8;
  wire acc0_9;
  wire acc0_i_1__0_n_0;
  wire acc0_i_2__1_n_0;
  wire acc0_i_3__0_n_0;
  wire acc0_i_4__0_n_0;
  wire acc0_i_5__0_n_0;
  wire acc0_i_6__0_n_0;
  wire acc0_i_7__0_n_0;
  wire acc0_i_8__0_n_0;
  wire acc0_i_9_n_0;
  wire [31:0]acc_reg;
  wire npu_4n_aclk;
  wire [1:0]npu_4n_araddr;
  wire npu_4n_aresetn;
  wire [7:0]npu_4n_wdata;
  wire [0:0]npu_4n_wstrb;
  wire p_0_in__0;
  wire [7:0]\slv_reg3_reg[23] ;
  wire NLW_acc0_CARRYCASCOUT_UNCONNECTED;
  wire NLW_acc0_MULTSIGNOUT_UNCONNECTED;
  wire NLW_acc0_OVERFLOW_UNCONNECTED;
  wire NLW_acc0_PATTERNBDETECT_UNCONNECTED;
  wire NLW_acc0_PATTERNDETECT_UNCONNECTED;
  wire NLW_acc0_UNDERFLOW_UNCONNECTED;
  wire [29:0]NLW_acc0_ACOUT_UNCONNECTED;
  wire [17:0]NLW_acc0_BCOUT_UNCONNECTED;
  wire [3:0]NLW_acc0_CARRYOUT_UNCONNECTED;
  wire [47:32]NLW_acc0_P_UNCONNECTED;
  wire [47:0]NLW_acc0_PCOUT_UNCONNECTED;

  DSP48E1 #(
    .ACASCREG(1),
    .ADREG(1),
    .ALUMODEREG(0),
    .AREG(1),
    .AUTORESET_PATDET("NO_RESET"),
    .A_INPUT("DIRECT"),
    .BCASCREG(1),
    .BREG(1),
    .B_INPUT("DIRECT"),
    .CARRYINREG(0),
    .CARRYINSELREG(0),
    .CREG(0),
    .DREG(1),
    .INMODEREG(0),
    .MASK(48'h3FFFFFFFFFFF),
    .MREG(1),
    .OPMODEREG(0),
    .PATTERN(48'h000000000000),
    .PREG(1),
    .SEL_MASK("MASK"),
    .SEL_PATTERN("PATTERN"),
    .USE_DPORT("FALSE"),
    .USE_MULT("MULTIPLY"),
    .USE_PATTERN_DETECT("NO_PATDET"),
    .USE_SIMD("ONE48")) 
    acc0
       (.A({acc0_i_1__0_n_0,acc0_i_1__0_n_0,acc0_i_1__0_n_0,acc0_i_1__0_n_0,acc0_i_1__0_n_0,acc0_i_1__0_n_0,acc0_i_1__0_n_0,acc0_i_1__0_n_0,acc0_i_1__0_n_0,acc0_i_1__0_n_0,acc0_i_1__0_n_0,acc0_i_1__0_n_0,acc0_i_1__0_n_0,acc0_i_1__0_n_0,acc0_i_1__0_n_0,acc0_i_1__0_n_0,acc0_i_1__0_n_0,acc0_i_1__0_n_0,acc0_i_1__0_n_0,acc0_i_1__0_n_0,acc0_i_1__0_n_0,acc0_i_1__0_n_0,acc0_i_1__0_n_0,acc0_i_2__1_n_0,acc0_i_3__0_n_0,acc0_i_4__0_n_0,acc0_i_5__0_n_0,acc0_i_6__0_n_0,acc0_i_7__0_n_0,acc0_i_8__0_n_0}),
        .ACIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ACOUT(NLW_acc0_ACOUT_UNCONNECTED[29:0]),
        .ALUMODE({1'b0,1'b0,1'b0,1'b0}),
        .B({B[7],B[7],B[7],B[7],B[7],B[7],B[7],B[7],B[7],B[7],B}),
        .BCIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .BCOUT(NLW_acc0_BCOUT_UNCONNECTED[17:0]),
        .C({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,acc0_33}),
        .CARRYCASCIN(1'b0),
        .CARRYCASCOUT(NLW_acc0_CARRYCASCOUT_UNCONNECTED),
        .CARRYIN(1'b0),
        .CARRYINSEL({1'b0,1'b0,1'b0}),
        .CARRYOUT(NLW_acc0_CARRYOUT_UNCONNECTED[3:0]),
        .CEA1(1'b0),
        .CEA2(1'b1),
        .CEAD(1'b0),
        .CEALUMODE(1'b0),
        .CEB1(1'b0),
        .CEB2(E),
        .CEC(1'b0),
        .CECARRYIN(1'b0),
        .CECTRL(1'b0),
        .CED(1'b0),
        .CEINMODE(1'b0),
        .CEM(1'b1),
        .CEP(1'b1),
        .CLK(npu_4n_aclk),
        .D({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .INMODE({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .MULTSIGNIN(1'b0),
        .MULTSIGNOUT(NLW_acc0_MULTSIGNOUT_UNCONNECTED),
        .OPMODE({1'b0,1'b1,DUMMY_MUX_Z,1'b0,acc0_i_9_n_0,1'b0,acc0_i_9_n_0}),
        .OVERFLOW(NLW_acc0_OVERFLOW_UNCONNECTED),
        .P({NLW_acc0_P_UNCONNECTED[47:32],acc_reg}),
        .PATTERNBDETECT(NLW_acc0_PATTERNBDETECT_UNCONNECTED),
        .PATTERNDETECT(NLW_acc0_PATTERNDETECT_UNCONNECTED),
        .PCIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .PCOUT(NLW_acc0_PCOUT_UNCONNECTED[47:0]),
        .RSTA(1'b0),
        .RSTALLCARRYIN(1'b0),
        .RSTALUMODE(1'b0),
        .RSTB(p_0_in__0),
        .RSTC(1'b0),
        .RSTCTRL(1'b0),
        .RSTD(1'b0),
        .RSTINMODE(1'b0),
        .RSTM(RSTP),
        .RSTP(RSTP),
        .UNDERFLOW(NLW_acc0_UNDERFLOW_UNCONNECTED));
  LUT6 #(
    .INIT(64'hB800000000000000)) 
    acc0_i_1__0
       (.I0(Q),
        .I1(acc0_31),
        .I2(npu_4n_wstrb),
        .I3(acc0_32),
        .I4(npu_4n_aresetn),
        .I5(D[7]),
        .O(acc0_i_1__0_n_0));
  LUT6 #(
    .INIT(64'hB800000000000000)) 
    acc0_i_2__1
       (.I0(Q),
        .I1(acc0_31),
        .I2(npu_4n_wstrb),
        .I3(acc0_32),
        .I4(npu_4n_aresetn),
        .I5(D[6]),
        .O(acc0_i_2__1_n_0));
  LUT6 #(
    .INIT(64'hB800000000000000)) 
    acc0_i_3__0
       (.I0(Q),
        .I1(acc0_31),
        .I2(npu_4n_wstrb),
        .I3(acc0_32),
        .I4(npu_4n_aresetn),
        .I5(D[5]),
        .O(acc0_i_3__0_n_0));
  LUT6 #(
    .INIT(64'hB800000000000000)) 
    acc0_i_4__0
       (.I0(Q),
        .I1(acc0_31),
        .I2(npu_4n_wstrb),
        .I3(acc0_32),
        .I4(npu_4n_aresetn),
        .I5(D[4]),
        .O(acc0_i_4__0_n_0));
  LUT6 #(
    .INIT(64'hB800000000000000)) 
    acc0_i_5__0
       (.I0(Q),
        .I1(acc0_31),
        .I2(npu_4n_wstrb),
        .I3(acc0_32),
        .I4(npu_4n_aresetn),
        .I5(D[3]),
        .O(acc0_i_5__0_n_0));
  LUT6 #(
    .INIT(64'hB800000000000000)) 
    acc0_i_6__0
       (.I0(Q),
        .I1(acc0_31),
        .I2(npu_4n_wstrb),
        .I3(acc0_32),
        .I4(npu_4n_aresetn),
        .I5(D[2]),
        .O(acc0_i_6__0_n_0));
  LUT6 #(
    .INIT(64'hB800000000000000)) 
    acc0_i_7__0
       (.I0(Q),
        .I1(acc0_31),
        .I2(npu_4n_wstrb),
        .I3(acc0_32),
        .I4(npu_4n_aresetn),
        .I5(D[1]),
        .O(acc0_i_7__0_n_0));
  LUT6 #(
    .INIT(64'hB800000000000000)) 
    acc0_i_8__0
       (.I0(Q),
        .I1(acc0_31),
        .I2(npu_4n_wstrb),
        .I3(acc0_32),
        .I4(npu_4n_aresetn),
        .I5(D[0]),
        .O(acc0_i_8__0_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    acc0_i_9
       (.I0(DUMMY_MUX_Z),
        .O(acc0_i_9_n_0));
  LUT6 #(
    .INIT(64'h00220000002200F0)) 
    \axi_rdata[0]_i_5 
       (.I0(acc_reg[0]),
        .I1(acc_reg[31]),
        .I2(P[0]),
        .I3(npu_4n_araddr[0]),
        .I4(npu_4n_araddr[1]),
        .I5(P[31]),
        .O(acc0_0));
  LUT6 #(
    .INIT(64'h00220000002200F0)) 
    \axi_rdata[10]_i_5 
       (.I0(acc_reg[10]),
        .I1(acc_reg[31]),
        .I2(P[10]),
        .I3(npu_4n_araddr[0]),
        .I4(npu_4n_araddr[1]),
        .I5(P[31]),
        .O(acc0_10));
  LUT6 #(
    .INIT(64'h00220000002200F0)) 
    \axi_rdata[11]_i_5 
       (.I0(acc_reg[11]),
        .I1(acc_reg[31]),
        .I2(P[11]),
        .I3(npu_4n_araddr[0]),
        .I4(npu_4n_araddr[1]),
        .I5(P[31]),
        .O(acc0_11));
  LUT6 #(
    .INIT(64'h00220000002200F0)) 
    \axi_rdata[12]_i_5 
       (.I0(acc_reg[12]),
        .I1(acc_reg[31]),
        .I2(P[12]),
        .I3(npu_4n_araddr[0]),
        .I4(npu_4n_araddr[1]),
        .I5(P[31]),
        .O(acc0_12));
  LUT6 #(
    .INIT(64'h00220000002200F0)) 
    \axi_rdata[13]_i_5 
       (.I0(acc_reg[13]),
        .I1(acc_reg[31]),
        .I2(P[13]),
        .I3(npu_4n_araddr[0]),
        .I4(npu_4n_araddr[1]),
        .I5(P[31]),
        .O(acc0_13));
  LUT6 #(
    .INIT(64'h00220000002200F0)) 
    \axi_rdata[14]_i_5 
       (.I0(acc_reg[14]),
        .I1(acc_reg[31]),
        .I2(P[14]),
        .I3(npu_4n_araddr[0]),
        .I4(npu_4n_araddr[1]),
        .I5(P[31]),
        .O(acc0_14));
  LUT6 #(
    .INIT(64'h00220000002200F0)) 
    \axi_rdata[15]_i_5 
       (.I0(acc_reg[15]),
        .I1(acc_reg[31]),
        .I2(P[15]),
        .I3(npu_4n_araddr[0]),
        .I4(npu_4n_araddr[1]),
        .I5(P[31]),
        .O(acc0_15));
  LUT6 #(
    .INIT(64'h00220000002200F0)) 
    \axi_rdata[16]_i_5 
       (.I0(acc_reg[16]),
        .I1(acc_reg[31]),
        .I2(P[16]),
        .I3(npu_4n_araddr[0]),
        .I4(npu_4n_araddr[1]),
        .I5(P[31]),
        .O(acc0_16));
  LUT6 #(
    .INIT(64'h00220000002200F0)) 
    \axi_rdata[17]_i_5 
       (.I0(acc_reg[17]),
        .I1(acc_reg[31]),
        .I2(P[17]),
        .I3(npu_4n_araddr[0]),
        .I4(npu_4n_araddr[1]),
        .I5(P[31]),
        .O(acc0_17));
  LUT6 #(
    .INIT(64'h00220000002200F0)) 
    \axi_rdata[18]_i_5 
       (.I0(acc_reg[18]),
        .I1(acc_reg[31]),
        .I2(P[18]),
        .I3(npu_4n_araddr[0]),
        .I4(npu_4n_araddr[1]),
        .I5(P[31]),
        .O(acc0_18));
  LUT6 #(
    .INIT(64'h00220000002200F0)) 
    \axi_rdata[19]_i_5 
       (.I0(acc_reg[19]),
        .I1(acc_reg[31]),
        .I2(P[19]),
        .I3(npu_4n_araddr[0]),
        .I4(npu_4n_araddr[1]),
        .I5(P[31]),
        .O(acc0_19));
  LUT6 #(
    .INIT(64'h00220000002200F0)) 
    \axi_rdata[1]_i_5 
       (.I0(acc_reg[1]),
        .I1(acc_reg[31]),
        .I2(P[1]),
        .I3(npu_4n_araddr[0]),
        .I4(npu_4n_araddr[1]),
        .I5(P[31]),
        .O(acc0_1));
  LUT6 #(
    .INIT(64'h00220000002200F0)) 
    \axi_rdata[20]_i_5 
       (.I0(acc_reg[20]),
        .I1(acc_reg[31]),
        .I2(P[20]),
        .I3(npu_4n_araddr[0]),
        .I4(npu_4n_araddr[1]),
        .I5(P[31]),
        .O(acc0_20));
  LUT6 #(
    .INIT(64'h00220000002200F0)) 
    \axi_rdata[21]_i_5 
       (.I0(acc_reg[21]),
        .I1(acc_reg[31]),
        .I2(P[21]),
        .I3(npu_4n_araddr[0]),
        .I4(npu_4n_araddr[1]),
        .I5(P[31]),
        .O(acc0_21));
  LUT6 #(
    .INIT(64'h00220000002200F0)) 
    \axi_rdata[22]_i_5 
       (.I0(acc_reg[22]),
        .I1(acc_reg[31]),
        .I2(P[22]),
        .I3(npu_4n_araddr[0]),
        .I4(npu_4n_araddr[1]),
        .I5(P[31]),
        .O(acc0_22));
  LUT6 #(
    .INIT(64'h00220000002200F0)) 
    \axi_rdata[23]_i_5 
       (.I0(acc_reg[23]),
        .I1(acc_reg[31]),
        .I2(P[23]),
        .I3(npu_4n_araddr[0]),
        .I4(npu_4n_araddr[1]),
        .I5(P[31]),
        .O(acc0_23));
  LUT6 #(
    .INIT(64'h00220000002200F0)) 
    \axi_rdata[24]_i_5 
       (.I0(acc_reg[24]),
        .I1(acc_reg[31]),
        .I2(P[24]),
        .I3(npu_4n_araddr[0]),
        .I4(npu_4n_araddr[1]),
        .I5(P[31]),
        .O(acc0_24));
  LUT6 #(
    .INIT(64'h00220000002200F0)) 
    \axi_rdata[25]_i_5 
       (.I0(acc_reg[25]),
        .I1(acc_reg[31]),
        .I2(P[25]),
        .I3(npu_4n_araddr[0]),
        .I4(npu_4n_araddr[1]),
        .I5(P[31]),
        .O(acc0_25));
  LUT6 #(
    .INIT(64'h00220000002200F0)) 
    \axi_rdata[26]_i_5 
       (.I0(acc_reg[26]),
        .I1(acc_reg[31]),
        .I2(P[26]),
        .I3(npu_4n_araddr[0]),
        .I4(npu_4n_araddr[1]),
        .I5(P[31]),
        .O(acc0_26));
  LUT6 #(
    .INIT(64'h00220000002200F0)) 
    \axi_rdata[27]_i_5 
       (.I0(acc_reg[27]),
        .I1(acc_reg[31]),
        .I2(P[27]),
        .I3(npu_4n_araddr[0]),
        .I4(npu_4n_araddr[1]),
        .I5(P[31]),
        .O(acc0_27));
  LUT6 #(
    .INIT(64'h00220000002200F0)) 
    \axi_rdata[28]_i_5 
       (.I0(acc_reg[28]),
        .I1(acc_reg[31]),
        .I2(P[28]),
        .I3(npu_4n_araddr[0]),
        .I4(npu_4n_araddr[1]),
        .I5(P[31]),
        .O(acc0_28));
  LUT6 #(
    .INIT(64'h00220000002200F0)) 
    \axi_rdata[29]_i_5 
       (.I0(acc_reg[29]),
        .I1(acc_reg[31]),
        .I2(P[29]),
        .I3(npu_4n_araddr[0]),
        .I4(npu_4n_araddr[1]),
        .I5(P[31]),
        .O(acc0_29));
  LUT6 #(
    .INIT(64'h00220000002200F0)) 
    \axi_rdata[2]_i_5 
       (.I0(acc_reg[2]),
        .I1(acc_reg[31]),
        .I2(P[2]),
        .I3(npu_4n_araddr[0]),
        .I4(npu_4n_araddr[1]),
        .I5(P[31]),
        .O(acc0_2));
  LUT6 #(
    .INIT(64'h00220000002200F0)) 
    \axi_rdata[30]_i_5 
       (.I0(acc_reg[30]),
        .I1(acc_reg[31]),
        .I2(P[30]),
        .I3(npu_4n_araddr[0]),
        .I4(npu_4n_araddr[1]),
        .I5(P[31]),
        .O(acc0_30));
  LUT6 #(
    .INIT(64'h00220000002200F0)) 
    \axi_rdata[3]_i_5 
       (.I0(acc_reg[3]),
        .I1(acc_reg[31]),
        .I2(P[3]),
        .I3(npu_4n_araddr[0]),
        .I4(npu_4n_araddr[1]),
        .I5(P[31]),
        .O(acc0_3));
  LUT6 #(
    .INIT(64'h00220000002200F0)) 
    \axi_rdata[4]_i_5 
       (.I0(acc_reg[4]),
        .I1(acc_reg[31]),
        .I2(P[4]),
        .I3(npu_4n_araddr[0]),
        .I4(npu_4n_araddr[1]),
        .I5(P[31]),
        .O(acc0_4));
  LUT6 #(
    .INIT(64'h00220000002200F0)) 
    \axi_rdata[5]_i_5 
       (.I0(acc_reg[5]),
        .I1(acc_reg[31]),
        .I2(P[5]),
        .I3(npu_4n_araddr[0]),
        .I4(npu_4n_araddr[1]),
        .I5(P[31]),
        .O(acc0_5));
  LUT6 #(
    .INIT(64'h00220000002200F0)) 
    \axi_rdata[6]_i_5 
       (.I0(acc_reg[6]),
        .I1(acc_reg[31]),
        .I2(P[6]),
        .I3(npu_4n_araddr[0]),
        .I4(npu_4n_araddr[1]),
        .I5(P[31]),
        .O(acc0_6));
  LUT6 #(
    .INIT(64'h00220000002200F0)) 
    \axi_rdata[7]_i_5 
       (.I0(acc_reg[7]),
        .I1(acc_reg[31]),
        .I2(P[7]),
        .I3(npu_4n_araddr[0]),
        .I4(npu_4n_araddr[1]),
        .I5(P[31]),
        .O(acc0_7));
  LUT6 #(
    .INIT(64'h00220000002200F0)) 
    \axi_rdata[8]_i_5 
       (.I0(acc_reg[8]),
        .I1(acc_reg[31]),
        .I2(P[8]),
        .I3(npu_4n_araddr[0]),
        .I4(npu_4n_araddr[1]),
        .I5(P[31]),
        .O(acc0_8));
  LUT6 #(
    .INIT(64'h00220000002200F0)) 
    \axi_rdata[9]_i_5 
       (.I0(acc_reg[9]),
        .I1(acc_reg[31]),
        .I2(P[9]),
        .I3(npu_4n_araddr[0]),
        .I4(npu_4n_araddr[1]),
        .I5(P[31]),
        .O(acc0_9));
  (* SOFT_HLUTNM = "soft_lutpair8" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \slv_reg0[16]_i_1 
       (.I0(\slv_reg3_reg[23] [0]),
        .I1(acc0_31),
        .I2(npu_4n_wdata[0]),
        .O(D[0]));
  (* SOFT_HLUTNM = "soft_lutpair8" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \slv_reg0[17]_i_1 
       (.I0(\slv_reg3_reg[23] [1]),
        .I1(acc0_31),
        .I2(npu_4n_wdata[1]),
        .O(D[1]));
  (* SOFT_HLUTNM = "soft_lutpair7" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \slv_reg0[18]_i_1 
       (.I0(\slv_reg3_reg[23] [2]),
        .I1(acc0_31),
        .I2(npu_4n_wdata[2]),
        .O(D[2]));
  (* SOFT_HLUTNM = "soft_lutpair7" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \slv_reg0[19]_i_1 
       (.I0(\slv_reg3_reg[23] [3]),
        .I1(acc0_31),
        .I2(npu_4n_wdata[3]),
        .O(D[3]));
  (* SOFT_HLUTNM = "soft_lutpair6" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \slv_reg0[20]_i_1 
       (.I0(\slv_reg3_reg[23] [4]),
        .I1(acc0_31),
        .I2(npu_4n_wdata[4]),
        .O(D[4]));
  (* SOFT_HLUTNM = "soft_lutpair6" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \slv_reg0[21]_i_1 
       (.I0(\slv_reg3_reg[23] [5]),
        .I1(acc0_31),
        .I2(npu_4n_wdata[5]),
        .O(D[5]));
  (* SOFT_HLUTNM = "soft_lutpair5" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \slv_reg0[22]_i_1 
       (.I0(\slv_reg3_reg[23] [6]),
        .I1(acc0_31),
        .I2(npu_4n_wdata[6]),
        .O(D[6]));
  (* SOFT_HLUTNM = "soft_lutpair5" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \slv_reg0[23]_i_2 
       (.I0(\slv_reg3_reg[23] [7]),
        .I1(acc0_31),
        .I2(npu_4n_wdata[7]),
        .O(D[7]));
endmodule

(* ORIG_REF_NAME = "mac" *) 
module NPU_Block_Design_npu_4n_0_0_mac_4
   (D,
    P,
    Q,
    acc0_0,
    npu_4n_wstrb,
    acc0_1,
    npu_4n_aresetn,
    \slv_reg3_reg[15] ,
    npu_4n_wdata,
    E,
    npu_4n_aclk,
    p_0_in__0,
    RSTP,
    B,
    acc0_2,
    DUMMY_MUX_Z);
  output [7:0]D;
  output [31:0]P;
  input [0:0]Q;
  input acc0_0;
  input [0:0]npu_4n_wstrb;
  input acc0_1;
  input npu_4n_aresetn;
  input [7:0]\slv_reg3_reg[15] ;
  input [7:0]npu_4n_wdata;
  input [0:0]E;
  input npu_4n_aclk;
  input p_0_in__0;
  input RSTP;
  input [7:0]B;
  input [31:0]acc0_2;
  input DUMMY_MUX_Z;

  wire [7:0]B;
  wire [7:0]D;
  wire DUMMY_MUX_Z;
  wire [0:0]E;
  wire [31:0]P;
  wire [0:0]Q;
  wire RSTP;
  wire acc0_0;
  wire acc0_1;
  wire [31:0]acc0_2;
  wire acc0_i_1_n_0;
  wire acc0_i_2__0_n_0;
  wire acc0_i_3_n_0;
  wire acc0_i_4_n_0;
  wire acc0_i_5_n_0;
  wire acc0_i_6_n_0;
  wire acc0_i_7_n_0;
  wire acc0_i_8_n_0;
  wire acc0_i_9_n_0;
  wire npu_4n_aclk;
  wire npu_4n_aresetn;
  wire [7:0]npu_4n_wdata;
  wire [0:0]npu_4n_wstrb;
  wire p_0_in__0;
  wire [7:0]\slv_reg3_reg[15] ;
  wire NLW_acc0_CARRYCASCOUT_UNCONNECTED;
  wire NLW_acc0_MULTSIGNOUT_UNCONNECTED;
  wire NLW_acc0_OVERFLOW_UNCONNECTED;
  wire NLW_acc0_PATTERNBDETECT_UNCONNECTED;
  wire NLW_acc0_PATTERNDETECT_UNCONNECTED;
  wire NLW_acc0_UNDERFLOW_UNCONNECTED;
  wire [29:0]NLW_acc0_ACOUT_UNCONNECTED;
  wire [17:0]NLW_acc0_BCOUT_UNCONNECTED;
  wire [3:0]NLW_acc0_CARRYOUT_UNCONNECTED;
  wire [47:32]NLW_acc0_P_UNCONNECTED;
  wire [47:0]NLW_acc0_PCOUT_UNCONNECTED;

  DSP48E1 #(
    .ACASCREG(1),
    .ADREG(1),
    .ALUMODEREG(0),
    .AREG(1),
    .AUTORESET_PATDET("NO_RESET"),
    .A_INPUT("DIRECT"),
    .BCASCREG(1),
    .BREG(1),
    .B_INPUT("DIRECT"),
    .CARRYINREG(0),
    .CARRYINSELREG(0),
    .CREG(0),
    .DREG(1),
    .INMODEREG(0),
    .MASK(48'h3FFFFFFFFFFF),
    .MREG(1),
    .OPMODEREG(0),
    .PATTERN(48'h000000000000),
    .PREG(1),
    .SEL_MASK("MASK"),
    .SEL_PATTERN("PATTERN"),
    .USE_DPORT("FALSE"),
    .USE_MULT("MULTIPLY"),
    .USE_PATTERN_DETECT("NO_PATDET"),
    .USE_SIMD("ONE48")) 
    acc0
       (.A({acc0_i_1_n_0,acc0_i_1_n_0,acc0_i_1_n_0,acc0_i_1_n_0,acc0_i_1_n_0,acc0_i_1_n_0,acc0_i_1_n_0,acc0_i_1_n_0,acc0_i_1_n_0,acc0_i_1_n_0,acc0_i_1_n_0,acc0_i_1_n_0,acc0_i_1_n_0,acc0_i_1_n_0,acc0_i_1_n_0,acc0_i_1_n_0,acc0_i_1_n_0,acc0_i_1_n_0,acc0_i_1_n_0,acc0_i_1_n_0,acc0_i_1_n_0,acc0_i_1_n_0,acc0_i_1_n_0,acc0_i_2__0_n_0,acc0_i_3_n_0,acc0_i_4_n_0,acc0_i_5_n_0,acc0_i_6_n_0,acc0_i_7_n_0,acc0_i_8_n_0}),
        .ACIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ACOUT(NLW_acc0_ACOUT_UNCONNECTED[29:0]),
        .ALUMODE({1'b0,1'b0,1'b0,1'b0}),
        .B({B[7],B[7],B[7],B[7],B[7],B[7],B[7],B[7],B[7],B[7],B}),
        .BCIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .BCOUT(NLW_acc0_BCOUT_UNCONNECTED[17:0]),
        .C({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,acc0_2}),
        .CARRYCASCIN(1'b0),
        .CARRYCASCOUT(NLW_acc0_CARRYCASCOUT_UNCONNECTED),
        .CARRYIN(1'b0),
        .CARRYINSEL({1'b0,1'b0,1'b0}),
        .CARRYOUT(NLW_acc0_CARRYOUT_UNCONNECTED[3:0]),
        .CEA1(1'b0),
        .CEA2(1'b1),
        .CEAD(1'b0),
        .CEALUMODE(1'b0),
        .CEB1(1'b0),
        .CEB2(E),
        .CEC(1'b0),
        .CECARRYIN(1'b0),
        .CECTRL(1'b0),
        .CED(1'b0),
        .CEINMODE(1'b0),
        .CEM(1'b1),
        .CEP(1'b1),
        .CLK(npu_4n_aclk),
        .D({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .INMODE({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .MULTSIGNIN(1'b0),
        .MULTSIGNOUT(NLW_acc0_MULTSIGNOUT_UNCONNECTED),
        .OPMODE({1'b0,1'b1,DUMMY_MUX_Z,1'b0,acc0_i_9_n_0,1'b0,acc0_i_9_n_0}),
        .OVERFLOW(NLW_acc0_OVERFLOW_UNCONNECTED),
        .P({NLW_acc0_P_UNCONNECTED[47:32],P}),
        .PATTERNBDETECT(NLW_acc0_PATTERNBDETECT_UNCONNECTED),
        .PATTERNDETECT(NLW_acc0_PATTERNDETECT_UNCONNECTED),
        .PCIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .PCOUT(NLW_acc0_PCOUT_UNCONNECTED[47:0]),
        .RSTA(1'b0),
        .RSTALLCARRYIN(1'b0),
        .RSTALUMODE(1'b0),
        .RSTB(p_0_in__0),
        .RSTC(1'b0),
        .RSTCTRL(1'b0),
        .RSTD(1'b0),
        .RSTINMODE(1'b0),
        .RSTM(RSTP),
        .RSTP(RSTP),
        .UNDERFLOW(NLW_acc0_UNDERFLOW_UNCONNECTED));
  LUT6 #(
    .INIT(64'hB800000000000000)) 
    acc0_i_1
       (.I0(Q),
        .I1(acc0_0),
        .I2(npu_4n_wstrb),
        .I3(acc0_1),
        .I4(npu_4n_aresetn),
        .I5(D[7]),
        .O(acc0_i_1_n_0));
  LUT6 #(
    .INIT(64'hB800000000000000)) 
    acc0_i_2__0
       (.I0(Q),
        .I1(acc0_0),
        .I2(npu_4n_wstrb),
        .I3(acc0_1),
        .I4(npu_4n_aresetn),
        .I5(D[6]),
        .O(acc0_i_2__0_n_0));
  LUT6 #(
    .INIT(64'hB800000000000000)) 
    acc0_i_3
       (.I0(Q),
        .I1(acc0_0),
        .I2(npu_4n_wstrb),
        .I3(acc0_1),
        .I4(npu_4n_aresetn),
        .I5(D[5]),
        .O(acc0_i_3_n_0));
  LUT6 #(
    .INIT(64'hB800000000000000)) 
    acc0_i_4
       (.I0(Q),
        .I1(acc0_0),
        .I2(npu_4n_wstrb),
        .I3(acc0_1),
        .I4(npu_4n_aresetn),
        .I5(D[4]),
        .O(acc0_i_4_n_0));
  LUT6 #(
    .INIT(64'hB800000000000000)) 
    acc0_i_5
       (.I0(Q),
        .I1(acc0_0),
        .I2(npu_4n_wstrb),
        .I3(acc0_1),
        .I4(npu_4n_aresetn),
        .I5(D[3]),
        .O(acc0_i_5_n_0));
  LUT6 #(
    .INIT(64'hB800000000000000)) 
    acc0_i_6
       (.I0(Q),
        .I1(acc0_0),
        .I2(npu_4n_wstrb),
        .I3(acc0_1),
        .I4(npu_4n_aresetn),
        .I5(D[2]),
        .O(acc0_i_6_n_0));
  LUT6 #(
    .INIT(64'hB800000000000000)) 
    acc0_i_7
       (.I0(Q),
        .I1(acc0_0),
        .I2(npu_4n_wstrb),
        .I3(acc0_1),
        .I4(npu_4n_aresetn),
        .I5(D[1]),
        .O(acc0_i_7_n_0));
  LUT6 #(
    .INIT(64'hB800000000000000)) 
    acc0_i_8
       (.I0(Q),
        .I1(acc0_0),
        .I2(npu_4n_wstrb),
        .I3(acc0_1),
        .I4(npu_4n_aresetn),
        .I5(D[0]),
        .O(acc0_i_8_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    acc0_i_9
       (.I0(DUMMY_MUX_Z),
        .O(acc0_i_9_n_0));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \slv_reg0[10]_i_1 
       (.I0(\slv_reg3_reg[15] [2]),
        .I1(acc0_0),
        .I2(npu_4n_wdata[2]),
        .O(D[2]));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \slv_reg0[11]_i_1 
       (.I0(\slv_reg3_reg[15] [3]),
        .I1(acc0_0),
        .I2(npu_4n_wdata[3]),
        .O(D[3]));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \slv_reg0[12]_i_1 
       (.I0(\slv_reg3_reg[15] [4]),
        .I1(acc0_0),
        .I2(npu_4n_wdata[4]),
        .O(D[4]));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \slv_reg0[13]_i_1 
       (.I0(\slv_reg3_reg[15] [5]),
        .I1(acc0_0),
        .I2(npu_4n_wdata[5]),
        .O(D[5]));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \slv_reg0[14]_i_1 
       (.I0(\slv_reg3_reg[15] [6]),
        .I1(acc0_0),
        .I2(npu_4n_wdata[6]),
        .O(D[6]));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \slv_reg0[15]_i_2 
       (.I0(\slv_reg3_reg[15] [7]),
        .I1(acc0_0),
        .I2(npu_4n_wdata[7]),
        .O(D[7]));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \slv_reg0[8]_i_1 
       (.I0(\slv_reg3_reg[15] [0]),
        .I1(acc0_0),
        .I2(npu_4n_wdata[0]),
        .O(D[0]));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \slv_reg0[9]_i_1 
       (.I0(\slv_reg3_reg[15] [1]),
        .I1(acc0_0),
        .I2(npu_4n_wdata[1]),
        .O(D[1]));
endmodule

(* ORIG_REF_NAME = "mac" *) 
module NPU_Block_Design_npu_4n_0_0_mac_5
   (B,
    E,
    p_0_in,
    \npu_4n_awaddr[5] ,
    \wstrb_lat_reg[0] ,
    wr_in_prog_reg,
    loadb120_out,
    P,
    Q,
    acc0_0,
    npu_4n_wstrb,
    acc0_1,
    npu_4n_aresetn,
    npu_4n_awaddr,
    acc0_2,
    acc0_3,
    axi_bvalid_reg,
    npu_4n_wvalid,
    axi_awready_reg,
    axi_awready_reg_0,
    npu_4n_awvalid,
    acc0_4,
    npu_4n_wdata,
    npu_4n_aclk,
    p_0_in__0,
    RSTP,
    acc0_5,
    DUMMY_MUX_Z);
  output [7:0]B;
  output [0:0]E;
  output [2:0]p_0_in;
  output \npu_4n_awaddr[5] ;
  output \wstrb_lat_reg[0] ;
  output wr_in_prog_reg;
  output loadb120_out;
  output [31:0]P;
  input [0:0]Q;
  input acc0_0;
  input [0:0]npu_4n_wstrb;
  input acc0_1;
  input npu_4n_aresetn;
  input [3:0]npu_4n_awaddr;
  input acc0_2;
  input [3:0]acc0_3;
  input axi_bvalid_reg;
  input npu_4n_wvalid;
  input axi_awready_reg;
  input axi_awready_reg_0;
  input npu_4n_awvalid;
  input [7:0]acc0_4;
  input [7:0]npu_4n_wdata;
  input npu_4n_aclk;
  input p_0_in__0;
  input RSTP;
  input [31:0]acc0_5;
  input DUMMY_MUX_Z;

  wire [7:0]B;
  wire DUMMY_MUX_Z;
  wire [0:0]E;
  wire [31:0]P;
  wire [0:0]Q;
  wire RSTP;
  wire acc0_0;
  wire acc0_1;
  wire acc0_2;
  wire [3:0]acc0_3;
  wire [7:0]acc0_4;
  wire [31:0]acc0_5;
  wire acc0_i_11_n_0;
  wire acc0_i_12_n_0;
  wire acc0_i_13_n_0;
  wire acc0_i_14_n_0;
  wire acc0_i_15_n_0;
  wire acc0_i_16_n_0;
  wire acc0_i_17_n_0;
  wire acc0_i_18_n_0;
  wire acc0_i_19_n_0;
  wire axi_awready_reg;
  wire axi_awready_reg_0;
  wire axi_bvalid_reg;
  wire loadb120_out;
  wire npu_4n_aclk;
  wire npu_4n_aresetn;
  wire [3:0]npu_4n_awaddr;
  wire \npu_4n_awaddr[5] ;
  wire npu_4n_awvalid;
  wire [7:0]npu_4n_wdata;
  wire [0:0]npu_4n_wstrb;
  wire npu_4n_wvalid;
  wire [2:0]p_0_in;
  wire p_0_in__0;
  wire wr_in_prog_reg;
  wire \wstrb_lat_reg[0] ;
  wire NLW_acc0_CARRYCASCOUT_UNCONNECTED;
  wire NLW_acc0_MULTSIGNOUT_UNCONNECTED;
  wire NLW_acc0_OVERFLOW_UNCONNECTED;
  wire NLW_acc0_PATTERNBDETECT_UNCONNECTED;
  wire NLW_acc0_PATTERNDETECT_UNCONNECTED;
  wire NLW_acc0_UNDERFLOW_UNCONNECTED;
  wire [29:0]NLW_acc0_ACOUT_UNCONNECTED;
  wire [17:0]NLW_acc0_BCOUT_UNCONNECTED;
  wire [3:0]NLW_acc0_CARRYOUT_UNCONNECTED;
  wire [47:32]NLW_acc0_P_UNCONNECTED;
  wire [47:0]NLW_acc0_PCOUT_UNCONNECTED;

  DSP48E1 #(
    .ACASCREG(1),
    .ADREG(1),
    .ALUMODEREG(0),
    .AREG(1),
    .AUTORESET_PATDET("NO_RESET"),
    .A_INPUT("DIRECT"),
    .BCASCREG(1),
    .BREG(1),
    .B_INPUT("DIRECT"),
    .CARRYINREG(0),
    .CARRYINSELREG(0),
    .CREG(0),
    .DREG(1),
    .INMODEREG(0),
    .MASK(48'h3FFFFFFFFFFF),
    .MREG(1),
    .OPMODEREG(0),
    .PATTERN(48'h000000000000),
    .PREG(1),
    .SEL_MASK("MASK"),
    .SEL_PATTERN("PATTERN"),
    .USE_DPORT("FALSE"),
    .USE_MULT("MULTIPLY"),
    .USE_PATTERN_DETECT("NO_PATDET"),
    .USE_SIMD("ONE48")) 
    acc0
       (.A({acc0_i_11_n_0,acc0_i_11_n_0,acc0_i_11_n_0,acc0_i_11_n_0,acc0_i_11_n_0,acc0_i_11_n_0,acc0_i_11_n_0,acc0_i_11_n_0,acc0_i_11_n_0,acc0_i_11_n_0,acc0_i_11_n_0,acc0_i_11_n_0,acc0_i_11_n_0,acc0_i_11_n_0,acc0_i_11_n_0,acc0_i_11_n_0,acc0_i_11_n_0,acc0_i_11_n_0,acc0_i_11_n_0,acc0_i_11_n_0,acc0_i_11_n_0,acc0_i_11_n_0,acc0_i_11_n_0,acc0_i_12_n_0,acc0_i_13_n_0,acc0_i_14_n_0,acc0_i_15_n_0,acc0_i_16_n_0,acc0_i_17_n_0,acc0_i_18_n_0}),
        .ACIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ACOUT(NLW_acc0_ACOUT_UNCONNECTED[29:0]),
        .ALUMODE({1'b0,1'b0,1'b0,1'b0}),
        .B({B[7],B[7],B[7],B[7],B[7],B[7],B[7],B[7],B[7],B[7],B}),
        .BCIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .BCOUT(NLW_acc0_BCOUT_UNCONNECTED[17:0]),
        .C({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,acc0_5}),
        .CARRYCASCIN(1'b0),
        .CARRYCASCOUT(NLW_acc0_CARRYCASCOUT_UNCONNECTED),
        .CARRYIN(1'b0),
        .CARRYINSEL({1'b0,1'b0,1'b0}),
        .CARRYOUT(NLW_acc0_CARRYOUT_UNCONNECTED[3:0]),
        .CEA1(1'b0),
        .CEA2(1'b1),
        .CEAD(1'b0),
        .CEALUMODE(1'b0),
        .CEB1(1'b0),
        .CEB2(E),
        .CEC(1'b0),
        .CECARRYIN(1'b0),
        .CECTRL(1'b0),
        .CED(1'b0),
        .CEINMODE(1'b0),
        .CEM(1'b1),
        .CEP(1'b1),
        .CLK(npu_4n_aclk),
        .D({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .INMODE({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .MULTSIGNIN(1'b0),
        .MULTSIGNOUT(NLW_acc0_MULTSIGNOUT_UNCONNECTED),
        .OPMODE({1'b0,1'b1,DUMMY_MUX_Z,1'b0,acc0_i_19_n_0,1'b0,acc0_i_19_n_0}),
        .OVERFLOW(NLW_acc0_OVERFLOW_UNCONNECTED),
        .P({NLW_acc0_P_UNCONNECTED[47:32],P}),
        .PATTERNBDETECT(NLW_acc0_PATTERNBDETECT_UNCONNECTED),
        .PATTERNDETECT(NLW_acc0_PATTERNDETECT_UNCONNECTED),
        .PCIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .PCOUT(NLW_acc0_PCOUT_UNCONNECTED[47:0]),
        .RSTA(1'b0),
        .RSTALLCARRYIN(1'b0),
        .RSTALUMODE(1'b0),
        .RSTB(p_0_in__0),
        .RSTC(1'b0),
        .RSTCTRL(1'b0),
        .RSTD(1'b0),
        .RSTINMODE(1'b0),
        .RSTM(RSTP),
        .RSTP(RSTP),
        .UNDERFLOW(NLW_acc0_UNDERFLOW_UNCONNECTED));
  LUT3 #(
    .INIT(8'hB8)) 
    acc0_i_10
       (.I0(acc0_4[0]),
        .I1(acc0_0),
        .I2(npu_4n_wdata[0]),
        .O(B[0]));
  LUT6 #(
    .INIT(64'hB800000000000000)) 
    acc0_i_11
       (.I0(Q),
        .I1(acc0_0),
        .I2(npu_4n_wstrb),
        .I3(acc0_1),
        .I4(npu_4n_aresetn),
        .I5(B[7]),
        .O(acc0_i_11_n_0));
  LUT6 #(
    .INIT(64'hB800000000000000)) 
    acc0_i_12
       (.I0(Q),
        .I1(acc0_0),
        .I2(npu_4n_wstrb),
        .I3(acc0_1),
        .I4(npu_4n_aresetn),
        .I5(B[6]),
        .O(acc0_i_12_n_0));
  LUT6 #(
    .INIT(64'hB800000000000000)) 
    acc0_i_13
       (.I0(Q),
        .I1(acc0_0),
        .I2(npu_4n_wstrb),
        .I3(acc0_1),
        .I4(npu_4n_aresetn),
        .I5(B[5]),
        .O(acc0_i_13_n_0));
  LUT6 #(
    .INIT(64'hB800000000000000)) 
    acc0_i_14
       (.I0(Q),
        .I1(acc0_0),
        .I2(npu_4n_wstrb),
        .I3(acc0_1),
        .I4(npu_4n_aresetn),
        .I5(B[4]),
        .O(acc0_i_14_n_0));
  LUT6 #(
    .INIT(64'hB800000000000000)) 
    acc0_i_15
       (.I0(Q),
        .I1(acc0_0),
        .I2(npu_4n_wstrb),
        .I3(acc0_1),
        .I4(npu_4n_aresetn),
        .I5(B[3]),
        .O(acc0_i_15_n_0));
  LUT6 #(
    .INIT(64'hB800000000000000)) 
    acc0_i_16
       (.I0(Q),
        .I1(acc0_0),
        .I2(npu_4n_wstrb),
        .I3(acc0_1),
        .I4(npu_4n_aresetn),
        .I5(B[2]),
        .O(acc0_i_16_n_0));
  LUT6 #(
    .INIT(64'hB800000000000000)) 
    acc0_i_17
       (.I0(Q),
        .I1(acc0_0),
        .I2(npu_4n_wstrb),
        .I3(acc0_1),
        .I4(npu_4n_aresetn),
        .I5(B[1]),
        .O(acc0_i_17_n_0));
  LUT6 #(
    .INIT(64'hB800000000000000)) 
    acc0_i_18
       (.I0(Q),
        .I1(acc0_0),
        .I2(npu_4n_wstrb),
        .I3(acc0_1),
        .I4(npu_4n_aresetn),
        .I5(B[0]),
        .O(acc0_i_18_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    acc0_i_19
       (.I0(DUMMY_MUX_Z),
        .O(acc0_i_19_n_0));
  LUT5 #(
    .INIT(32'h10000000)) 
    acc0_i_1__2
       (.I0(p_0_in[2]),
        .I1(p_0_in[1]),
        .I2(\npu_4n_awaddr[5] ),
        .I3(p_0_in[0]),
        .I4(\wstrb_lat_reg[0] ),
        .O(E));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    acc0_i_20
       (.I0(acc0_3[2]),
        .I1(acc0_2),
        .I2(npu_4n_awaddr[2]),
        .O(p_0_in[2]));
  LUT3 #(
    .INIT(8'hB8)) 
    acc0_i_21
       (.I0(acc0_3[1]),
        .I1(acc0_2),
        .I2(npu_4n_awaddr[1]),
        .O(p_0_in[1]));
  LUT4 #(
    .INIT(16'h02A2)) 
    acc0_i_22
       (.I0(wr_in_prog_reg),
        .I1(npu_4n_awaddr[3]),
        .I2(acc0_2),
        .I3(acc0_3[3]),
        .O(\npu_4n_awaddr[5] ));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    acc0_i_23
       (.I0(acc0_3[0]),
        .I1(acc0_2),
        .I2(npu_4n_awaddr[0]),
        .O(p_0_in[0]));
  LUT3 #(
    .INIT(8'hB8)) 
    acc0_i_24
       (.I0(Q),
        .I1(acc0_0),
        .I2(npu_4n_wstrb),
        .O(\wstrb_lat_reg[0] ));
  LUT3 #(
    .INIT(8'hB8)) 
    acc0_i_3__2
       (.I0(acc0_4[7]),
        .I1(acc0_0),
        .I2(npu_4n_wdata[7]),
        .O(B[7]));
  LUT3 #(
    .INIT(8'hB8)) 
    acc0_i_4__2
       (.I0(acc0_4[6]),
        .I1(acc0_0),
        .I2(npu_4n_wdata[6]),
        .O(B[6]));
  LUT3 #(
    .INIT(8'hB8)) 
    acc0_i_5__2
       (.I0(acc0_4[5]),
        .I1(acc0_0),
        .I2(npu_4n_wdata[5]),
        .O(B[5]));
  LUT3 #(
    .INIT(8'hB8)) 
    acc0_i_6__2
       (.I0(acc0_4[4]),
        .I1(acc0_0),
        .I2(npu_4n_wdata[4]),
        .O(B[4]));
  LUT3 #(
    .INIT(8'hB8)) 
    acc0_i_7__2
       (.I0(acc0_4[3]),
        .I1(acc0_0),
        .I2(npu_4n_wdata[3]),
        .O(B[3]));
  LUT3 #(
    .INIT(8'hB8)) 
    acc0_i_8__2
       (.I0(acc0_4[2]),
        .I1(acc0_0),
        .I2(npu_4n_wdata[2]),
        .O(B[2]));
  LUT3 #(
    .INIT(8'hB8)) 
    acc0_i_9
       (.I0(acc0_4[1]),
        .I1(acc0_0),
        .I2(npu_4n_wdata[1]),
        .O(B[1]));
  LUT6 #(
    .INIT(64'hEAEAEA00EA00EA00)) 
    axi_awready_i_3
       (.I0(acc0_0),
        .I1(npu_4n_wvalid),
        .I2(axi_awready_reg),
        .I3(acc0_2),
        .I4(axi_awready_reg_0),
        .I5(npu_4n_awvalid),
        .O(loadb120_out));
  LUT2 #(
    .INIT(4'h2)) 
    axi_bvalid_i_2
       (.I0(loadb120_out),
        .I1(axi_bvalid_reg),
        .O(wr_in_prog_reg));
endmodule

(* ORIG_REF_NAME = "neuron" *) 
module NPU_Block_Design_npu_4n_0_0_neuron
   (B,
    E,
    p_0_in,
    \npu_4n_awaddr[5] ,
    \wstrb_lat_reg[0] ,
    wr_in_prog_reg,
    loadb120_out,
    P,
    Q,
    acc0,
    npu_4n_wstrb,
    acc0_0,
    npu_4n_aresetn,
    npu_4n_awaddr,
    acc0_1,
    acc0_2,
    axi_bvalid_reg,
    npu_4n_wvalid,
    axi_awready_reg,
    axi_awready_reg_0,
    npu_4n_awvalid,
    acc0_3,
    npu_4n_wdata,
    npu_4n_aclk,
    p_0_in__0,
    RSTP,
    acc0_4,
    DUMMY_MUX_Z);
  output [7:0]B;
  output [0:0]E;
  output [2:0]p_0_in;
  output \npu_4n_awaddr[5] ;
  output \wstrb_lat_reg[0] ;
  output wr_in_prog_reg;
  output loadb120_out;
  output [31:0]P;
  input [0:0]Q;
  input acc0;
  input [0:0]npu_4n_wstrb;
  input acc0_0;
  input npu_4n_aresetn;
  input [3:0]npu_4n_awaddr;
  input acc0_1;
  input [3:0]acc0_2;
  input axi_bvalid_reg;
  input npu_4n_wvalid;
  input axi_awready_reg;
  input axi_awready_reg_0;
  input npu_4n_awvalid;
  input [7:0]acc0_3;
  input [7:0]npu_4n_wdata;
  input npu_4n_aclk;
  input p_0_in__0;
  input RSTP;
  input [31:0]acc0_4;
  input DUMMY_MUX_Z;

  wire [7:0]B;
  wire DUMMY_MUX_Z;
  wire [0:0]E;
  wire [31:0]P;
  wire [0:0]Q;
  wire RSTP;
  wire acc0;
  wire acc0_0;
  wire acc0_1;
  wire [3:0]acc0_2;
  wire [7:0]acc0_3;
  wire [31:0]acc0_4;
  wire axi_awready_reg;
  wire axi_awready_reg_0;
  wire axi_bvalid_reg;
  wire loadb120_out;
  wire npu_4n_aclk;
  wire npu_4n_aresetn;
  wire [3:0]npu_4n_awaddr;
  wire \npu_4n_awaddr[5] ;
  wire npu_4n_awvalid;
  wire [7:0]npu_4n_wdata;
  wire [0:0]npu_4n_wstrb;
  wire npu_4n_wvalid;
  wire [2:0]p_0_in;
  wire p_0_in__0;
  wire wr_in_prog_reg;
  wire \wstrb_lat_reg[0] ;

  NPU_Block_Design_npu_4n_0_0_mac_5 mac0
       (.B(B),
        .DUMMY_MUX_Z(DUMMY_MUX_Z),
        .E(E),
        .P(P),
        .Q(Q),
        .RSTP(RSTP),
        .acc0_0(acc0),
        .acc0_1(acc0_0),
        .acc0_2(acc0_1),
        .acc0_3(acc0_2),
        .acc0_4(acc0_3),
        .acc0_5(acc0_4),
        .axi_awready_reg(axi_awready_reg),
        .axi_awready_reg_0(axi_awready_reg_0),
        .axi_bvalid_reg(axi_bvalid_reg),
        .loadb120_out(loadb120_out),
        .npu_4n_aclk(npu_4n_aclk),
        .npu_4n_aresetn(npu_4n_aresetn),
        .npu_4n_awaddr(npu_4n_awaddr),
        .\npu_4n_awaddr[5] (\npu_4n_awaddr[5] ),
        .npu_4n_awvalid(npu_4n_awvalid),
        .npu_4n_wdata(npu_4n_wdata),
        .npu_4n_wstrb(npu_4n_wstrb),
        .npu_4n_wvalid(npu_4n_wvalid),
        .p_0_in(p_0_in),
        .p_0_in__0(p_0_in__0),
        .wr_in_prog_reg(wr_in_prog_reg),
        .\wstrb_lat_reg[0] (\wstrb_lat_reg[0] ));
endmodule

(* ORIG_REF_NAME = "neuron" *) 
module NPU_Block_Design_npu_4n_0_0_neuron_0
   (D,
    P,
    Q,
    acc0,
    npu_4n_wstrb,
    acc0_0,
    npu_4n_aresetn,
    \slv_reg3_reg[15] ,
    npu_4n_wdata,
    E,
    npu_4n_aclk,
    p_0_in__0,
    RSTP,
    B,
    acc0_1,
    DUMMY_MUX_Z);
  output [7:0]D;
  output [31:0]P;
  input [0:0]Q;
  input acc0;
  input [0:0]npu_4n_wstrb;
  input acc0_0;
  input npu_4n_aresetn;
  input [7:0]\slv_reg3_reg[15] ;
  input [7:0]npu_4n_wdata;
  input [0:0]E;
  input npu_4n_aclk;
  input p_0_in__0;
  input RSTP;
  input [7:0]B;
  input [31:0]acc0_1;
  input DUMMY_MUX_Z;

  wire [7:0]B;
  wire [7:0]D;
  wire DUMMY_MUX_Z;
  wire [0:0]E;
  wire [31:0]P;
  wire [0:0]Q;
  wire RSTP;
  wire acc0;
  wire acc0_0;
  wire [31:0]acc0_1;
  wire npu_4n_aclk;
  wire npu_4n_aresetn;
  wire [7:0]npu_4n_wdata;
  wire [0:0]npu_4n_wstrb;
  wire p_0_in__0;
  wire [7:0]\slv_reg3_reg[15] ;

  NPU_Block_Design_npu_4n_0_0_mac_4 mac0
       (.B(B),
        .D(D),
        .DUMMY_MUX_Z(DUMMY_MUX_Z),
        .E(E),
        .P(P),
        .Q(Q),
        .RSTP(RSTP),
        .acc0_0(acc0),
        .acc0_1(acc0_0),
        .acc0_2(acc0_1),
        .npu_4n_aclk(npu_4n_aclk),
        .npu_4n_aresetn(npu_4n_aresetn),
        .npu_4n_wdata(npu_4n_wdata),
        .npu_4n_wstrb(npu_4n_wstrb),
        .p_0_in__0(p_0_in__0),
        .\slv_reg3_reg[15] (\slv_reg3_reg[15] ));
endmodule

(* ORIG_REF_NAME = "neuron" *) 
module NPU_Block_Design_npu_4n_0_0_neuron_1
   (acc0,
    acc0_0,
    acc0_1,
    acc0_2,
    acc0_3,
    acc0_4,
    acc0_5,
    acc0_6,
    acc0_7,
    acc0_8,
    acc0_9,
    acc0_10,
    acc0_11,
    acc0_12,
    acc0_13,
    acc0_14,
    acc0_15,
    acc0_16,
    acc0_17,
    acc0_18,
    acc0_19,
    acc0_20,
    acc0_21,
    acc0_22,
    acc0_23,
    acc0_24,
    acc0_25,
    acc0_26,
    acc0_27,
    acc0_28,
    acc0_29,
    D,
    P,
    npu_4n_araddr,
    Q,
    acc0_30,
    npu_4n_wstrb,
    acc0_31,
    npu_4n_aresetn,
    \slv_reg3_reg[23] ,
    npu_4n_wdata,
    E,
    npu_4n_aclk,
    p_0_in__0,
    RSTP,
    B,
    acc0_32,
    DUMMY_MUX_Z);
  output acc0;
  output acc0_0;
  output acc0_1;
  output acc0_2;
  output acc0_3;
  output acc0_4;
  output acc0_5;
  output acc0_6;
  output acc0_7;
  output acc0_8;
  output acc0_9;
  output acc0_10;
  output acc0_11;
  output acc0_12;
  output acc0_13;
  output acc0_14;
  output acc0_15;
  output acc0_16;
  output acc0_17;
  output acc0_18;
  output acc0_19;
  output acc0_20;
  output acc0_21;
  output acc0_22;
  output acc0_23;
  output acc0_24;
  output acc0_25;
  output acc0_26;
  output acc0_27;
  output acc0_28;
  output acc0_29;
  output [7:0]D;
  input [31:0]P;
  input [1:0]npu_4n_araddr;
  input [0:0]Q;
  input acc0_30;
  input [0:0]npu_4n_wstrb;
  input acc0_31;
  input npu_4n_aresetn;
  input [7:0]\slv_reg3_reg[23] ;
  input [7:0]npu_4n_wdata;
  input [0:0]E;
  input npu_4n_aclk;
  input p_0_in__0;
  input RSTP;
  input [7:0]B;
  input [31:0]acc0_32;
  input DUMMY_MUX_Z;

  wire [7:0]B;
  wire [7:0]D;
  wire DUMMY_MUX_Z;
  wire [0:0]E;
  wire [31:0]P;
  wire [0:0]Q;
  wire RSTP;
  wire acc0;
  wire acc0_0;
  wire acc0_1;
  wire acc0_10;
  wire acc0_11;
  wire acc0_12;
  wire acc0_13;
  wire acc0_14;
  wire acc0_15;
  wire acc0_16;
  wire acc0_17;
  wire acc0_18;
  wire acc0_19;
  wire acc0_2;
  wire acc0_20;
  wire acc0_21;
  wire acc0_22;
  wire acc0_23;
  wire acc0_24;
  wire acc0_25;
  wire acc0_26;
  wire acc0_27;
  wire acc0_28;
  wire acc0_29;
  wire acc0_3;
  wire acc0_30;
  wire acc0_31;
  wire [31:0]acc0_32;
  wire acc0_4;
  wire acc0_5;
  wire acc0_6;
  wire acc0_7;
  wire acc0_8;
  wire acc0_9;
  wire npu_4n_aclk;
  wire [1:0]npu_4n_araddr;
  wire npu_4n_aresetn;
  wire [7:0]npu_4n_wdata;
  wire [0:0]npu_4n_wstrb;
  wire p_0_in__0;
  wire [7:0]\slv_reg3_reg[23] ;

  NPU_Block_Design_npu_4n_0_0_mac_3 mac0
       (.B(B),
        .D(D),
        .DUMMY_MUX_Z(DUMMY_MUX_Z),
        .E(E),
        .P(P),
        .Q(Q),
        .RSTP(RSTP),
        .acc0_0(acc0),
        .acc0_1(acc0_0),
        .acc0_10(acc0_9),
        .acc0_11(acc0_10),
        .acc0_12(acc0_11),
        .acc0_13(acc0_12),
        .acc0_14(acc0_13),
        .acc0_15(acc0_14),
        .acc0_16(acc0_15),
        .acc0_17(acc0_16),
        .acc0_18(acc0_17),
        .acc0_19(acc0_18),
        .acc0_2(acc0_1),
        .acc0_20(acc0_19),
        .acc0_21(acc0_20),
        .acc0_22(acc0_21),
        .acc0_23(acc0_22),
        .acc0_24(acc0_23),
        .acc0_25(acc0_24),
        .acc0_26(acc0_25),
        .acc0_27(acc0_26),
        .acc0_28(acc0_27),
        .acc0_29(acc0_28),
        .acc0_3(acc0_2),
        .acc0_30(acc0_29),
        .acc0_31(acc0_30),
        .acc0_32(acc0_31),
        .acc0_33(acc0_32),
        .acc0_4(acc0_3),
        .acc0_5(acc0_4),
        .acc0_6(acc0_5),
        .acc0_7(acc0_6),
        .acc0_8(acc0_7),
        .acc0_9(acc0_8),
        .npu_4n_aclk(npu_4n_aclk),
        .npu_4n_araddr(npu_4n_araddr),
        .npu_4n_aresetn(npu_4n_aresetn),
        .npu_4n_wdata(npu_4n_wdata),
        .npu_4n_wstrb(npu_4n_wstrb),
        .p_0_in__0(p_0_in__0),
        .\slv_reg3_reg[23] (\slv_reg3_reg[23] ));
endmodule

(* ORIG_REF_NAME = "neuron" *) 
module NPU_Block_Design_npu_4n_0_0_neuron_2
   (RSTP,
    D,
    \awaddr_lat_reg[4] ,
    \wdata_lat_reg[31] ,
    \awaddr_lat_reg[5] ,
    p_0_in__0,
    Q,
    \axi_rdata_reg[0] ,
    \axi_rdata_reg[0]_0 ,
    \axi_rdata_reg[0]_1 ,
    npu_4n_araddr,
    \axi_rdata_reg[1] ,
    \axi_rdata_reg[1]_0 ,
    \axi_rdata_reg[1]_1 ,
    \axi_rdata_reg[2] ,
    \axi_rdata_reg[2]_0 ,
    \axi_rdata_reg[2]_1 ,
    \axi_rdata_reg[3] ,
    \axi_rdata_reg[3]_0 ,
    \axi_rdata_reg[3]_1 ,
    \axi_rdata_reg[4] ,
    \axi_rdata_reg[4]_0 ,
    \axi_rdata_reg[4]_1 ,
    \axi_rdata_reg[5] ,
    \axi_rdata_reg[5]_0 ,
    \axi_rdata_reg[5]_1 ,
    \axi_rdata_reg[6] ,
    \axi_rdata_reg[6]_0 ,
    \axi_rdata_reg[6]_1 ,
    \axi_rdata_reg[7] ,
    \axi_rdata_reg[7]_0 ,
    \axi_rdata_reg[7]_1 ,
    \axi_rdata_reg[8] ,
    \axi_rdata_reg[8]_0 ,
    \axi_rdata_reg[8]_1 ,
    \axi_rdata_reg[9] ,
    \axi_rdata_reg[9]_0 ,
    \axi_rdata_reg[9]_1 ,
    \axi_rdata_reg[10] ,
    \axi_rdata_reg[10]_0 ,
    \axi_rdata_reg[10]_1 ,
    \axi_rdata_reg[11] ,
    \axi_rdata_reg[11]_0 ,
    \axi_rdata_reg[11]_1 ,
    \axi_rdata_reg[12] ,
    \axi_rdata_reg[12]_0 ,
    \axi_rdata_reg[12]_1 ,
    \axi_rdata_reg[13] ,
    \axi_rdata_reg[13]_0 ,
    \axi_rdata_reg[13]_1 ,
    \axi_rdata_reg[14] ,
    \axi_rdata_reg[14]_0 ,
    \axi_rdata_reg[14]_1 ,
    \axi_rdata_reg[15] ,
    \axi_rdata_reg[15]_0 ,
    \axi_rdata_reg[15]_1 ,
    \axi_rdata_reg[16] ,
    \axi_rdata_reg[16]_0 ,
    \axi_rdata_reg[16]_1 ,
    \axi_rdata_reg[17] ,
    \axi_rdata_reg[17]_0 ,
    \axi_rdata_reg[17]_1 ,
    \axi_rdata_reg[18] ,
    \axi_rdata_reg[18]_0 ,
    \axi_rdata_reg[18]_1 ,
    \axi_rdata_reg[19] ,
    \axi_rdata_reg[19]_0 ,
    \axi_rdata_reg[19]_1 ,
    \axi_rdata_reg[20] ,
    \axi_rdata_reg[20]_0 ,
    \axi_rdata_reg[20]_1 ,
    \axi_rdata_reg[21] ,
    \axi_rdata_reg[21]_0 ,
    \axi_rdata_reg[21]_1 ,
    \axi_rdata_reg[22] ,
    \axi_rdata_reg[22]_0 ,
    \axi_rdata_reg[22]_1 ,
    \axi_rdata_reg[23] ,
    \axi_rdata_reg[23]_0 ,
    \axi_rdata_reg[23]_1 ,
    \axi_rdata_reg[24] ,
    \axi_rdata_reg[24]_0 ,
    \axi_rdata_reg[24]_1 ,
    \axi_rdata_reg[25] ,
    \axi_rdata_reg[25]_0 ,
    \axi_rdata_reg[25]_1 ,
    \axi_rdata_reg[26] ,
    \axi_rdata_reg[26]_0 ,
    \axi_rdata_reg[26]_1 ,
    \axi_rdata_reg[27] ,
    \axi_rdata_reg[27]_0 ,
    \axi_rdata_reg[27]_1 ,
    \axi_rdata_reg[28] ,
    \axi_rdata_reg[28]_0 ,
    \axi_rdata_reg[28]_1 ,
    \axi_rdata_reg[29] ,
    \axi_rdata_reg[29]_0 ,
    \axi_rdata_reg[29]_1 ,
    \axi_rdata_reg[30] ,
    \axi_rdata_reg[30]_0 ,
    \axi_rdata_reg[30]_1 ,
    P,
    acc0,
    acc0_0,
    npu_4n_wstrb,
    npu_4n_aresetn,
    p_0_in,
    acc0_1,
    \loadb_reg[3] ,
    \loadb_reg[3]_0 ,
    npu_4n_awaddr,
    \slv_reg3_reg[31] ,
    npu_4n_wdata,
    E,
    npu_4n_aclk,
    B,
    acc0_2,
    DUMMY_MUX_Z);
  output RSTP;
  output [30:0]D;
  output \awaddr_lat_reg[4] ;
  output [7:0]\wdata_lat_reg[31] ;
  output [0:0]\awaddr_lat_reg[5] ;
  output p_0_in__0;
  input [0:0]Q;
  input \axi_rdata_reg[0] ;
  input \axi_rdata_reg[0]_0 ;
  input \axi_rdata_reg[0]_1 ;
  input [3:0]npu_4n_araddr;
  input \axi_rdata_reg[1] ;
  input \axi_rdata_reg[1]_0 ;
  input \axi_rdata_reg[1]_1 ;
  input \axi_rdata_reg[2] ;
  input \axi_rdata_reg[2]_0 ;
  input \axi_rdata_reg[2]_1 ;
  input \axi_rdata_reg[3] ;
  input \axi_rdata_reg[3]_0 ;
  input \axi_rdata_reg[3]_1 ;
  input \axi_rdata_reg[4] ;
  input \axi_rdata_reg[4]_0 ;
  input \axi_rdata_reg[4]_1 ;
  input \axi_rdata_reg[5] ;
  input \axi_rdata_reg[5]_0 ;
  input \axi_rdata_reg[5]_1 ;
  input \axi_rdata_reg[6] ;
  input \axi_rdata_reg[6]_0 ;
  input \axi_rdata_reg[6]_1 ;
  input \axi_rdata_reg[7] ;
  input \axi_rdata_reg[7]_0 ;
  input \axi_rdata_reg[7]_1 ;
  input \axi_rdata_reg[8] ;
  input \axi_rdata_reg[8]_0 ;
  input \axi_rdata_reg[8]_1 ;
  input \axi_rdata_reg[9] ;
  input \axi_rdata_reg[9]_0 ;
  input \axi_rdata_reg[9]_1 ;
  input \axi_rdata_reg[10] ;
  input \axi_rdata_reg[10]_0 ;
  input \axi_rdata_reg[10]_1 ;
  input \axi_rdata_reg[11] ;
  input \axi_rdata_reg[11]_0 ;
  input \axi_rdata_reg[11]_1 ;
  input \axi_rdata_reg[12] ;
  input \axi_rdata_reg[12]_0 ;
  input \axi_rdata_reg[12]_1 ;
  input \axi_rdata_reg[13] ;
  input \axi_rdata_reg[13]_0 ;
  input \axi_rdata_reg[13]_1 ;
  input \axi_rdata_reg[14] ;
  input \axi_rdata_reg[14]_0 ;
  input \axi_rdata_reg[14]_1 ;
  input \axi_rdata_reg[15] ;
  input \axi_rdata_reg[15]_0 ;
  input \axi_rdata_reg[15]_1 ;
  input \axi_rdata_reg[16] ;
  input \axi_rdata_reg[16]_0 ;
  input \axi_rdata_reg[16]_1 ;
  input \axi_rdata_reg[17] ;
  input \axi_rdata_reg[17]_0 ;
  input \axi_rdata_reg[17]_1 ;
  input \axi_rdata_reg[18] ;
  input \axi_rdata_reg[18]_0 ;
  input \axi_rdata_reg[18]_1 ;
  input \axi_rdata_reg[19] ;
  input \axi_rdata_reg[19]_0 ;
  input \axi_rdata_reg[19]_1 ;
  input \axi_rdata_reg[20] ;
  input \axi_rdata_reg[20]_0 ;
  input \axi_rdata_reg[20]_1 ;
  input \axi_rdata_reg[21] ;
  input \axi_rdata_reg[21]_0 ;
  input \axi_rdata_reg[21]_1 ;
  input \axi_rdata_reg[22] ;
  input \axi_rdata_reg[22]_0 ;
  input \axi_rdata_reg[22]_1 ;
  input \axi_rdata_reg[23] ;
  input \axi_rdata_reg[23]_0 ;
  input \axi_rdata_reg[23]_1 ;
  input \axi_rdata_reg[24] ;
  input \axi_rdata_reg[24]_0 ;
  input \axi_rdata_reg[24]_1 ;
  input \axi_rdata_reg[25] ;
  input \axi_rdata_reg[25]_0 ;
  input \axi_rdata_reg[25]_1 ;
  input \axi_rdata_reg[26] ;
  input \axi_rdata_reg[26]_0 ;
  input \axi_rdata_reg[26]_1 ;
  input \axi_rdata_reg[27] ;
  input \axi_rdata_reg[27]_0 ;
  input \axi_rdata_reg[27]_1 ;
  input \axi_rdata_reg[28] ;
  input \axi_rdata_reg[28]_0 ;
  input \axi_rdata_reg[28]_1 ;
  input \axi_rdata_reg[29] ;
  input \axi_rdata_reg[29]_0 ;
  input \axi_rdata_reg[29]_1 ;
  input \axi_rdata_reg[30] ;
  input \axi_rdata_reg[30]_0 ;
  input \axi_rdata_reg[30]_1 ;
  input [31:0]P;
  input [0:0]acc0;
  input acc0_0;
  input [0:0]npu_4n_wstrb;
  input npu_4n_aresetn;
  input [2:0]p_0_in;
  input acc0_1;
  input [0:0]\loadb_reg[3] ;
  input \loadb_reg[3]_0 ;
  input [0:0]npu_4n_awaddr;
  input [7:0]\slv_reg3_reg[31] ;
  input [7:0]npu_4n_wdata;
  input [0:0]E;
  input npu_4n_aclk;
  input [7:0]B;
  input [31:0]acc0_2;
  input DUMMY_MUX_Z;

  wire [7:0]B;
  wire [30:0]D;
  wire DUMMY_MUX_Z;
  wire [0:0]E;
  wire [31:0]P;
  wire [0:0]Q;
  wire RSTP;
  wire [0:0]acc0;
  wire acc0_0;
  wire acc0_1;
  wire [31:0]acc0_2;
  wire \awaddr_lat_reg[4] ;
  wire [0:0]\awaddr_lat_reg[5] ;
  wire \axi_rdata_reg[0] ;
  wire \axi_rdata_reg[0]_0 ;
  wire \axi_rdata_reg[0]_1 ;
  wire \axi_rdata_reg[10] ;
  wire \axi_rdata_reg[10]_0 ;
  wire \axi_rdata_reg[10]_1 ;
  wire \axi_rdata_reg[11] ;
  wire \axi_rdata_reg[11]_0 ;
  wire \axi_rdata_reg[11]_1 ;
  wire \axi_rdata_reg[12] ;
  wire \axi_rdata_reg[12]_0 ;
  wire \axi_rdata_reg[12]_1 ;
  wire \axi_rdata_reg[13] ;
  wire \axi_rdata_reg[13]_0 ;
  wire \axi_rdata_reg[13]_1 ;
  wire \axi_rdata_reg[14] ;
  wire \axi_rdata_reg[14]_0 ;
  wire \axi_rdata_reg[14]_1 ;
  wire \axi_rdata_reg[15] ;
  wire \axi_rdata_reg[15]_0 ;
  wire \axi_rdata_reg[15]_1 ;
  wire \axi_rdata_reg[16] ;
  wire \axi_rdata_reg[16]_0 ;
  wire \axi_rdata_reg[16]_1 ;
  wire \axi_rdata_reg[17] ;
  wire \axi_rdata_reg[17]_0 ;
  wire \axi_rdata_reg[17]_1 ;
  wire \axi_rdata_reg[18] ;
  wire \axi_rdata_reg[18]_0 ;
  wire \axi_rdata_reg[18]_1 ;
  wire \axi_rdata_reg[19] ;
  wire \axi_rdata_reg[19]_0 ;
  wire \axi_rdata_reg[19]_1 ;
  wire \axi_rdata_reg[1] ;
  wire \axi_rdata_reg[1]_0 ;
  wire \axi_rdata_reg[1]_1 ;
  wire \axi_rdata_reg[20] ;
  wire \axi_rdata_reg[20]_0 ;
  wire \axi_rdata_reg[20]_1 ;
  wire \axi_rdata_reg[21] ;
  wire \axi_rdata_reg[21]_0 ;
  wire \axi_rdata_reg[21]_1 ;
  wire \axi_rdata_reg[22] ;
  wire \axi_rdata_reg[22]_0 ;
  wire \axi_rdata_reg[22]_1 ;
  wire \axi_rdata_reg[23] ;
  wire \axi_rdata_reg[23]_0 ;
  wire \axi_rdata_reg[23]_1 ;
  wire \axi_rdata_reg[24] ;
  wire \axi_rdata_reg[24]_0 ;
  wire \axi_rdata_reg[24]_1 ;
  wire \axi_rdata_reg[25] ;
  wire \axi_rdata_reg[25]_0 ;
  wire \axi_rdata_reg[25]_1 ;
  wire \axi_rdata_reg[26] ;
  wire \axi_rdata_reg[26]_0 ;
  wire \axi_rdata_reg[26]_1 ;
  wire \axi_rdata_reg[27] ;
  wire \axi_rdata_reg[27]_0 ;
  wire \axi_rdata_reg[27]_1 ;
  wire \axi_rdata_reg[28] ;
  wire \axi_rdata_reg[28]_0 ;
  wire \axi_rdata_reg[28]_1 ;
  wire \axi_rdata_reg[29] ;
  wire \axi_rdata_reg[29]_0 ;
  wire \axi_rdata_reg[29]_1 ;
  wire \axi_rdata_reg[2] ;
  wire \axi_rdata_reg[2]_0 ;
  wire \axi_rdata_reg[2]_1 ;
  wire \axi_rdata_reg[30] ;
  wire \axi_rdata_reg[30]_0 ;
  wire \axi_rdata_reg[30]_1 ;
  wire \axi_rdata_reg[3] ;
  wire \axi_rdata_reg[3]_0 ;
  wire \axi_rdata_reg[3]_1 ;
  wire \axi_rdata_reg[4] ;
  wire \axi_rdata_reg[4]_0 ;
  wire \axi_rdata_reg[4]_1 ;
  wire \axi_rdata_reg[5] ;
  wire \axi_rdata_reg[5]_0 ;
  wire \axi_rdata_reg[5]_1 ;
  wire \axi_rdata_reg[6] ;
  wire \axi_rdata_reg[6]_0 ;
  wire \axi_rdata_reg[6]_1 ;
  wire \axi_rdata_reg[7] ;
  wire \axi_rdata_reg[7]_0 ;
  wire \axi_rdata_reg[7]_1 ;
  wire \axi_rdata_reg[8] ;
  wire \axi_rdata_reg[8]_0 ;
  wire \axi_rdata_reg[8]_1 ;
  wire \axi_rdata_reg[9] ;
  wire \axi_rdata_reg[9]_0 ;
  wire \axi_rdata_reg[9]_1 ;
  wire [0:0]\loadb_reg[3] ;
  wire \loadb_reg[3]_0 ;
  wire npu_4n_aclk;
  wire [3:0]npu_4n_araddr;
  wire npu_4n_aresetn;
  wire [0:0]npu_4n_awaddr;
  wire [7:0]npu_4n_wdata;
  wire [0:0]npu_4n_wstrb;
  wire [2:0]p_0_in;
  wire p_0_in__0;
  wire [7:0]\slv_reg3_reg[31] ;
  wire [7:0]\wdata_lat_reg[31] ;

  NPU_Block_Design_npu_4n_0_0_mac mac0
       (.B(B),
        .D(D),
        .DUMMY_MUX_Z(DUMMY_MUX_Z),
        .E(E),
        .P(P),
        .Q(Q),
        .RSTP(RSTP),
        .acc0_0(acc0),
        .acc0_1(acc0_0),
        .acc0_2(acc0_1),
        .acc0_3(acc0_2),
        .\awaddr_lat_reg[4] (\awaddr_lat_reg[4] ),
        .\awaddr_lat_reg[5] (\awaddr_lat_reg[5] ),
        .\axi_rdata_reg[0] (\axi_rdata_reg[0] ),
        .\axi_rdata_reg[0]_0 (\axi_rdata_reg[0]_0 ),
        .\axi_rdata_reg[0]_1 (\axi_rdata_reg[0]_1 ),
        .\axi_rdata_reg[10] (\axi_rdata_reg[10] ),
        .\axi_rdata_reg[10]_0 (\axi_rdata_reg[10]_0 ),
        .\axi_rdata_reg[10]_1 (\axi_rdata_reg[10]_1 ),
        .\axi_rdata_reg[11] (\axi_rdata_reg[11] ),
        .\axi_rdata_reg[11]_0 (\axi_rdata_reg[11]_0 ),
        .\axi_rdata_reg[11]_1 (\axi_rdata_reg[11]_1 ),
        .\axi_rdata_reg[12] (\axi_rdata_reg[12] ),
        .\axi_rdata_reg[12]_0 (\axi_rdata_reg[12]_0 ),
        .\axi_rdata_reg[12]_1 (\axi_rdata_reg[12]_1 ),
        .\axi_rdata_reg[13] (\axi_rdata_reg[13] ),
        .\axi_rdata_reg[13]_0 (\axi_rdata_reg[13]_0 ),
        .\axi_rdata_reg[13]_1 (\axi_rdata_reg[13]_1 ),
        .\axi_rdata_reg[14] (\axi_rdata_reg[14] ),
        .\axi_rdata_reg[14]_0 (\axi_rdata_reg[14]_0 ),
        .\axi_rdata_reg[14]_1 (\axi_rdata_reg[14]_1 ),
        .\axi_rdata_reg[15] (\axi_rdata_reg[15] ),
        .\axi_rdata_reg[15]_0 (\axi_rdata_reg[15]_0 ),
        .\axi_rdata_reg[15]_1 (\axi_rdata_reg[15]_1 ),
        .\axi_rdata_reg[16] (\axi_rdata_reg[16] ),
        .\axi_rdata_reg[16]_0 (\axi_rdata_reg[16]_0 ),
        .\axi_rdata_reg[16]_1 (\axi_rdata_reg[16]_1 ),
        .\axi_rdata_reg[17] (\axi_rdata_reg[17] ),
        .\axi_rdata_reg[17]_0 (\axi_rdata_reg[17]_0 ),
        .\axi_rdata_reg[17]_1 (\axi_rdata_reg[17]_1 ),
        .\axi_rdata_reg[18] (\axi_rdata_reg[18] ),
        .\axi_rdata_reg[18]_0 (\axi_rdata_reg[18]_0 ),
        .\axi_rdata_reg[18]_1 (\axi_rdata_reg[18]_1 ),
        .\axi_rdata_reg[19] (\axi_rdata_reg[19] ),
        .\axi_rdata_reg[19]_0 (\axi_rdata_reg[19]_0 ),
        .\axi_rdata_reg[19]_1 (\axi_rdata_reg[19]_1 ),
        .\axi_rdata_reg[1] (\axi_rdata_reg[1] ),
        .\axi_rdata_reg[1]_0 (\axi_rdata_reg[1]_0 ),
        .\axi_rdata_reg[1]_1 (\axi_rdata_reg[1]_1 ),
        .\axi_rdata_reg[20] (\axi_rdata_reg[20] ),
        .\axi_rdata_reg[20]_0 (\axi_rdata_reg[20]_0 ),
        .\axi_rdata_reg[20]_1 (\axi_rdata_reg[20]_1 ),
        .\axi_rdata_reg[21] (\axi_rdata_reg[21] ),
        .\axi_rdata_reg[21]_0 (\axi_rdata_reg[21]_0 ),
        .\axi_rdata_reg[21]_1 (\axi_rdata_reg[21]_1 ),
        .\axi_rdata_reg[22] (\axi_rdata_reg[22] ),
        .\axi_rdata_reg[22]_0 (\axi_rdata_reg[22]_0 ),
        .\axi_rdata_reg[22]_1 (\axi_rdata_reg[22]_1 ),
        .\axi_rdata_reg[23] (\axi_rdata_reg[23] ),
        .\axi_rdata_reg[23]_0 (\axi_rdata_reg[23]_0 ),
        .\axi_rdata_reg[23]_1 (\axi_rdata_reg[23]_1 ),
        .\axi_rdata_reg[24] (\axi_rdata_reg[24] ),
        .\axi_rdata_reg[24]_0 (\axi_rdata_reg[24]_0 ),
        .\axi_rdata_reg[24]_1 (\axi_rdata_reg[24]_1 ),
        .\axi_rdata_reg[25] (\axi_rdata_reg[25] ),
        .\axi_rdata_reg[25]_0 (\axi_rdata_reg[25]_0 ),
        .\axi_rdata_reg[25]_1 (\axi_rdata_reg[25]_1 ),
        .\axi_rdata_reg[26] (\axi_rdata_reg[26] ),
        .\axi_rdata_reg[26]_0 (\axi_rdata_reg[26]_0 ),
        .\axi_rdata_reg[26]_1 (\axi_rdata_reg[26]_1 ),
        .\axi_rdata_reg[27] (\axi_rdata_reg[27] ),
        .\axi_rdata_reg[27]_0 (\axi_rdata_reg[27]_0 ),
        .\axi_rdata_reg[27]_1 (\axi_rdata_reg[27]_1 ),
        .\axi_rdata_reg[28] (\axi_rdata_reg[28] ),
        .\axi_rdata_reg[28]_0 (\axi_rdata_reg[28]_0 ),
        .\axi_rdata_reg[28]_1 (\axi_rdata_reg[28]_1 ),
        .\axi_rdata_reg[29] (\axi_rdata_reg[29] ),
        .\axi_rdata_reg[29]_0 (\axi_rdata_reg[29]_0 ),
        .\axi_rdata_reg[29]_1 (\axi_rdata_reg[29]_1 ),
        .\axi_rdata_reg[2] (\axi_rdata_reg[2] ),
        .\axi_rdata_reg[2]_0 (\axi_rdata_reg[2]_0 ),
        .\axi_rdata_reg[2]_1 (\axi_rdata_reg[2]_1 ),
        .\axi_rdata_reg[30] (\axi_rdata_reg[30] ),
        .\axi_rdata_reg[30]_0 (\axi_rdata_reg[30]_0 ),
        .\axi_rdata_reg[30]_1 (\axi_rdata_reg[30]_1 ),
        .\axi_rdata_reg[3] (\axi_rdata_reg[3] ),
        .\axi_rdata_reg[3]_0 (\axi_rdata_reg[3]_0 ),
        .\axi_rdata_reg[3]_1 (\axi_rdata_reg[3]_1 ),
        .\axi_rdata_reg[4] (\axi_rdata_reg[4] ),
        .\axi_rdata_reg[4]_0 (\axi_rdata_reg[4]_0 ),
        .\axi_rdata_reg[4]_1 (\axi_rdata_reg[4]_1 ),
        .\axi_rdata_reg[5] (\axi_rdata_reg[5] ),
        .\axi_rdata_reg[5]_0 (\axi_rdata_reg[5]_0 ),
        .\axi_rdata_reg[5]_1 (\axi_rdata_reg[5]_1 ),
        .\axi_rdata_reg[6] (\axi_rdata_reg[6] ),
        .\axi_rdata_reg[6]_0 (\axi_rdata_reg[6]_0 ),
        .\axi_rdata_reg[6]_1 (\axi_rdata_reg[6]_1 ),
        .\axi_rdata_reg[7] (\axi_rdata_reg[7] ),
        .\axi_rdata_reg[7]_0 (\axi_rdata_reg[7]_0 ),
        .\axi_rdata_reg[7]_1 (\axi_rdata_reg[7]_1 ),
        .\axi_rdata_reg[8] (\axi_rdata_reg[8] ),
        .\axi_rdata_reg[8]_0 (\axi_rdata_reg[8]_0 ),
        .\axi_rdata_reg[8]_1 (\axi_rdata_reg[8]_1 ),
        .\axi_rdata_reg[9] (\axi_rdata_reg[9] ),
        .\axi_rdata_reg[9]_0 (\axi_rdata_reg[9]_0 ),
        .\axi_rdata_reg[9]_1 (\axi_rdata_reg[9]_1 ),
        .\loadb_reg[3] (\loadb_reg[3] ),
        .\loadb_reg[3]_0 (\loadb_reg[3]_0 ),
        .npu_4n_aclk(npu_4n_aclk),
        .npu_4n_araddr(npu_4n_araddr),
        .npu_4n_aresetn(npu_4n_aresetn),
        .npu_4n_awaddr(npu_4n_awaddr),
        .npu_4n_wdata(npu_4n_wdata),
        .npu_4n_wstrb(npu_4n_wstrb),
        .p_0_in(p_0_in),
        .p_0_in__0(p_0_in__0),
        .\slv_reg3_reg[31] (\slv_reg3_reg[31] ),
        .\wdata_lat_reg[31] (\wdata_lat_reg[31] ));
endmodule

(* ORIG_REF_NAME = "npu_4n" *) 
module NPU_Block_Design_npu_4n_0_0_npu_4n
   (npu_4n_rdata,
    axi_bvalid_reg,
    axi_rvalid_reg,
    axi_arready_reg,
    axi_wready_reg,
    axi_awready_reg,
    npu_4n_aresetn,
    npu_4n_aclk,
    npu_4n_awaddr,
    npu_4n_wstrb,
    npu_4n_wdata,
    npu_4n_araddr,
    npu_4n_bready,
    npu_4n_rready,
    npu_4n_arvalid,
    npu_4n_wvalid,
    npu_4n_awvalid);
  output [31:0]npu_4n_rdata;
  output axi_bvalid_reg;
  output axi_rvalid_reg;
  output axi_arready_reg;
  output axi_wready_reg;
  output axi_awready_reg;
  input npu_4n_aresetn;
  input npu_4n_aclk;
  input [3:0]npu_4n_awaddr;
  input [3:0]npu_4n_wstrb;
  input [31:0]npu_4n_wdata;
  input [3:0]npu_4n_araddr;
  input npu_4n_bready;
  input npu_4n_rready;
  input npu_4n_arvalid;
  input npu_4n_wvalid;
  input npu_4n_awvalid;

  wire aw_captured;
  wire aw_captured_i_1_n_0;
  wire axi_arready_reg;
  wire axi_awready_reg;
  wire axi_bvalid_reg;
  wire axi_rvalid_i_1_n_0;
  wire axi_rvalid_reg;
  wire axi_wready_reg;
  wire npu_4n_aclk;
  wire [3:0]npu_4n_araddr;
  wire npu_4n_aresetn;
  wire npu_4n_arvalid;
  wire [3:0]npu_4n_awaddr;
  wire npu_4n_awvalid;
  wire npu_4n_bready;
  wire [31:0]npu_4n_rdata;
  wire npu_4n_rready;
  wire npu_4n_slave_lite_v1_0_npu_4n_inst_n_1;
  wire npu_4n_slave_lite_v1_0_npu_4n_inst_n_3;
  wire npu_4n_slave_lite_v1_0_npu_4n_inst_n_44;
  wire npu_4n_slave_lite_v1_0_npu_4n_inst_n_5;
  wire npu_4n_slave_lite_v1_0_npu_4n_inst_n_6;
  wire [31:0]npu_4n_wdata;
  wire [3:0]npu_4n_wstrb;
  wire npu_4n_wvalid;
  wire w_captured_i_1_n_0;
  wire wr_in_prog;
  wire wr_in_prog_i_1_n_0;
  wire [0:0]wr_wait_cnt;
  wire \wr_wait_cnt[0]_i_2_n_0 ;
  wire \wr_wait_cnt[1]_i_1_n_0 ;

  LUT6 #(
    .INIT(64'h00000000AAEA0000)) 
    aw_captured_i_1
       (.I0(npu_4n_slave_lite_v1_0_npu_4n_inst_n_3),
        .I1(axi_awready_reg),
        .I2(npu_4n_awvalid),
        .I3(wr_in_prog),
        .I4(npu_4n_aresetn),
        .I5(aw_captured),
        .O(aw_captured_i_1_n_0));
  LUT5 #(
    .INIT(32'h08F80000)) 
    axi_rvalid_i_1
       (.I0(axi_arready_reg),
        .I1(npu_4n_arvalid),
        .I2(axi_rvalid_reg),
        .I3(npu_4n_rready),
        .I4(npu_4n_aresetn),
        .O(axi_rvalid_i_1_n_0));
  NPU_Block_Design_npu_4n_0_0_npu_4n_slave_lite_v1_0_npu_4n npu_4n_slave_lite_v1_0_npu_4n_inst
       (.aw_captured(aw_captured),
        .aw_captured_reg_0(npu_4n_slave_lite_v1_0_npu_4n_inst_n_3),
        .aw_captured_reg_1(aw_captured_i_1_n_0),
        .axi_arready_reg_0(axi_arready_reg),
        .axi_awready_reg_0(axi_awready_reg),
        .axi_bvalid_reg_0(axi_bvalid_reg),
        .axi_rvalid_reg_0(axi_rvalid_reg),
        .axi_rvalid_reg_1(axi_rvalid_i_1_n_0),
        .axi_wready_reg_0(axi_wready_reg),
        .npu_4n_aclk(npu_4n_aclk),
        .npu_4n_araddr(npu_4n_araddr),
        .npu_4n_aresetn(npu_4n_aresetn),
        .npu_4n_arvalid(npu_4n_arvalid),
        .npu_4n_awaddr(npu_4n_awaddr),
        .npu_4n_awvalid(npu_4n_awvalid),
        .npu_4n_bready(npu_4n_bready),
        .npu_4n_rdata(npu_4n_rdata),
        .npu_4n_rready(npu_4n_rready),
        .npu_4n_wdata(npu_4n_wdata),
        .npu_4n_wstrb(npu_4n_wstrb),
        .npu_4n_wvalid(npu_4n_wvalid),
        .w_captured_reg_0(npu_4n_slave_lite_v1_0_npu_4n_inst_n_1),
        .w_captured_reg_1(w_captured_i_1_n_0),
        .wr_in_prog(wr_in_prog),
        .wr_in_prog_reg_0(wr_in_prog_i_1_n_0),
        .wr_wait_cnt(wr_wait_cnt),
        .\wr_wait_cnt_reg[0]_0 (npu_4n_slave_lite_v1_0_npu_4n_inst_n_6),
        .\wr_wait_cnt_reg[0]_1 (npu_4n_slave_lite_v1_0_npu_4n_inst_n_44),
        .\wr_wait_cnt_reg[0]_2 (\wr_wait_cnt[0]_i_2_n_0 ),
        .\wr_wait_cnt_reg[1]_0 (npu_4n_slave_lite_v1_0_npu_4n_inst_n_5),
        .\wr_wait_cnt_reg[1]_1 (\wr_wait_cnt[1]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h00000000AAEA0000)) 
    w_captured_i_1
       (.I0(npu_4n_slave_lite_v1_0_npu_4n_inst_n_1),
        .I1(axi_wready_reg),
        .I2(npu_4n_wvalid),
        .I3(wr_in_prog),
        .I4(npu_4n_aresetn),
        .I5(aw_captured),
        .O(w_captured_i_1_n_0));
  LUT5 #(
    .INIT(32'hBFAA0000)) 
    wr_in_prog_i_1
       (.I0(aw_captured),
        .I1(npu_4n_bready),
        .I2(axi_bvalid_reg),
        .I3(wr_in_prog),
        .I4(npu_4n_aresetn),
        .O(wr_in_prog_i_1_n_0));
  LUT6 #(
    .INIT(64'h00CCF0FFAACC0A00)) 
    \wr_wait_cnt[0]_i_2 
       (.I0(npu_4n_slave_lite_v1_0_npu_4n_inst_n_5),
        .I1(wr_wait_cnt),
        .I2(axi_bvalid_reg),
        .I3(wr_in_prog),
        .I4(aw_captured),
        .I5(npu_4n_slave_lite_v1_0_npu_4n_inst_n_6),
        .O(\wr_wait_cnt[0]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hEEFE220200000000)) 
    \wr_wait_cnt[1]_i_1 
       (.I0(npu_4n_slave_lite_v1_0_npu_4n_inst_n_5),
        .I1(aw_captured),
        .I2(wr_in_prog),
        .I3(axi_bvalid_reg),
        .I4(npu_4n_slave_lite_v1_0_npu_4n_inst_n_44),
        .I5(npu_4n_aresetn),
        .O(\wr_wait_cnt[1]_i_1_n_0 ));
endmodule

(* ORIG_REF_NAME = "npu_4n_slave_lite_v1_0_npu_4n" *) 
module NPU_Block_Design_npu_4n_0_0_npu_4n_slave_lite_v1_0_npu_4n
   (wr_in_prog,
    w_captured_reg_0,
    axi_wready_reg_0,
    aw_captured_reg_0,
    axi_bvalid_reg_0,
    \wr_wait_cnt_reg[1]_0 ,
    \wr_wait_cnt_reg[0]_0 ,
    axi_awready_reg_0,
    axi_rvalid_reg_0,
    axi_arready_reg_0,
    aw_captured,
    npu_4n_rdata,
    wr_wait_cnt,
    \wr_wait_cnt_reg[0]_1 ,
    wr_in_prog_reg_0,
    npu_4n_aclk,
    w_captured_reg_1,
    aw_captured_reg_1,
    \wr_wait_cnt_reg[1]_1 ,
    axi_rvalid_reg_1,
    npu_4n_aresetn,
    npu_4n_awaddr,
    npu_4n_wstrb,
    npu_4n_wdata,
    npu_4n_araddr,
    npu_4n_bready,
    \wr_wait_cnt_reg[0]_2 ,
    npu_4n_rready,
    npu_4n_arvalid,
    npu_4n_wvalid,
    npu_4n_awvalid);
  output wr_in_prog;
  output w_captured_reg_0;
  output axi_wready_reg_0;
  output aw_captured_reg_0;
  output axi_bvalid_reg_0;
  output \wr_wait_cnt_reg[1]_0 ;
  output \wr_wait_cnt_reg[0]_0 ;
  output axi_awready_reg_0;
  output axi_rvalid_reg_0;
  output axi_arready_reg_0;
  output aw_captured;
  output [31:0]npu_4n_rdata;
  output [0:0]wr_wait_cnt;
  output \wr_wait_cnt_reg[0]_1 ;
  input wr_in_prog_reg_0;
  input npu_4n_aclk;
  input w_captured_reg_1;
  input aw_captured_reg_1;
  input \wr_wait_cnt_reg[1]_1 ;
  input axi_rvalid_reg_1;
  input npu_4n_aresetn;
  input [3:0]npu_4n_awaddr;
  input [3:0]npu_4n_wstrb;
  input [31:0]npu_4n_wdata;
  input [3:0]npu_4n_araddr;
  input npu_4n_bready;
  input \wr_wait_cnt_reg[0]_2 ;
  input npu_4n_rready;
  input npu_4n_arvalid;
  input npu_4n_wvalid;
  input npu_4n_awvalid;

  wire RSTM;
  wire aw_captured;
  wire aw_captured_reg_0;
  wire aw_captured_reg_1;
  wire [0:0]awaddr_lat;
  wire \awaddr_lat_reg_n_0_[2] ;
  wire \awaddr_lat_reg_n_0_[3] ;
  wire \awaddr_lat_reg_n_0_[4] ;
  wire \awaddr_lat_reg_n_0_[5] ;
  wire axi_arready_i_1_n_0;
  wire axi_arready_reg_0;
  wire axi_awready_i_1_n_0;
  wire axi_awready_i_2_n_0;
  wire axi_awready_reg_0;
  wire axi_bvalid_i_1_n_0;
  wire axi_bvalid_i_3_n_0;
  wire axi_bvalid_reg_0;
  wire [31:0]axi_rdata;
  wire \axi_rdata[0]_i_2_n_0 ;
  wire \axi_rdata[0]_i_3_n_0 ;
  wire \axi_rdata[10]_i_2_n_0 ;
  wire \axi_rdata[10]_i_3_n_0 ;
  wire \axi_rdata[11]_i_2_n_0 ;
  wire \axi_rdata[11]_i_3_n_0 ;
  wire \axi_rdata[12]_i_2_n_0 ;
  wire \axi_rdata[12]_i_3_n_0 ;
  wire \axi_rdata[13]_i_2_n_0 ;
  wire \axi_rdata[13]_i_3_n_0 ;
  wire \axi_rdata[14]_i_2_n_0 ;
  wire \axi_rdata[14]_i_3_n_0 ;
  wire \axi_rdata[15]_i_2_n_0 ;
  wire \axi_rdata[15]_i_3_n_0 ;
  wire \axi_rdata[16]_i_2_n_0 ;
  wire \axi_rdata[16]_i_3_n_0 ;
  wire \axi_rdata[17]_i_2_n_0 ;
  wire \axi_rdata[17]_i_3_n_0 ;
  wire \axi_rdata[18]_i_2_n_0 ;
  wire \axi_rdata[18]_i_3_n_0 ;
  wire \axi_rdata[19]_i_2_n_0 ;
  wire \axi_rdata[19]_i_3_n_0 ;
  wire \axi_rdata[1]_i_2_n_0 ;
  wire \axi_rdata[1]_i_3_n_0 ;
  wire \axi_rdata[20]_i_2_n_0 ;
  wire \axi_rdata[20]_i_3_n_0 ;
  wire \axi_rdata[21]_i_2_n_0 ;
  wire \axi_rdata[21]_i_3_n_0 ;
  wire \axi_rdata[22]_i_2_n_0 ;
  wire \axi_rdata[22]_i_3_n_0 ;
  wire \axi_rdata[23]_i_2_n_0 ;
  wire \axi_rdata[23]_i_3_n_0 ;
  wire \axi_rdata[24]_i_2_n_0 ;
  wire \axi_rdata[24]_i_3_n_0 ;
  wire \axi_rdata[25]_i_2_n_0 ;
  wire \axi_rdata[25]_i_3_n_0 ;
  wire \axi_rdata[26]_i_2_n_0 ;
  wire \axi_rdata[26]_i_3_n_0 ;
  wire \axi_rdata[27]_i_2_n_0 ;
  wire \axi_rdata[27]_i_3_n_0 ;
  wire \axi_rdata[28]_i_2_n_0 ;
  wire \axi_rdata[28]_i_3_n_0 ;
  wire \axi_rdata[29]_i_2_n_0 ;
  wire \axi_rdata[29]_i_3_n_0 ;
  wire \axi_rdata[2]_i_2_n_0 ;
  wire \axi_rdata[2]_i_3_n_0 ;
  wire \axi_rdata[30]_i_2_n_0 ;
  wire \axi_rdata[30]_i_3_n_0 ;
  wire \axi_rdata[31]_i_4_n_0 ;
  wire \axi_rdata[31]_i_5_n_0 ;
  wire \axi_rdata[3]_i_2_n_0 ;
  wire \axi_rdata[3]_i_3_n_0 ;
  wire \axi_rdata[4]_i_2_n_0 ;
  wire \axi_rdata[4]_i_3_n_0 ;
  wire \axi_rdata[5]_i_2_n_0 ;
  wire \axi_rdata[5]_i_3_n_0 ;
  wire \axi_rdata[6]_i_2_n_0 ;
  wire \axi_rdata[6]_i_3_n_0 ;
  wire \axi_rdata[7]_i_2_n_0 ;
  wire \axi_rdata[7]_i_3_n_0 ;
  wire \axi_rdata[8]_i_2_n_0 ;
  wire \axi_rdata[8]_i_3_n_0 ;
  wire \axi_rdata[9]_i_2_n_0 ;
  wire \axi_rdata[9]_i_3_n_0 ;
  wire [0:0]axi_rresp;
  wire axi_rvalid_reg_0;
  wire axi_rvalid_reg_1;
  wire axi_wready_i_1_n_0;
  wire axi_wready_i_2_n_0;
  wire axi_wready_reg_0;
  wire \gen_neurons[0].u_neuron_n_12 ;
  wire \gen_neurons[0].u_neuron_n_13 ;
  wire \gen_neurons[0].u_neuron_n_8 ;
  wire \gen_neurons[2].u_neuron_n_0 ;
  wire \gen_neurons[2].u_neuron_n_1 ;
  wire \gen_neurons[2].u_neuron_n_10 ;
  wire \gen_neurons[2].u_neuron_n_11 ;
  wire \gen_neurons[2].u_neuron_n_12 ;
  wire \gen_neurons[2].u_neuron_n_13 ;
  wire \gen_neurons[2].u_neuron_n_14 ;
  wire \gen_neurons[2].u_neuron_n_15 ;
  wire \gen_neurons[2].u_neuron_n_16 ;
  wire \gen_neurons[2].u_neuron_n_17 ;
  wire \gen_neurons[2].u_neuron_n_18 ;
  wire \gen_neurons[2].u_neuron_n_19 ;
  wire \gen_neurons[2].u_neuron_n_2 ;
  wire \gen_neurons[2].u_neuron_n_20 ;
  wire \gen_neurons[2].u_neuron_n_21 ;
  wire \gen_neurons[2].u_neuron_n_22 ;
  wire \gen_neurons[2].u_neuron_n_23 ;
  wire \gen_neurons[2].u_neuron_n_24 ;
  wire \gen_neurons[2].u_neuron_n_25 ;
  wire \gen_neurons[2].u_neuron_n_26 ;
  wire \gen_neurons[2].u_neuron_n_27 ;
  wire \gen_neurons[2].u_neuron_n_28 ;
  wire \gen_neurons[2].u_neuron_n_29 ;
  wire \gen_neurons[2].u_neuron_n_3 ;
  wire \gen_neurons[2].u_neuron_n_30 ;
  wire \gen_neurons[2].u_neuron_n_4 ;
  wire \gen_neurons[2].u_neuron_n_5 ;
  wire \gen_neurons[2].u_neuron_n_6 ;
  wire \gen_neurons[2].u_neuron_n_7 ;
  wire \gen_neurons[2].u_neuron_n_8 ;
  wire \gen_neurons[2].u_neuron_n_9 ;
  wire \gen_neurons[3].u_neuron_n_32 ;
  wire [3:0]loadb;
  wire loadb120_out;
  wire loadb214_in;
  wire \loadb[0]_i_1_n_0 ;
  wire \loadb[1]_i_1_n_0 ;
  wire \loadb[2]_i_1_n_0 ;
  wire \loadb[3]_i_1_n_0 ;
  wire \loadb[3]_i_2_n_0 ;
  wire [31:0]\mac0/acc_reg ;
  wire [31:0]\mac0/acc_reg_0 ;
  wire npu_4n_aclk;
  wire [3:0]npu_4n_araddr;
  wire npu_4n_aresetn;
  wire npu_4n_arvalid;
  wire [3:0]npu_4n_awaddr;
  wire npu_4n_awvalid;
  wire npu_4n_bready;
  wire [31:0]npu_4n_rdata;
  wire npu_4n_rready;
  wire [31:0]npu_4n_wdata;
  wire [3:0]npu_4n_wstrb;
  wire npu_4n_wvalid;
  wire [3:0]p_0_in;
  wire p_0_in__0;
  wire p_2_in__0;
  wire p_4_in;
  wire p_6_in;
  wire [31:0]p_7_out;
  wire [0:0]slv_reg0;
  wire \slv_reg0[15]_i_1_n_0 ;
  wire \slv_reg0[23]_i_1_n_0 ;
  wire \slv_reg0[31]_i_1_n_0 ;
  wire \slv_reg0[7]_i_1_n_0 ;
  wire [31:1]slv_reg0__0;
  wire [7:0]slv_reg1;
  wire \slv_reg1[15]_i_1_n_0 ;
  wire \slv_reg1[23]_i_1_n_0 ;
  wire \slv_reg1[31]_i_1_n_0 ;
  wire [31:8]slv_reg1__0;
  wire [31:0]slv_reg2;
  wire \slv_reg2[15]_i_1_n_0 ;
  wire \slv_reg2[23]_i_1_n_0 ;
  wire \slv_reg2[31]_i_1_n_0 ;
  wire \slv_reg2[7]_i_1_n_0 ;
  wire [31:0]slv_reg3;
  wire \slv_reg3[15]_i_1_n_0 ;
  wire \slv_reg3[23]_i_1_n_0 ;
  wire \slv_reg3[31]_i_1_n_0 ;
  wire \slv_reg3[7]_i_1_n_0 ;
  wire [31:0]slv_reg4;
  wire \slv_reg4[15]_i_1_n_0 ;
  wire \slv_reg4[23]_i_1_n_0 ;
  wire \slv_reg4[31]_i_1_n_0 ;
  wire \slv_reg4[31]_i_2_n_0 ;
  wire \slv_reg4[7]_i_1_n_0 ;
  wire [31:0]slv_reg5;
  wire \slv_reg5[15]_i_1_n_0 ;
  wire \slv_reg5[23]_i_1_n_0 ;
  wire \slv_reg5[31]_i_1_n_0 ;
  wire \slv_reg5[7]_i_1_n_0 ;
  wire [31:0]slv_reg6;
  wire \slv_reg6[15]_i_1_n_0 ;
  wire \slv_reg6[23]_i_1_n_0 ;
  wire \slv_reg6[31]_i_1_n_0 ;
  wire \slv_reg6[31]_i_2_n_0 ;
  wire \slv_reg6[7]_i_1_n_0 ;
  wire [31:0]slv_reg7;
  wire \slv_reg7[15]_i_1_n_0 ;
  wire \slv_reg7[23]_i_1_n_0 ;
  wire \slv_reg7[31]_i_1_n_0 ;
  wire \slv_reg7[7]_i_1_n_0 ;
  wire w_captured_reg_0;
  wire w_captured_reg_1;
  wire [0:0]wdata_lat;
  wire \wdata_lat_reg_n_0_[0] ;
  wire \wdata_lat_reg_n_0_[10] ;
  wire \wdata_lat_reg_n_0_[11] ;
  wire \wdata_lat_reg_n_0_[12] ;
  wire \wdata_lat_reg_n_0_[13] ;
  wire \wdata_lat_reg_n_0_[14] ;
  wire \wdata_lat_reg_n_0_[15] ;
  wire \wdata_lat_reg_n_0_[16] ;
  wire \wdata_lat_reg_n_0_[17] ;
  wire \wdata_lat_reg_n_0_[18] ;
  wire \wdata_lat_reg_n_0_[19] ;
  wire \wdata_lat_reg_n_0_[1] ;
  wire \wdata_lat_reg_n_0_[20] ;
  wire \wdata_lat_reg_n_0_[21] ;
  wire \wdata_lat_reg_n_0_[22] ;
  wire \wdata_lat_reg_n_0_[23] ;
  wire \wdata_lat_reg_n_0_[24] ;
  wire \wdata_lat_reg_n_0_[25] ;
  wire \wdata_lat_reg_n_0_[26] ;
  wire \wdata_lat_reg_n_0_[27] ;
  wire \wdata_lat_reg_n_0_[28] ;
  wire \wdata_lat_reg_n_0_[29] ;
  wire \wdata_lat_reg_n_0_[2] ;
  wire \wdata_lat_reg_n_0_[30] ;
  wire \wdata_lat_reg_n_0_[31] ;
  wire \wdata_lat_reg_n_0_[3] ;
  wire \wdata_lat_reg_n_0_[4] ;
  wire \wdata_lat_reg_n_0_[5] ;
  wire \wdata_lat_reg_n_0_[6] ;
  wire \wdata_lat_reg_n_0_[7] ;
  wire \wdata_lat_reg_n_0_[8] ;
  wire \wdata_lat_reg_n_0_[9] ;
  wire wr_in_prog;
  wire wr_in_prog_reg_0;
  wire [0:0]wr_wait_cnt;
  wire \wr_wait_cnt[0]_i_1_n_0 ;
  wire \wr_wait_cnt_reg[0]_0 ;
  wire \wr_wait_cnt_reg[0]_1 ;
  wire \wr_wait_cnt_reg[0]_2 ;
  wire \wr_wait_cnt_reg[1]_0 ;
  wire \wr_wait_cnt_reg[1]_1 ;
  wire [3:0]wstrb_lat;

  FDRE #(
    .INIT(1'b0)) 
    aw_captured_reg
       (.C(npu_4n_aclk),
        .CE(1'b1),
        .D(aw_captured_reg_1),
        .Q(aw_captured_reg_0),
        .R(1'b0));
  LUT4 #(
    .INIT(16'h0040)) 
    \awaddr_lat[5]_i_1 
       (.I0(wr_in_prog),
        .I1(npu_4n_awvalid),
        .I2(axi_awready_reg_0),
        .I3(loadb120_out),
        .O(awaddr_lat));
  FDRE #(
    .INIT(1'b0)) 
    \awaddr_lat_reg[2] 
       (.C(npu_4n_aclk),
        .CE(awaddr_lat),
        .D(npu_4n_awaddr[0]),
        .Q(\awaddr_lat_reg_n_0_[2] ),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \awaddr_lat_reg[3] 
       (.C(npu_4n_aclk),
        .CE(awaddr_lat),
        .D(npu_4n_awaddr[1]),
        .Q(\awaddr_lat_reg_n_0_[3] ),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \awaddr_lat_reg[4] 
       (.C(npu_4n_aclk),
        .CE(awaddr_lat),
        .D(npu_4n_awaddr[2]),
        .Q(\awaddr_lat_reg_n_0_[4] ),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \awaddr_lat_reg[5] 
       (.C(npu_4n_aclk),
        .CE(awaddr_lat),
        .D(npu_4n_awaddr[3]),
        .Q(\awaddr_lat_reg_n_0_[5] ),
        .R(p_0_in__0));
  LUT5 #(
    .INIT(32'hC0CC8C8C)) 
    axi_arready_i_1
       (.I0(npu_4n_rready),
        .I1(npu_4n_aresetn),
        .I2(axi_rvalid_reg_0),
        .I3(npu_4n_arvalid),
        .I4(axi_arready_reg_0),
        .O(axi_arready_i_1_n_0));
  FDRE #(
    .INIT(1'b0)) 
    axi_arready_reg
       (.C(npu_4n_aclk),
        .CE(1'b1),
        .D(axi_arready_i_1_n_0),
        .Q(axi_arready_reg_0),
        .R(1'b0));
  LUT5 #(
    .INIT(32'h888A8A8A)) 
    axi_awready_i_1
       (.I0(axi_awready_i_2_n_0),
        .I1(wr_in_prog),
        .I2(loadb120_out),
        .I3(axi_awready_reg_0),
        .I4(npu_4n_awvalid),
        .O(axi_awready_i_1_n_0));
  LUT6 #(
    .INIT(64'hA8888888A888AAAA)) 
    axi_awready_i_2
       (.I0(npu_4n_aresetn),
        .I1(axi_awready_reg_0),
        .I2(axi_bvalid_reg_0),
        .I3(npu_4n_bready),
        .I4(wr_in_prog),
        .I5(aw_captured_reg_0),
        .O(axi_awready_i_2_n_0));
  FDRE #(
    .INIT(1'b0)) 
    axi_awready_reg
       (.C(npu_4n_aclk),
        .CE(1'b1),
        .D(axi_awready_i_1_n_0),
        .Q(axi_awready_reg_0),
        .R(1'b0));
  LUT6 #(
    .INIT(64'h00000000ABFAFBFA)) 
    axi_bvalid_i_1
       (.I0(aw_captured),
        .I1(\wr_wait_cnt_reg[1]_0 ),
        .I2(axi_bvalid_reg_0),
        .I3(wr_in_prog),
        .I4(npu_4n_bready),
        .I5(axi_bvalid_i_3_n_0),
        .O(axi_bvalid_i_1_n_0));
  LUT5 #(
    .INIT(32'h5F575555)) 
    axi_bvalid_i_3
       (.I0(npu_4n_aresetn),
        .I1(p_0_in[0]),
        .I2(p_0_in[3]),
        .I3(p_0_in[2]),
        .I4(aw_captured),
        .O(axi_bvalid_i_3_n_0));
  FDRE #(
    .INIT(1'b0)) 
    axi_bvalid_reg
       (.C(npu_4n_aclk),
        .CE(1'b1),
        .D(axi_bvalid_i_1_n_0),
        .Q(axi_bvalid_reg_0),
        .R(1'b0));
  LUT6 #(
    .INIT(64'hCFAFCFA0C0AFC0A0)) 
    \axi_rdata[0]_i_2 
       (.I0(slv_reg1[0]),
        .I1(slv_reg3[0]),
        .I2(npu_4n_araddr[0]),
        .I3(npu_4n_araddr[1]),
        .I4(slv_reg0),
        .I5(slv_reg2[0]),
        .O(\axi_rdata[0]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hCFAFCFA0C0AFC0A0)) 
    \axi_rdata[0]_i_3 
       (.I0(slv_reg5[0]),
        .I1(slv_reg7[0]),
        .I2(npu_4n_araddr[0]),
        .I3(npu_4n_araddr[1]),
        .I4(slv_reg4[0]),
        .I5(slv_reg6[0]),
        .O(\axi_rdata[0]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hCFAFCFA0C0AFC0A0)) 
    \axi_rdata[10]_i_2 
       (.I0(slv_reg1__0[10]),
        .I1(slv_reg3[10]),
        .I2(npu_4n_araddr[0]),
        .I3(npu_4n_araddr[1]),
        .I4(slv_reg0__0[10]),
        .I5(slv_reg2[10]),
        .O(\axi_rdata[10]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hCFAFCFA0C0AFC0A0)) 
    \axi_rdata[10]_i_3 
       (.I0(slv_reg5[10]),
        .I1(slv_reg7[10]),
        .I2(npu_4n_araddr[0]),
        .I3(npu_4n_araddr[1]),
        .I4(slv_reg4[10]),
        .I5(slv_reg6[10]),
        .O(\axi_rdata[10]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hCFAFCFA0C0AFC0A0)) 
    \axi_rdata[11]_i_2 
       (.I0(slv_reg1__0[11]),
        .I1(slv_reg3[11]),
        .I2(npu_4n_araddr[0]),
        .I3(npu_4n_araddr[1]),
        .I4(slv_reg0__0[11]),
        .I5(slv_reg2[11]),
        .O(\axi_rdata[11]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hCFAFCFA0C0AFC0A0)) 
    \axi_rdata[11]_i_3 
       (.I0(slv_reg5[11]),
        .I1(slv_reg7[11]),
        .I2(npu_4n_araddr[0]),
        .I3(npu_4n_araddr[1]),
        .I4(slv_reg4[11]),
        .I5(slv_reg6[11]),
        .O(\axi_rdata[11]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hCFAFCFA0C0AFC0A0)) 
    \axi_rdata[12]_i_2 
       (.I0(slv_reg1__0[12]),
        .I1(slv_reg3[12]),
        .I2(npu_4n_araddr[0]),
        .I3(npu_4n_araddr[1]),
        .I4(slv_reg0__0[12]),
        .I5(slv_reg2[12]),
        .O(\axi_rdata[12]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hCFAFCFA0C0AFC0A0)) 
    \axi_rdata[12]_i_3 
       (.I0(slv_reg5[12]),
        .I1(slv_reg7[12]),
        .I2(npu_4n_araddr[0]),
        .I3(npu_4n_araddr[1]),
        .I4(slv_reg4[12]),
        .I5(slv_reg6[12]),
        .O(\axi_rdata[12]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hCFAFCFA0C0AFC0A0)) 
    \axi_rdata[13]_i_2 
       (.I0(slv_reg1__0[13]),
        .I1(slv_reg3[13]),
        .I2(npu_4n_araddr[0]),
        .I3(npu_4n_araddr[1]),
        .I4(slv_reg0__0[13]),
        .I5(slv_reg2[13]),
        .O(\axi_rdata[13]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hCFAFCFA0C0AFC0A0)) 
    \axi_rdata[13]_i_3 
       (.I0(slv_reg5[13]),
        .I1(slv_reg7[13]),
        .I2(npu_4n_araddr[0]),
        .I3(npu_4n_araddr[1]),
        .I4(slv_reg4[13]),
        .I5(slv_reg6[13]),
        .O(\axi_rdata[13]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hCFAFCFA0C0AFC0A0)) 
    \axi_rdata[14]_i_2 
       (.I0(slv_reg1__0[14]),
        .I1(slv_reg3[14]),
        .I2(npu_4n_araddr[0]),
        .I3(npu_4n_araddr[1]),
        .I4(slv_reg0__0[14]),
        .I5(slv_reg2[14]),
        .O(\axi_rdata[14]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hCFAFCFA0C0AFC0A0)) 
    \axi_rdata[14]_i_3 
       (.I0(slv_reg5[14]),
        .I1(slv_reg7[14]),
        .I2(npu_4n_araddr[0]),
        .I3(npu_4n_araddr[1]),
        .I4(slv_reg4[14]),
        .I5(slv_reg6[14]),
        .O(\axi_rdata[14]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hCFAFCFA0C0AFC0A0)) 
    \axi_rdata[15]_i_2 
       (.I0(slv_reg1__0[15]),
        .I1(slv_reg3[15]),
        .I2(npu_4n_araddr[0]),
        .I3(npu_4n_araddr[1]),
        .I4(slv_reg0__0[15]),
        .I5(slv_reg2[15]),
        .O(\axi_rdata[15]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hCFAFCFA0C0AFC0A0)) 
    \axi_rdata[15]_i_3 
       (.I0(slv_reg5[15]),
        .I1(slv_reg7[15]),
        .I2(npu_4n_araddr[0]),
        .I3(npu_4n_araddr[1]),
        .I4(slv_reg4[15]),
        .I5(slv_reg6[15]),
        .O(\axi_rdata[15]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hCFAFCFA0C0AFC0A0)) 
    \axi_rdata[16]_i_2 
       (.I0(slv_reg1__0[16]),
        .I1(slv_reg3[16]),
        .I2(npu_4n_araddr[0]),
        .I3(npu_4n_araddr[1]),
        .I4(slv_reg0__0[16]),
        .I5(slv_reg2[16]),
        .O(\axi_rdata[16]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hCFAFCFA0C0AFC0A0)) 
    \axi_rdata[16]_i_3 
       (.I0(slv_reg5[16]),
        .I1(slv_reg7[16]),
        .I2(npu_4n_araddr[0]),
        .I3(npu_4n_araddr[1]),
        .I4(slv_reg4[16]),
        .I5(slv_reg6[16]),
        .O(\axi_rdata[16]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hCFAFCFA0C0AFC0A0)) 
    \axi_rdata[17]_i_2 
       (.I0(slv_reg1__0[17]),
        .I1(slv_reg3[17]),
        .I2(npu_4n_araddr[0]),
        .I3(npu_4n_araddr[1]),
        .I4(slv_reg0__0[17]),
        .I5(slv_reg2[17]),
        .O(\axi_rdata[17]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hCFAFCFA0C0AFC0A0)) 
    \axi_rdata[17]_i_3 
       (.I0(slv_reg5[17]),
        .I1(slv_reg7[17]),
        .I2(npu_4n_araddr[0]),
        .I3(npu_4n_araddr[1]),
        .I4(slv_reg4[17]),
        .I5(slv_reg6[17]),
        .O(\axi_rdata[17]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hCFAFCFA0C0AFC0A0)) 
    \axi_rdata[18]_i_2 
       (.I0(slv_reg1__0[18]),
        .I1(slv_reg3[18]),
        .I2(npu_4n_araddr[0]),
        .I3(npu_4n_araddr[1]),
        .I4(slv_reg0__0[18]),
        .I5(slv_reg2[18]),
        .O(\axi_rdata[18]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hCFAFCFA0C0AFC0A0)) 
    \axi_rdata[18]_i_3 
       (.I0(slv_reg5[18]),
        .I1(slv_reg7[18]),
        .I2(npu_4n_araddr[0]),
        .I3(npu_4n_araddr[1]),
        .I4(slv_reg4[18]),
        .I5(slv_reg6[18]),
        .O(\axi_rdata[18]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hCFAFCFA0C0AFC0A0)) 
    \axi_rdata[19]_i_2 
       (.I0(slv_reg1__0[19]),
        .I1(slv_reg3[19]),
        .I2(npu_4n_araddr[0]),
        .I3(npu_4n_araddr[1]),
        .I4(slv_reg0__0[19]),
        .I5(slv_reg2[19]),
        .O(\axi_rdata[19]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hCFAFCFA0C0AFC0A0)) 
    \axi_rdata[19]_i_3 
       (.I0(slv_reg5[19]),
        .I1(slv_reg7[19]),
        .I2(npu_4n_araddr[0]),
        .I3(npu_4n_araddr[1]),
        .I4(slv_reg4[19]),
        .I5(slv_reg6[19]),
        .O(\axi_rdata[19]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hCFAFCFA0C0AFC0A0)) 
    \axi_rdata[1]_i_2 
       (.I0(slv_reg1[1]),
        .I1(slv_reg3[1]),
        .I2(npu_4n_araddr[0]),
        .I3(npu_4n_araddr[1]),
        .I4(slv_reg0__0[1]),
        .I5(slv_reg2[1]),
        .O(\axi_rdata[1]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hCFAFCFA0C0AFC0A0)) 
    \axi_rdata[1]_i_3 
       (.I0(slv_reg5[1]),
        .I1(slv_reg7[1]),
        .I2(npu_4n_araddr[0]),
        .I3(npu_4n_araddr[1]),
        .I4(slv_reg4[1]),
        .I5(slv_reg6[1]),
        .O(\axi_rdata[1]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hCFAFCFA0C0AFC0A0)) 
    \axi_rdata[20]_i_2 
       (.I0(slv_reg1__0[20]),
        .I1(slv_reg3[20]),
        .I2(npu_4n_araddr[0]),
        .I3(npu_4n_araddr[1]),
        .I4(slv_reg0__0[20]),
        .I5(slv_reg2[20]),
        .O(\axi_rdata[20]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hCFAFCFA0C0AFC0A0)) 
    \axi_rdata[20]_i_3 
       (.I0(slv_reg5[20]),
        .I1(slv_reg7[20]),
        .I2(npu_4n_araddr[0]),
        .I3(npu_4n_araddr[1]),
        .I4(slv_reg4[20]),
        .I5(slv_reg6[20]),
        .O(\axi_rdata[20]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hCFAFCFA0C0AFC0A0)) 
    \axi_rdata[21]_i_2 
       (.I0(slv_reg1__0[21]),
        .I1(slv_reg3[21]),
        .I2(npu_4n_araddr[0]),
        .I3(npu_4n_araddr[1]),
        .I4(slv_reg0__0[21]),
        .I5(slv_reg2[21]),
        .O(\axi_rdata[21]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hCFAFCFA0C0AFC0A0)) 
    \axi_rdata[21]_i_3 
       (.I0(slv_reg5[21]),
        .I1(slv_reg7[21]),
        .I2(npu_4n_araddr[0]),
        .I3(npu_4n_araddr[1]),
        .I4(slv_reg4[21]),
        .I5(slv_reg6[21]),
        .O(\axi_rdata[21]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hCFAFCFA0C0AFC0A0)) 
    \axi_rdata[22]_i_2 
       (.I0(slv_reg1__0[22]),
        .I1(slv_reg3[22]),
        .I2(npu_4n_araddr[0]),
        .I3(npu_4n_araddr[1]),
        .I4(slv_reg0__0[22]),
        .I5(slv_reg2[22]),
        .O(\axi_rdata[22]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hCFAFCFA0C0AFC0A0)) 
    \axi_rdata[22]_i_3 
       (.I0(slv_reg5[22]),
        .I1(slv_reg7[22]),
        .I2(npu_4n_araddr[0]),
        .I3(npu_4n_araddr[1]),
        .I4(slv_reg4[22]),
        .I5(slv_reg6[22]),
        .O(\axi_rdata[22]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hCFAFCFA0C0AFC0A0)) 
    \axi_rdata[23]_i_2 
       (.I0(slv_reg1__0[23]),
        .I1(slv_reg3[23]),
        .I2(npu_4n_araddr[0]),
        .I3(npu_4n_araddr[1]),
        .I4(slv_reg0__0[23]),
        .I5(slv_reg2[23]),
        .O(\axi_rdata[23]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hCFAFCFA0C0AFC0A0)) 
    \axi_rdata[23]_i_3 
       (.I0(slv_reg5[23]),
        .I1(slv_reg7[23]),
        .I2(npu_4n_araddr[0]),
        .I3(npu_4n_araddr[1]),
        .I4(slv_reg4[23]),
        .I5(slv_reg6[23]),
        .O(\axi_rdata[23]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hCFAFCFA0C0AFC0A0)) 
    \axi_rdata[24]_i_2 
       (.I0(slv_reg1__0[24]),
        .I1(slv_reg3[24]),
        .I2(npu_4n_araddr[0]),
        .I3(npu_4n_araddr[1]),
        .I4(slv_reg0__0[24]),
        .I5(slv_reg2[24]),
        .O(\axi_rdata[24]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hCFAFCFA0C0AFC0A0)) 
    \axi_rdata[24]_i_3 
       (.I0(slv_reg5[24]),
        .I1(slv_reg7[24]),
        .I2(npu_4n_araddr[0]),
        .I3(npu_4n_araddr[1]),
        .I4(slv_reg4[24]),
        .I5(slv_reg6[24]),
        .O(\axi_rdata[24]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hCFAFCFA0C0AFC0A0)) 
    \axi_rdata[25]_i_2 
       (.I0(slv_reg1__0[25]),
        .I1(slv_reg3[25]),
        .I2(npu_4n_araddr[0]),
        .I3(npu_4n_araddr[1]),
        .I4(slv_reg0__0[25]),
        .I5(slv_reg2[25]),
        .O(\axi_rdata[25]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hCFAFCFA0C0AFC0A0)) 
    \axi_rdata[25]_i_3 
       (.I0(slv_reg5[25]),
        .I1(slv_reg7[25]),
        .I2(npu_4n_araddr[0]),
        .I3(npu_4n_araddr[1]),
        .I4(slv_reg4[25]),
        .I5(slv_reg6[25]),
        .O(\axi_rdata[25]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hCFAFCFA0C0AFC0A0)) 
    \axi_rdata[26]_i_2 
       (.I0(slv_reg1__0[26]),
        .I1(slv_reg3[26]),
        .I2(npu_4n_araddr[0]),
        .I3(npu_4n_araddr[1]),
        .I4(slv_reg0__0[26]),
        .I5(slv_reg2[26]),
        .O(\axi_rdata[26]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hCFAFCFA0C0AFC0A0)) 
    \axi_rdata[26]_i_3 
       (.I0(slv_reg5[26]),
        .I1(slv_reg7[26]),
        .I2(npu_4n_araddr[0]),
        .I3(npu_4n_araddr[1]),
        .I4(slv_reg4[26]),
        .I5(slv_reg6[26]),
        .O(\axi_rdata[26]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hCFAFCFA0C0AFC0A0)) 
    \axi_rdata[27]_i_2 
       (.I0(slv_reg1__0[27]),
        .I1(slv_reg3[27]),
        .I2(npu_4n_araddr[0]),
        .I3(npu_4n_araddr[1]),
        .I4(slv_reg0__0[27]),
        .I5(slv_reg2[27]),
        .O(\axi_rdata[27]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hCFAFCFA0C0AFC0A0)) 
    \axi_rdata[27]_i_3 
       (.I0(slv_reg5[27]),
        .I1(slv_reg7[27]),
        .I2(npu_4n_araddr[0]),
        .I3(npu_4n_araddr[1]),
        .I4(slv_reg4[27]),
        .I5(slv_reg6[27]),
        .O(\axi_rdata[27]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hCFAFCFA0C0AFC0A0)) 
    \axi_rdata[28]_i_2 
       (.I0(slv_reg1__0[28]),
        .I1(slv_reg3[28]),
        .I2(npu_4n_araddr[0]),
        .I3(npu_4n_araddr[1]),
        .I4(slv_reg0__0[28]),
        .I5(slv_reg2[28]),
        .O(\axi_rdata[28]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hCFAFCFA0C0AFC0A0)) 
    \axi_rdata[28]_i_3 
       (.I0(slv_reg5[28]),
        .I1(slv_reg7[28]),
        .I2(npu_4n_araddr[0]),
        .I3(npu_4n_araddr[1]),
        .I4(slv_reg4[28]),
        .I5(slv_reg6[28]),
        .O(\axi_rdata[28]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hCFAFCFA0C0AFC0A0)) 
    \axi_rdata[29]_i_2 
       (.I0(slv_reg1__0[29]),
        .I1(slv_reg3[29]),
        .I2(npu_4n_araddr[0]),
        .I3(npu_4n_araddr[1]),
        .I4(slv_reg0__0[29]),
        .I5(slv_reg2[29]),
        .O(\axi_rdata[29]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hCFAFCFA0C0AFC0A0)) 
    \axi_rdata[29]_i_3 
       (.I0(slv_reg5[29]),
        .I1(slv_reg7[29]),
        .I2(npu_4n_araddr[0]),
        .I3(npu_4n_araddr[1]),
        .I4(slv_reg4[29]),
        .I5(slv_reg6[29]),
        .O(\axi_rdata[29]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hCFAFCFA0C0AFC0A0)) 
    \axi_rdata[2]_i_2 
       (.I0(slv_reg1[2]),
        .I1(slv_reg3[2]),
        .I2(npu_4n_araddr[0]),
        .I3(npu_4n_araddr[1]),
        .I4(slv_reg0__0[2]),
        .I5(slv_reg2[2]),
        .O(\axi_rdata[2]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hCFAFCFA0C0AFC0A0)) 
    \axi_rdata[2]_i_3 
       (.I0(slv_reg5[2]),
        .I1(slv_reg7[2]),
        .I2(npu_4n_araddr[0]),
        .I3(npu_4n_araddr[1]),
        .I4(slv_reg4[2]),
        .I5(slv_reg6[2]),
        .O(\axi_rdata[2]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hCFAFCFA0C0AFC0A0)) 
    \axi_rdata[30]_i_2 
       (.I0(slv_reg1__0[30]),
        .I1(slv_reg3[30]),
        .I2(npu_4n_araddr[0]),
        .I3(npu_4n_araddr[1]),
        .I4(slv_reg0__0[30]),
        .I5(slv_reg2[30]),
        .O(\axi_rdata[30]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hCFAFCFA0C0AFC0A0)) 
    \axi_rdata[30]_i_3 
       (.I0(slv_reg5[30]),
        .I1(slv_reg7[30]),
        .I2(npu_4n_araddr[0]),
        .I3(npu_4n_araddr[1]),
        .I4(slv_reg4[30]),
        .I5(slv_reg6[30]),
        .O(\axi_rdata[30]_i_3_n_0 ));
  LUT3 #(
    .INIT(8'h08)) 
    \axi_rdata[31]_i_2 
       (.I0(axi_arready_reg_0),
        .I1(npu_4n_arvalid),
        .I2(axi_rvalid_reg_0),
        .O(axi_rresp));
  LUT4 #(
    .INIT(16'h00AC)) 
    \axi_rdata[31]_i_3 
       (.I0(\axi_rdata[31]_i_4_n_0 ),
        .I1(\axi_rdata[31]_i_5_n_0 ),
        .I2(npu_4n_araddr[2]),
        .I3(npu_4n_araddr[3]),
        .O(axi_rdata[31]));
  LUT6 #(
    .INIT(64'hCFAFCFA0C0AFC0A0)) 
    \axi_rdata[31]_i_4 
       (.I0(slv_reg5[31]),
        .I1(slv_reg7[31]),
        .I2(npu_4n_araddr[0]),
        .I3(npu_4n_araddr[1]),
        .I4(slv_reg4[31]),
        .I5(slv_reg6[31]),
        .O(\axi_rdata[31]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'hCFAFCFA0C0AFC0A0)) 
    \axi_rdata[31]_i_5 
       (.I0(slv_reg1__0[31]),
        .I1(slv_reg3[31]),
        .I2(npu_4n_araddr[0]),
        .I3(npu_4n_araddr[1]),
        .I4(slv_reg0__0[31]),
        .I5(slv_reg2[31]),
        .O(\axi_rdata[31]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'hCFAFCFA0C0AFC0A0)) 
    \axi_rdata[3]_i_2 
       (.I0(slv_reg1[3]),
        .I1(slv_reg3[3]),
        .I2(npu_4n_araddr[0]),
        .I3(npu_4n_araddr[1]),
        .I4(slv_reg0__0[3]),
        .I5(slv_reg2[3]),
        .O(\axi_rdata[3]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hCFAFCFA0C0AFC0A0)) 
    \axi_rdata[3]_i_3 
       (.I0(slv_reg5[3]),
        .I1(slv_reg7[3]),
        .I2(npu_4n_araddr[0]),
        .I3(npu_4n_araddr[1]),
        .I4(slv_reg4[3]),
        .I5(slv_reg6[3]),
        .O(\axi_rdata[3]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hCFAFCFA0C0AFC0A0)) 
    \axi_rdata[4]_i_2 
       (.I0(slv_reg1[4]),
        .I1(slv_reg3[4]),
        .I2(npu_4n_araddr[0]),
        .I3(npu_4n_araddr[1]),
        .I4(slv_reg0__0[4]),
        .I5(slv_reg2[4]),
        .O(\axi_rdata[4]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hCFAFCFA0C0AFC0A0)) 
    \axi_rdata[4]_i_3 
       (.I0(slv_reg5[4]),
        .I1(slv_reg7[4]),
        .I2(npu_4n_araddr[0]),
        .I3(npu_4n_araddr[1]),
        .I4(slv_reg4[4]),
        .I5(slv_reg6[4]),
        .O(\axi_rdata[4]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hCFAFCFA0C0AFC0A0)) 
    \axi_rdata[5]_i_2 
       (.I0(slv_reg1[5]),
        .I1(slv_reg3[5]),
        .I2(npu_4n_araddr[0]),
        .I3(npu_4n_araddr[1]),
        .I4(slv_reg0__0[5]),
        .I5(slv_reg2[5]),
        .O(\axi_rdata[5]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hCFAFCFA0C0AFC0A0)) 
    \axi_rdata[5]_i_3 
       (.I0(slv_reg5[5]),
        .I1(slv_reg7[5]),
        .I2(npu_4n_araddr[0]),
        .I3(npu_4n_araddr[1]),
        .I4(slv_reg4[5]),
        .I5(slv_reg6[5]),
        .O(\axi_rdata[5]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hCFAFCFA0C0AFC0A0)) 
    \axi_rdata[6]_i_2 
       (.I0(slv_reg1[6]),
        .I1(slv_reg3[6]),
        .I2(npu_4n_araddr[0]),
        .I3(npu_4n_araddr[1]),
        .I4(slv_reg0__0[6]),
        .I5(slv_reg2[6]),
        .O(\axi_rdata[6]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hCFAFCFA0C0AFC0A0)) 
    \axi_rdata[6]_i_3 
       (.I0(slv_reg5[6]),
        .I1(slv_reg7[6]),
        .I2(npu_4n_araddr[0]),
        .I3(npu_4n_araddr[1]),
        .I4(slv_reg4[6]),
        .I5(slv_reg6[6]),
        .O(\axi_rdata[6]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hCFAFCFA0C0AFC0A0)) 
    \axi_rdata[7]_i_2 
       (.I0(slv_reg1[7]),
        .I1(slv_reg3[7]),
        .I2(npu_4n_araddr[0]),
        .I3(npu_4n_araddr[1]),
        .I4(slv_reg0__0[7]),
        .I5(slv_reg2[7]),
        .O(\axi_rdata[7]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hCFAFCFA0C0AFC0A0)) 
    \axi_rdata[7]_i_3 
       (.I0(slv_reg5[7]),
        .I1(slv_reg7[7]),
        .I2(npu_4n_araddr[0]),
        .I3(npu_4n_araddr[1]),
        .I4(slv_reg4[7]),
        .I5(slv_reg6[7]),
        .O(\axi_rdata[7]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hCFAFCFA0C0AFC0A0)) 
    \axi_rdata[8]_i_2 
       (.I0(slv_reg1__0[8]),
        .I1(slv_reg3[8]),
        .I2(npu_4n_araddr[0]),
        .I3(npu_4n_araddr[1]),
        .I4(slv_reg0__0[8]),
        .I5(slv_reg2[8]),
        .O(\axi_rdata[8]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hCFAFCFA0C0AFC0A0)) 
    \axi_rdata[8]_i_3 
       (.I0(slv_reg5[8]),
        .I1(slv_reg7[8]),
        .I2(npu_4n_araddr[0]),
        .I3(npu_4n_araddr[1]),
        .I4(slv_reg4[8]),
        .I5(slv_reg6[8]),
        .O(\axi_rdata[8]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hCFAFCFA0C0AFC0A0)) 
    \axi_rdata[9]_i_2 
       (.I0(slv_reg1__0[9]),
        .I1(slv_reg3[9]),
        .I2(npu_4n_araddr[0]),
        .I3(npu_4n_araddr[1]),
        .I4(slv_reg0__0[9]),
        .I5(slv_reg2[9]),
        .O(\axi_rdata[9]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hCFAFCFA0C0AFC0A0)) 
    \axi_rdata[9]_i_3 
       (.I0(slv_reg5[9]),
        .I1(slv_reg7[9]),
        .I2(npu_4n_araddr[0]),
        .I3(npu_4n_araddr[1]),
        .I4(slv_reg4[9]),
        .I5(slv_reg6[9]),
        .O(\axi_rdata[9]_i_3_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \axi_rdata_reg[0] 
       (.C(npu_4n_aclk),
        .CE(axi_rresp),
        .D(axi_rdata[0]),
        .Q(npu_4n_rdata[0]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \axi_rdata_reg[10] 
       (.C(npu_4n_aclk),
        .CE(axi_rresp),
        .D(axi_rdata[10]),
        .Q(npu_4n_rdata[10]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \axi_rdata_reg[11] 
       (.C(npu_4n_aclk),
        .CE(axi_rresp),
        .D(axi_rdata[11]),
        .Q(npu_4n_rdata[11]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \axi_rdata_reg[12] 
       (.C(npu_4n_aclk),
        .CE(axi_rresp),
        .D(axi_rdata[12]),
        .Q(npu_4n_rdata[12]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \axi_rdata_reg[13] 
       (.C(npu_4n_aclk),
        .CE(axi_rresp),
        .D(axi_rdata[13]),
        .Q(npu_4n_rdata[13]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \axi_rdata_reg[14] 
       (.C(npu_4n_aclk),
        .CE(axi_rresp),
        .D(axi_rdata[14]),
        .Q(npu_4n_rdata[14]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \axi_rdata_reg[15] 
       (.C(npu_4n_aclk),
        .CE(axi_rresp),
        .D(axi_rdata[15]),
        .Q(npu_4n_rdata[15]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \axi_rdata_reg[16] 
       (.C(npu_4n_aclk),
        .CE(axi_rresp),
        .D(axi_rdata[16]),
        .Q(npu_4n_rdata[16]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \axi_rdata_reg[17] 
       (.C(npu_4n_aclk),
        .CE(axi_rresp),
        .D(axi_rdata[17]),
        .Q(npu_4n_rdata[17]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \axi_rdata_reg[18] 
       (.C(npu_4n_aclk),
        .CE(axi_rresp),
        .D(axi_rdata[18]),
        .Q(npu_4n_rdata[18]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \axi_rdata_reg[19] 
       (.C(npu_4n_aclk),
        .CE(axi_rresp),
        .D(axi_rdata[19]),
        .Q(npu_4n_rdata[19]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \axi_rdata_reg[1] 
       (.C(npu_4n_aclk),
        .CE(axi_rresp),
        .D(axi_rdata[1]),
        .Q(npu_4n_rdata[1]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \axi_rdata_reg[20] 
       (.C(npu_4n_aclk),
        .CE(axi_rresp),
        .D(axi_rdata[20]),
        .Q(npu_4n_rdata[20]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \axi_rdata_reg[21] 
       (.C(npu_4n_aclk),
        .CE(axi_rresp),
        .D(axi_rdata[21]),
        .Q(npu_4n_rdata[21]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \axi_rdata_reg[22] 
       (.C(npu_4n_aclk),
        .CE(axi_rresp),
        .D(axi_rdata[22]),
        .Q(npu_4n_rdata[22]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \axi_rdata_reg[23] 
       (.C(npu_4n_aclk),
        .CE(axi_rresp),
        .D(axi_rdata[23]),
        .Q(npu_4n_rdata[23]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \axi_rdata_reg[24] 
       (.C(npu_4n_aclk),
        .CE(axi_rresp),
        .D(axi_rdata[24]),
        .Q(npu_4n_rdata[24]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \axi_rdata_reg[25] 
       (.C(npu_4n_aclk),
        .CE(axi_rresp),
        .D(axi_rdata[25]),
        .Q(npu_4n_rdata[25]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \axi_rdata_reg[26] 
       (.C(npu_4n_aclk),
        .CE(axi_rresp),
        .D(axi_rdata[26]),
        .Q(npu_4n_rdata[26]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \axi_rdata_reg[27] 
       (.C(npu_4n_aclk),
        .CE(axi_rresp),
        .D(axi_rdata[27]),
        .Q(npu_4n_rdata[27]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \axi_rdata_reg[28] 
       (.C(npu_4n_aclk),
        .CE(axi_rresp),
        .D(axi_rdata[28]),
        .Q(npu_4n_rdata[28]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \axi_rdata_reg[29] 
       (.C(npu_4n_aclk),
        .CE(axi_rresp),
        .D(axi_rdata[29]),
        .Q(npu_4n_rdata[29]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \axi_rdata_reg[2] 
       (.C(npu_4n_aclk),
        .CE(axi_rresp),
        .D(axi_rdata[2]),
        .Q(npu_4n_rdata[2]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \axi_rdata_reg[30] 
       (.C(npu_4n_aclk),
        .CE(axi_rresp),
        .D(axi_rdata[30]),
        .Q(npu_4n_rdata[30]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \axi_rdata_reg[31] 
       (.C(npu_4n_aclk),
        .CE(axi_rresp),
        .D(axi_rdata[31]),
        .Q(npu_4n_rdata[31]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \axi_rdata_reg[3] 
       (.C(npu_4n_aclk),
        .CE(axi_rresp),
        .D(axi_rdata[3]),
        .Q(npu_4n_rdata[3]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \axi_rdata_reg[4] 
       (.C(npu_4n_aclk),
        .CE(axi_rresp),
        .D(axi_rdata[4]),
        .Q(npu_4n_rdata[4]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \axi_rdata_reg[5] 
       (.C(npu_4n_aclk),
        .CE(axi_rresp),
        .D(axi_rdata[5]),
        .Q(npu_4n_rdata[5]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \axi_rdata_reg[6] 
       (.C(npu_4n_aclk),
        .CE(axi_rresp),
        .D(axi_rdata[6]),
        .Q(npu_4n_rdata[6]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \axi_rdata_reg[7] 
       (.C(npu_4n_aclk),
        .CE(axi_rresp),
        .D(axi_rdata[7]),
        .Q(npu_4n_rdata[7]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \axi_rdata_reg[8] 
       (.C(npu_4n_aclk),
        .CE(axi_rresp),
        .D(axi_rdata[8]),
        .Q(npu_4n_rdata[8]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \axi_rdata_reg[9] 
       (.C(npu_4n_aclk),
        .CE(axi_rresp),
        .D(axi_rdata[9]),
        .Q(npu_4n_rdata[9]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    axi_rvalid_reg
       (.C(npu_4n_aclk),
        .CE(1'b1),
        .D(axi_rvalid_reg_1),
        .Q(axi_rvalid_reg_0),
        .R(1'b0));
  LUT5 #(
    .INIT(32'h888A8A8A)) 
    axi_wready_i_1
       (.I0(axi_wready_i_2_n_0),
        .I1(wr_in_prog),
        .I2(loadb120_out),
        .I3(axi_wready_reg_0),
        .I4(npu_4n_wvalid),
        .O(axi_wready_i_1_n_0));
  LUT6 #(
    .INIT(64'hA8888888A888AAAA)) 
    axi_wready_i_2
       (.I0(npu_4n_aresetn),
        .I1(axi_wready_reg_0),
        .I2(axi_bvalid_reg_0),
        .I3(npu_4n_bready),
        .I4(wr_in_prog),
        .I5(w_captured_reg_0),
        .O(axi_wready_i_2_n_0));
  FDRE #(
    .INIT(1'b0)) 
    axi_wready_reg
       (.C(npu_4n_aclk),
        .CE(1'b1),
        .D(axi_wready_i_1_n_0),
        .Q(axi_wready_reg_0),
        .R(1'b0));
  NPU_Block_Design_npu_4n_0_0_neuron \gen_neurons[0].u_neuron 
       (.B(p_7_out[7:0]),
        .DUMMY_MUX_Z(loadb[0]),
        .E(\gen_neurons[0].u_neuron_n_8 ),
        .P(\mac0/acc_reg ),
        .Q(wstrb_lat[0]),
        .RSTP(RSTM),
        .acc0(w_captured_reg_0),
        .acc0_0(\gen_neurons[3].u_neuron_n_32 ),
        .acc0_1(aw_captured_reg_0),
        .acc0_2({\awaddr_lat_reg_n_0_[5] ,\awaddr_lat_reg_n_0_[4] ,\awaddr_lat_reg_n_0_[3] ,\awaddr_lat_reg_n_0_[2] }),
        .acc0_3({\wdata_lat_reg_n_0_[7] ,\wdata_lat_reg_n_0_[6] ,\wdata_lat_reg_n_0_[5] ,\wdata_lat_reg_n_0_[4] ,\wdata_lat_reg_n_0_[3] ,\wdata_lat_reg_n_0_[2] ,\wdata_lat_reg_n_0_[1] ,\wdata_lat_reg_n_0_[0] }),
        .acc0_4(slv_reg4),
        .axi_awready_reg(axi_wready_reg_0),
        .axi_awready_reg_0(axi_awready_reg_0),
        .axi_bvalid_reg(wr_in_prog),
        .loadb120_out(loadb120_out),
        .npu_4n_aclk(npu_4n_aclk),
        .npu_4n_aresetn(npu_4n_aresetn),
        .npu_4n_awaddr(npu_4n_awaddr),
        .\npu_4n_awaddr[5] (\gen_neurons[0].u_neuron_n_12 ),
        .npu_4n_awvalid(npu_4n_awvalid),
        .npu_4n_wdata(npu_4n_wdata[7:0]),
        .npu_4n_wstrb(npu_4n_wstrb[0]),
        .npu_4n_wvalid(npu_4n_wvalid),
        .p_0_in(p_0_in[2:0]),
        .p_0_in__0(p_0_in__0),
        .wr_in_prog_reg(aw_captured),
        .\wstrb_lat_reg[0] (\gen_neurons[0].u_neuron_n_13 ));
  NPU_Block_Design_npu_4n_0_0_neuron_0 \gen_neurons[1].u_neuron 
       (.B(p_7_out[7:0]),
        .D(p_7_out[15:8]),
        .DUMMY_MUX_Z(loadb[1]),
        .E(\gen_neurons[0].u_neuron_n_8 ),
        .P(\mac0/acc_reg_0 ),
        .Q(wstrb_lat[1]),
        .RSTP(RSTM),
        .acc0(w_captured_reg_0),
        .acc0_0(\gen_neurons[3].u_neuron_n_32 ),
        .acc0_1(slv_reg5),
        .npu_4n_aclk(npu_4n_aclk),
        .npu_4n_aresetn(npu_4n_aresetn),
        .npu_4n_wdata(npu_4n_wdata[15:8]),
        .npu_4n_wstrb(npu_4n_wstrb[1]),
        .p_0_in__0(p_0_in__0),
        .\slv_reg3_reg[15] ({\wdata_lat_reg_n_0_[15] ,\wdata_lat_reg_n_0_[14] ,\wdata_lat_reg_n_0_[13] ,\wdata_lat_reg_n_0_[12] ,\wdata_lat_reg_n_0_[11] ,\wdata_lat_reg_n_0_[10] ,\wdata_lat_reg_n_0_[9] ,\wdata_lat_reg_n_0_[8] }));
  NPU_Block_Design_npu_4n_0_0_neuron_1 \gen_neurons[2].u_neuron 
       (.B(p_7_out[7:0]),
        .D(p_7_out[23:16]),
        .DUMMY_MUX_Z(loadb[2]),
        .E(\gen_neurons[0].u_neuron_n_8 ),
        .P(\mac0/acc_reg ),
        .Q(wstrb_lat[2]),
        .RSTP(RSTM),
        .acc0(\gen_neurons[2].u_neuron_n_0 ),
        .acc0_0(\gen_neurons[2].u_neuron_n_1 ),
        .acc0_1(\gen_neurons[2].u_neuron_n_2 ),
        .acc0_10(\gen_neurons[2].u_neuron_n_11 ),
        .acc0_11(\gen_neurons[2].u_neuron_n_12 ),
        .acc0_12(\gen_neurons[2].u_neuron_n_13 ),
        .acc0_13(\gen_neurons[2].u_neuron_n_14 ),
        .acc0_14(\gen_neurons[2].u_neuron_n_15 ),
        .acc0_15(\gen_neurons[2].u_neuron_n_16 ),
        .acc0_16(\gen_neurons[2].u_neuron_n_17 ),
        .acc0_17(\gen_neurons[2].u_neuron_n_18 ),
        .acc0_18(\gen_neurons[2].u_neuron_n_19 ),
        .acc0_19(\gen_neurons[2].u_neuron_n_20 ),
        .acc0_2(\gen_neurons[2].u_neuron_n_3 ),
        .acc0_20(\gen_neurons[2].u_neuron_n_21 ),
        .acc0_21(\gen_neurons[2].u_neuron_n_22 ),
        .acc0_22(\gen_neurons[2].u_neuron_n_23 ),
        .acc0_23(\gen_neurons[2].u_neuron_n_24 ),
        .acc0_24(\gen_neurons[2].u_neuron_n_25 ),
        .acc0_25(\gen_neurons[2].u_neuron_n_26 ),
        .acc0_26(\gen_neurons[2].u_neuron_n_27 ),
        .acc0_27(\gen_neurons[2].u_neuron_n_28 ),
        .acc0_28(\gen_neurons[2].u_neuron_n_29 ),
        .acc0_29(\gen_neurons[2].u_neuron_n_30 ),
        .acc0_3(\gen_neurons[2].u_neuron_n_4 ),
        .acc0_30(w_captured_reg_0),
        .acc0_31(\gen_neurons[3].u_neuron_n_32 ),
        .acc0_32(slv_reg6),
        .acc0_4(\gen_neurons[2].u_neuron_n_5 ),
        .acc0_5(\gen_neurons[2].u_neuron_n_6 ),
        .acc0_6(\gen_neurons[2].u_neuron_n_7 ),
        .acc0_7(\gen_neurons[2].u_neuron_n_8 ),
        .acc0_8(\gen_neurons[2].u_neuron_n_9 ),
        .acc0_9(\gen_neurons[2].u_neuron_n_10 ),
        .npu_4n_aclk(npu_4n_aclk),
        .npu_4n_araddr(npu_4n_araddr[1:0]),
        .npu_4n_aresetn(npu_4n_aresetn),
        .npu_4n_wdata(npu_4n_wdata[23:16]),
        .npu_4n_wstrb(npu_4n_wstrb[2]),
        .p_0_in__0(p_0_in__0),
        .\slv_reg3_reg[23] ({\wdata_lat_reg_n_0_[23] ,\wdata_lat_reg_n_0_[22] ,\wdata_lat_reg_n_0_[21] ,\wdata_lat_reg_n_0_[20] ,\wdata_lat_reg_n_0_[19] ,\wdata_lat_reg_n_0_[18] ,\wdata_lat_reg_n_0_[17] ,\wdata_lat_reg_n_0_[16] }));
  NPU_Block_Design_npu_4n_0_0_neuron_2 \gen_neurons[3].u_neuron 
       (.B(p_7_out[7:0]),
        .D(axi_rdata[30:0]),
        .DUMMY_MUX_Z(loadb[3]),
        .E(\gen_neurons[0].u_neuron_n_8 ),
        .P(\mac0/acc_reg_0 ),
        .Q(slv_reg0),
        .RSTP(RSTM),
        .acc0(wstrb_lat[3]),
        .acc0_0(w_captured_reg_0),
        .acc0_1(aw_captured),
        .acc0_2(slv_reg7),
        .\awaddr_lat_reg[4] (\gen_neurons[3].u_neuron_n_32 ),
        .\awaddr_lat_reg[5] (p_0_in[3]),
        .\axi_rdata_reg[0] (\axi_rdata[0]_i_2_n_0 ),
        .\axi_rdata_reg[0]_0 (\axi_rdata[0]_i_3_n_0 ),
        .\axi_rdata_reg[0]_1 (\gen_neurons[2].u_neuron_n_0 ),
        .\axi_rdata_reg[10] (\axi_rdata[10]_i_2_n_0 ),
        .\axi_rdata_reg[10]_0 (\axi_rdata[10]_i_3_n_0 ),
        .\axi_rdata_reg[10]_1 (\gen_neurons[2].u_neuron_n_10 ),
        .\axi_rdata_reg[11] (\axi_rdata[11]_i_2_n_0 ),
        .\axi_rdata_reg[11]_0 (\axi_rdata[11]_i_3_n_0 ),
        .\axi_rdata_reg[11]_1 (\gen_neurons[2].u_neuron_n_11 ),
        .\axi_rdata_reg[12] (\axi_rdata[12]_i_2_n_0 ),
        .\axi_rdata_reg[12]_0 (\axi_rdata[12]_i_3_n_0 ),
        .\axi_rdata_reg[12]_1 (\gen_neurons[2].u_neuron_n_12 ),
        .\axi_rdata_reg[13] (\axi_rdata[13]_i_2_n_0 ),
        .\axi_rdata_reg[13]_0 (\axi_rdata[13]_i_3_n_0 ),
        .\axi_rdata_reg[13]_1 (\gen_neurons[2].u_neuron_n_13 ),
        .\axi_rdata_reg[14] (\axi_rdata[14]_i_2_n_0 ),
        .\axi_rdata_reg[14]_0 (\axi_rdata[14]_i_3_n_0 ),
        .\axi_rdata_reg[14]_1 (\gen_neurons[2].u_neuron_n_14 ),
        .\axi_rdata_reg[15] (\axi_rdata[15]_i_2_n_0 ),
        .\axi_rdata_reg[15]_0 (\axi_rdata[15]_i_3_n_0 ),
        .\axi_rdata_reg[15]_1 (\gen_neurons[2].u_neuron_n_15 ),
        .\axi_rdata_reg[16] (\axi_rdata[16]_i_2_n_0 ),
        .\axi_rdata_reg[16]_0 (\axi_rdata[16]_i_3_n_0 ),
        .\axi_rdata_reg[16]_1 (\gen_neurons[2].u_neuron_n_16 ),
        .\axi_rdata_reg[17] (\axi_rdata[17]_i_2_n_0 ),
        .\axi_rdata_reg[17]_0 (\axi_rdata[17]_i_3_n_0 ),
        .\axi_rdata_reg[17]_1 (\gen_neurons[2].u_neuron_n_17 ),
        .\axi_rdata_reg[18] (\axi_rdata[18]_i_2_n_0 ),
        .\axi_rdata_reg[18]_0 (\axi_rdata[18]_i_3_n_0 ),
        .\axi_rdata_reg[18]_1 (\gen_neurons[2].u_neuron_n_18 ),
        .\axi_rdata_reg[19] (\axi_rdata[19]_i_2_n_0 ),
        .\axi_rdata_reg[19]_0 (\axi_rdata[19]_i_3_n_0 ),
        .\axi_rdata_reg[19]_1 (\gen_neurons[2].u_neuron_n_19 ),
        .\axi_rdata_reg[1] (\axi_rdata[1]_i_2_n_0 ),
        .\axi_rdata_reg[1]_0 (\axi_rdata[1]_i_3_n_0 ),
        .\axi_rdata_reg[1]_1 (\gen_neurons[2].u_neuron_n_1 ),
        .\axi_rdata_reg[20] (\axi_rdata[20]_i_2_n_0 ),
        .\axi_rdata_reg[20]_0 (\axi_rdata[20]_i_3_n_0 ),
        .\axi_rdata_reg[20]_1 (\gen_neurons[2].u_neuron_n_20 ),
        .\axi_rdata_reg[21] (\axi_rdata[21]_i_2_n_0 ),
        .\axi_rdata_reg[21]_0 (\axi_rdata[21]_i_3_n_0 ),
        .\axi_rdata_reg[21]_1 (\gen_neurons[2].u_neuron_n_21 ),
        .\axi_rdata_reg[22] (\axi_rdata[22]_i_2_n_0 ),
        .\axi_rdata_reg[22]_0 (\axi_rdata[22]_i_3_n_0 ),
        .\axi_rdata_reg[22]_1 (\gen_neurons[2].u_neuron_n_22 ),
        .\axi_rdata_reg[23] (\axi_rdata[23]_i_2_n_0 ),
        .\axi_rdata_reg[23]_0 (\axi_rdata[23]_i_3_n_0 ),
        .\axi_rdata_reg[23]_1 (\gen_neurons[2].u_neuron_n_23 ),
        .\axi_rdata_reg[24] (\axi_rdata[24]_i_2_n_0 ),
        .\axi_rdata_reg[24]_0 (\axi_rdata[24]_i_3_n_0 ),
        .\axi_rdata_reg[24]_1 (\gen_neurons[2].u_neuron_n_24 ),
        .\axi_rdata_reg[25] (\axi_rdata[25]_i_2_n_0 ),
        .\axi_rdata_reg[25]_0 (\axi_rdata[25]_i_3_n_0 ),
        .\axi_rdata_reg[25]_1 (\gen_neurons[2].u_neuron_n_25 ),
        .\axi_rdata_reg[26] (\axi_rdata[26]_i_2_n_0 ),
        .\axi_rdata_reg[26]_0 (\axi_rdata[26]_i_3_n_0 ),
        .\axi_rdata_reg[26]_1 (\gen_neurons[2].u_neuron_n_26 ),
        .\axi_rdata_reg[27] (\axi_rdata[27]_i_2_n_0 ),
        .\axi_rdata_reg[27]_0 (\axi_rdata[27]_i_3_n_0 ),
        .\axi_rdata_reg[27]_1 (\gen_neurons[2].u_neuron_n_27 ),
        .\axi_rdata_reg[28] (\axi_rdata[28]_i_2_n_0 ),
        .\axi_rdata_reg[28]_0 (\axi_rdata[28]_i_3_n_0 ),
        .\axi_rdata_reg[28]_1 (\gen_neurons[2].u_neuron_n_28 ),
        .\axi_rdata_reg[29] (\axi_rdata[29]_i_2_n_0 ),
        .\axi_rdata_reg[29]_0 (\axi_rdata[29]_i_3_n_0 ),
        .\axi_rdata_reg[29]_1 (\gen_neurons[2].u_neuron_n_29 ),
        .\axi_rdata_reg[2] (\axi_rdata[2]_i_2_n_0 ),
        .\axi_rdata_reg[2]_0 (\axi_rdata[2]_i_3_n_0 ),
        .\axi_rdata_reg[2]_1 (\gen_neurons[2].u_neuron_n_2 ),
        .\axi_rdata_reg[30] (\axi_rdata[30]_i_2_n_0 ),
        .\axi_rdata_reg[30]_0 (\axi_rdata[30]_i_3_n_0 ),
        .\axi_rdata_reg[30]_1 (\gen_neurons[2].u_neuron_n_30 ),
        .\axi_rdata_reg[3] (\axi_rdata[3]_i_2_n_0 ),
        .\axi_rdata_reg[3]_0 (\axi_rdata[3]_i_3_n_0 ),
        .\axi_rdata_reg[3]_1 (\gen_neurons[2].u_neuron_n_3 ),
        .\axi_rdata_reg[4] (\axi_rdata[4]_i_2_n_0 ),
        .\axi_rdata_reg[4]_0 (\axi_rdata[4]_i_3_n_0 ),
        .\axi_rdata_reg[4]_1 (\gen_neurons[2].u_neuron_n_4 ),
        .\axi_rdata_reg[5] (\axi_rdata[5]_i_2_n_0 ),
        .\axi_rdata_reg[5]_0 (\axi_rdata[5]_i_3_n_0 ),
        .\axi_rdata_reg[5]_1 (\gen_neurons[2].u_neuron_n_5 ),
        .\axi_rdata_reg[6] (\axi_rdata[6]_i_2_n_0 ),
        .\axi_rdata_reg[6]_0 (\axi_rdata[6]_i_3_n_0 ),
        .\axi_rdata_reg[6]_1 (\gen_neurons[2].u_neuron_n_6 ),
        .\axi_rdata_reg[7] (\axi_rdata[7]_i_2_n_0 ),
        .\axi_rdata_reg[7]_0 (\axi_rdata[7]_i_3_n_0 ),
        .\axi_rdata_reg[7]_1 (\gen_neurons[2].u_neuron_n_7 ),
        .\axi_rdata_reg[8] (\axi_rdata[8]_i_2_n_0 ),
        .\axi_rdata_reg[8]_0 (\axi_rdata[8]_i_3_n_0 ),
        .\axi_rdata_reg[8]_1 (\gen_neurons[2].u_neuron_n_8 ),
        .\axi_rdata_reg[9] (\axi_rdata[9]_i_2_n_0 ),
        .\axi_rdata_reg[9]_0 (\axi_rdata[9]_i_3_n_0 ),
        .\axi_rdata_reg[9]_1 (\gen_neurons[2].u_neuron_n_9 ),
        .\loadb_reg[3] (\awaddr_lat_reg_n_0_[5] ),
        .\loadb_reg[3]_0 (aw_captured_reg_0),
        .npu_4n_aclk(npu_4n_aclk),
        .npu_4n_araddr(npu_4n_araddr),
        .npu_4n_aresetn(npu_4n_aresetn),
        .npu_4n_awaddr(npu_4n_awaddr[3]),
        .npu_4n_wdata(npu_4n_wdata[31:24]),
        .npu_4n_wstrb(npu_4n_wstrb[3]),
        .p_0_in(p_0_in[2:0]),
        .p_0_in__0(p_0_in__0),
        .\slv_reg3_reg[31] ({\wdata_lat_reg_n_0_[31] ,\wdata_lat_reg_n_0_[30] ,\wdata_lat_reg_n_0_[29] ,\wdata_lat_reg_n_0_[28] ,\wdata_lat_reg_n_0_[27] ,\wdata_lat_reg_n_0_[26] ,\wdata_lat_reg_n_0_[25] ,\wdata_lat_reg_n_0_[24] }),
        .\wdata_lat_reg[31] (p_7_out[31:24]));
  (* SOFT_HLUTNM = "soft_lutpair14" *) 
  LUT5 #(
    .INIT(32'h00000047)) 
    \loadb[0]_i_1 
       (.I0(\awaddr_lat_reg_n_0_[5] ),
        .I1(aw_captured_reg_0),
        .I2(npu_4n_awaddr[3]),
        .I3(p_0_in[1]),
        .I4(p_0_in[0]),
        .O(\loadb[0]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair14" *) 
  LUT5 #(
    .INIT(32'h0000202A)) 
    \loadb[1]_i_1 
       (.I0(p_0_in[0]),
        .I1(\awaddr_lat_reg_n_0_[5] ),
        .I2(aw_captured_reg_0),
        .I3(npu_4n_awaddr[3]),
        .I4(p_0_in[1]),
        .O(\loadb[1]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair13" *) 
  LUT5 #(
    .INIT(32'h00004700)) 
    \loadb[2]_i_1 
       (.I0(\awaddr_lat_reg_n_0_[5] ),
        .I1(aw_captured_reg_0),
        .I2(npu_4n_awaddr[3]),
        .I3(p_0_in[1]),
        .I4(p_0_in[0]),
        .O(\loadb[2]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'hFF7F)) 
    \loadb[3]_i_1 
       (.I0(aw_captured),
        .I1(npu_4n_aresetn),
        .I2(p_0_in[2]),
        .I3(p_0_in[3]),
        .O(\loadb[3]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair13" *) 
  LUT5 #(
    .INIT(32'h202A0000)) 
    \loadb[3]_i_2 
       (.I0(p_0_in[0]),
        .I1(\awaddr_lat_reg_n_0_[5] ),
        .I2(aw_captured_reg_0),
        .I3(npu_4n_awaddr[3]),
        .I4(p_0_in[1]),
        .O(\loadb[3]_i_2_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \loadb_reg[0] 
       (.C(npu_4n_aclk),
        .CE(1'b1),
        .D(\loadb[0]_i_1_n_0 ),
        .Q(loadb[0]),
        .R(\loadb[3]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \loadb_reg[1] 
       (.C(npu_4n_aclk),
        .CE(1'b1),
        .D(\loadb[1]_i_1_n_0 ),
        .Q(loadb[1]),
        .R(\loadb[3]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \loadb_reg[2] 
       (.C(npu_4n_aclk),
        .CE(1'b1),
        .D(\loadb[2]_i_1_n_0 ),
        .Q(loadb[2]),
        .R(\loadb[3]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \loadb_reg[3] 
       (.C(npu_4n_aclk),
        .CE(1'b1),
        .D(\loadb[3]_i_2_n_0 ),
        .Q(loadb[3]),
        .R(\loadb[3]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h00020000)) 
    \slv_reg0[15]_i_1 
       (.I0(\gen_neurons[0].u_neuron_n_12 ),
        .I1(p_0_in[0]),
        .I2(p_0_in[1]),
        .I3(p_0_in[2]),
        .I4(p_2_in__0),
        .O(\slv_reg0[15]_i_1_n_0 ));
  LUT3 #(
    .INIT(8'hB8)) 
    \slv_reg0[15]_i_3 
       (.I0(wstrb_lat[1]),
        .I1(w_captured_reg_0),
        .I2(npu_4n_wstrb[1]),
        .O(p_2_in__0));
  LUT5 #(
    .INIT(32'h00020000)) 
    \slv_reg0[23]_i_1 
       (.I0(\gen_neurons[0].u_neuron_n_12 ),
        .I1(p_0_in[0]),
        .I2(p_0_in[1]),
        .I3(p_0_in[2]),
        .I4(p_4_in),
        .O(\slv_reg0[23]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair15" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \slv_reg0[23]_i_3 
       (.I0(wstrb_lat[2]),
        .I1(w_captured_reg_0),
        .I2(npu_4n_wstrb[2]),
        .O(p_4_in));
  LUT5 #(
    .INIT(32'h00020000)) 
    \slv_reg0[31]_i_1 
       (.I0(\gen_neurons[0].u_neuron_n_12 ),
        .I1(p_0_in[0]),
        .I2(p_0_in[1]),
        .I3(p_0_in[2]),
        .I4(p_6_in),
        .O(\slv_reg0[31]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair15" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \slv_reg0[31]_i_3 
       (.I0(wstrb_lat[3]),
        .I1(w_captured_reg_0),
        .I2(npu_4n_wstrb[3]),
        .O(p_6_in));
  LUT5 #(
    .INIT(32'h00020000)) 
    \slv_reg0[7]_i_1 
       (.I0(\gen_neurons[0].u_neuron_n_12 ),
        .I1(p_0_in[0]),
        .I2(p_0_in[1]),
        .I3(p_0_in[2]),
        .I4(\gen_neurons[0].u_neuron_n_13 ),
        .O(\slv_reg0[7]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg0_reg[0] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg0[7]_i_1_n_0 ),
        .D(p_7_out[0]),
        .Q(slv_reg0),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg0_reg[10] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg0[15]_i_1_n_0 ),
        .D(p_7_out[10]),
        .Q(slv_reg0__0[10]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg0_reg[11] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg0[15]_i_1_n_0 ),
        .D(p_7_out[11]),
        .Q(slv_reg0__0[11]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg0_reg[12] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg0[15]_i_1_n_0 ),
        .D(p_7_out[12]),
        .Q(slv_reg0__0[12]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg0_reg[13] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg0[15]_i_1_n_0 ),
        .D(p_7_out[13]),
        .Q(slv_reg0__0[13]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg0_reg[14] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg0[15]_i_1_n_0 ),
        .D(p_7_out[14]),
        .Q(slv_reg0__0[14]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg0_reg[15] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg0[15]_i_1_n_0 ),
        .D(p_7_out[15]),
        .Q(slv_reg0__0[15]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg0_reg[16] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg0[23]_i_1_n_0 ),
        .D(p_7_out[16]),
        .Q(slv_reg0__0[16]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg0_reg[17] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg0[23]_i_1_n_0 ),
        .D(p_7_out[17]),
        .Q(slv_reg0__0[17]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg0_reg[18] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg0[23]_i_1_n_0 ),
        .D(p_7_out[18]),
        .Q(slv_reg0__0[18]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg0_reg[19] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg0[23]_i_1_n_0 ),
        .D(p_7_out[19]),
        .Q(slv_reg0__0[19]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg0_reg[1] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg0[7]_i_1_n_0 ),
        .D(p_7_out[1]),
        .Q(slv_reg0__0[1]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg0_reg[20] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg0[23]_i_1_n_0 ),
        .D(p_7_out[20]),
        .Q(slv_reg0__0[20]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg0_reg[21] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg0[23]_i_1_n_0 ),
        .D(p_7_out[21]),
        .Q(slv_reg0__0[21]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg0_reg[22] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg0[23]_i_1_n_0 ),
        .D(p_7_out[22]),
        .Q(slv_reg0__0[22]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg0_reg[23] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg0[23]_i_1_n_0 ),
        .D(p_7_out[23]),
        .Q(slv_reg0__0[23]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg0_reg[24] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg0[31]_i_1_n_0 ),
        .D(p_7_out[24]),
        .Q(slv_reg0__0[24]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg0_reg[25] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg0[31]_i_1_n_0 ),
        .D(p_7_out[25]),
        .Q(slv_reg0__0[25]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg0_reg[26] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg0[31]_i_1_n_0 ),
        .D(p_7_out[26]),
        .Q(slv_reg0__0[26]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg0_reg[27] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg0[31]_i_1_n_0 ),
        .D(p_7_out[27]),
        .Q(slv_reg0__0[27]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg0_reg[28] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg0[31]_i_1_n_0 ),
        .D(p_7_out[28]),
        .Q(slv_reg0__0[28]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg0_reg[29] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg0[31]_i_1_n_0 ),
        .D(p_7_out[29]),
        .Q(slv_reg0__0[29]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg0_reg[2] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg0[7]_i_1_n_0 ),
        .D(p_7_out[2]),
        .Q(slv_reg0__0[2]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg0_reg[30] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg0[31]_i_1_n_0 ),
        .D(p_7_out[30]),
        .Q(slv_reg0__0[30]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg0_reg[31] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg0[31]_i_1_n_0 ),
        .D(p_7_out[31]),
        .Q(slv_reg0__0[31]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg0_reg[3] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg0[7]_i_1_n_0 ),
        .D(p_7_out[3]),
        .Q(slv_reg0__0[3]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg0_reg[4] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg0[7]_i_1_n_0 ),
        .D(p_7_out[4]),
        .Q(slv_reg0__0[4]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg0_reg[5] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg0[7]_i_1_n_0 ),
        .D(p_7_out[5]),
        .Q(slv_reg0__0[5]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg0_reg[6] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg0[7]_i_1_n_0 ),
        .D(p_7_out[6]),
        .Q(slv_reg0__0[6]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg0_reg[7] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg0[7]_i_1_n_0 ),
        .D(p_7_out[7]),
        .Q(slv_reg0__0[7]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg0_reg[8] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg0[15]_i_1_n_0 ),
        .D(p_7_out[8]),
        .Q(slv_reg0__0[8]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg0_reg[9] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg0[15]_i_1_n_0 ),
        .D(p_7_out[9]),
        .Q(slv_reg0__0[9]),
        .R(p_0_in__0));
  LUT5 #(
    .INIT(32'h10000000)) 
    \slv_reg1[15]_i_1 
       (.I0(p_0_in[2]),
        .I1(p_0_in[1]),
        .I2(\gen_neurons[0].u_neuron_n_12 ),
        .I3(p_0_in[0]),
        .I4(p_2_in__0),
        .O(\slv_reg1[15]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h10000000)) 
    \slv_reg1[23]_i_1 
       (.I0(p_0_in[2]),
        .I1(p_0_in[1]),
        .I2(\gen_neurons[0].u_neuron_n_12 ),
        .I3(p_0_in[0]),
        .I4(p_4_in),
        .O(\slv_reg1[23]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h10000000)) 
    \slv_reg1[31]_i_1 
       (.I0(p_0_in[2]),
        .I1(p_0_in[1]),
        .I2(\gen_neurons[0].u_neuron_n_12 ),
        .I3(p_0_in[0]),
        .I4(p_6_in),
        .O(\slv_reg1[31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg1_reg[0] 
       (.C(npu_4n_aclk),
        .CE(\gen_neurons[0].u_neuron_n_8 ),
        .D(p_7_out[0]),
        .Q(slv_reg1[0]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg1_reg[10] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg1[15]_i_1_n_0 ),
        .D(p_7_out[10]),
        .Q(slv_reg1__0[10]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg1_reg[11] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg1[15]_i_1_n_0 ),
        .D(p_7_out[11]),
        .Q(slv_reg1__0[11]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg1_reg[12] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg1[15]_i_1_n_0 ),
        .D(p_7_out[12]),
        .Q(slv_reg1__0[12]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg1_reg[13] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg1[15]_i_1_n_0 ),
        .D(p_7_out[13]),
        .Q(slv_reg1__0[13]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg1_reg[14] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg1[15]_i_1_n_0 ),
        .D(p_7_out[14]),
        .Q(slv_reg1__0[14]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg1_reg[15] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg1[15]_i_1_n_0 ),
        .D(p_7_out[15]),
        .Q(slv_reg1__0[15]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg1_reg[16] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg1[23]_i_1_n_0 ),
        .D(p_7_out[16]),
        .Q(slv_reg1__0[16]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg1_reg[17] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg1[23]_i_1_n_0 ),
        .D(p_7_out[17]),
        .Q(slv_reg1__0[17]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg1_reg[18] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg1[23]_i_1_n_0 ),
        .D(p_7_out[18]),
        .Q(slv_reg1__0[18]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg1_reg[19] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg1[23]_i_1_n_0 ),
        .D(p_7_out[19]),
        .Q(slv_reg1__0[19]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg1_reg[1] 
       (.C(npu_4n_aclk),
        .CE(\gen_neurons[0].u_neuron_n_8 ),
        .D(p_7_out[1]),
        .Q(slv_reg1[1]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg1_reg[20] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg1[23]_i_1_n_0 ),
        .D(p_7_out[20]),
        .Q(slv_reg1__0[20]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg1_reg[21] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg1[23]_i_1_n_0 ),
        .D(p_7_out[21]),
        .Q(slv_reg1__0[21]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg1_reg[22] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg1[23]_i_1_n_0 ),
        .D(p_7_out[22]),
        .Q(slv_reg1__0[22]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg1_reg[23] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg1[23]_i_1_n_0 ),
        .D(p_7_out[23]),
        .Q(slv_reg1__0[23]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg1_reg[24] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg1[31]_i_1_n_0 ),
        .D(p_7_out[24]),
        .Q(slv_reg1__0[24]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg1_reg[25] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg1[31]_i_1_n_0 ),
        .D(p_7_out[25]),
        .Q(slv_reg1__0[25]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg1_reg[26] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg1[31]_i_1_n_0 ),
        .D(p_7_out[26]),
        .Q(slv_reg1__0[26]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg1_reg[27] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg1[31]_i_1_n_0 ),
        .D(p_7_out[27]),
        .Q(slv_reg1__0[27]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg1_reg[28] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg1[31]_i_1_n_0 ),
        .D(p_7_out[28]),
        .Q(slv_reg1__0[28]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg1_reg[29] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg1[31]_i_1_n_0 ),
        .D(p_7_out[29]),
        .Q(slv_reg1__0[29]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg1_reg[2] 
       (.C(npu_4n_aclk),
        .CE(\gen_neurons[0].u_neuron_n_8 ),
        .D(p_7_out[2]),
        .Q(slv_reg1[2]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg1_reg[30] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg1[31]_i_1_n_0 ),
        .D(p_7_out[30]),
        .Q(slv_reg1__0[30]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg1_reg[31] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg1[31]_i_1_n_0 ),
        .D(p_7_out[31]),
        .Q(slv_reg1__0[31]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg1_reg[3] 
       (.C(npu_4n_aclk),
        .CE(\gen_neurons[0].u_neuron_n_8 ),
        .D(p_7_out[3]),
        .Q(slv_reg1[3]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg1_reg[4] 
       (.C(npu_4n_aclk),
        .CE(\gen_neurons[0].u_neuron_n_8 ),
        .D(p_7_out[4]),
        .Q(slv_reg1[4]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg1_reg[5] 
       (.C(npu_4n_aclk),
        .CE(\gen_neurons[0].u_neuron_n_8 ),
        .D(p_7_out[5]),
        .Q(slv_reg1[5]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg1_reg[6] 
       (.C(npu_4n_aclk),
        .CE(\gen_neurons[0].u_neuron_n_8 ),
        .D(p_7_out[6]),
        .Q(slv_reg1[6]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg1_reg[7] 
       (.C(npu_4n_aclk),
        .CE(\gen_neurons[0].u_neuron_n_8 ),
        .D(p_7_out[7]),
        .Q(slv_reg1[7]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg1_reg[8] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg1[15]_i_1_n_0 ),
        .D(p_7_out[8]),
        .Q(slv_reg1__0[8]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg1_reg[9] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg1[15]_i_1_n_0 ),
        .D(p_7_out[9]),
        .Q(slv_reg1__0[9]),
        .R(p_0_in__0));
  LUT4 #(
    .INIT(16'hA808)) 
    \slv_reg2[15]_i_1 
       (.I0(\gen_neurons[3].u_neuron_n_32 ),
        .I1(npu_4n_wstrb[1]),
        .I2(w_captured_reg_0),
        .I3(wstrb_lat[1]),
        .O(\slv_reg2[15]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'hA808)) 
    \slv_reg2[23]_i_1 
       (.I0(\gen_neurons[3].u_neuron_n_32 ),
        .I1(npu_4n_wstrb[2]),
        .I2(w_captured_reg_0),
        .I3(wstrb_lat[2]),
        .O(\slv_reg2[23]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'hA808)) 
    \slv_reg2[31]_i_1 
       (.I0(\gen_neurons[3].u_neuron_n_32 ),
        .I1(npu_4n_wstrb[3]),
        .I2(w_captured_reg_0),
        .I3(wstrb_lat[3]),
        .O(\slv_reg2[31]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'hA808)) 
    \slv_reg2[7]_i_1 
       (.I0(\gen_neurons[3].u_neuron_n_32 ),
        .I1(npu_4n_wstrb[0]),
        .I2(w_captured_reg_0),
        .I3(wstrb_lat[0]),
        .O(\slv_reg2[7]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg2_reg[0] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg2[7]_i_1_n_0 ),
        .D(p_7_out[0]),
        .Q(slv_reg2[0]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg2_reg[10] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg2[15]_i_1_n_0 ),
        .D(p_7_out[10]),
        .Q(slv_reg2[10]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg2_reg[11] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg2[15]_i_1_n_0 ),
        .D(p_7_out[11]),
        .Q(slv_reg2[11]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg2_reg[12] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg2[15]_i_1_n_0 ),
        .D(p_7_out[12]),
        .Q(slv_reg2[12]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg2_reg[13] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg2[15]_i_1_n_0 ),
        .D(p_7_out[13]),
        .Q(slv_reg2[13]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg2_reg[14] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg2[15]_i_1_n_0 ),
        .D(p_7_out[14]),
        .Q(slv_reg2[14]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg2_reg[15] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg2[15]_i_1_n_0 ),
        .D(p_7_out[15]),
        .Q(slv_reg2[15]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg2_reg[16] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg2[23]_i_1_n_0 ),
        .D(p_7_out[16]),
        .Q(slv_reg2[16]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg2_reg[17] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg2[23]_i_1_n_0 ),
        .D(p_7_out[17]),
        .Q(slv_reg2[17]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg2_reg[18] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg2[23]_i_1_n_0 ),
        .D(p_7_out[18]),
        .Q(slv_reg2[18]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg2_reg[19] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg2[23]_i_1_n_0 ),
        .D(p_7_out[19]),
        .Q(slv_reg2[19]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg2_reg[1] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg2[7]_i_1_n_0 ),
        .D(p_7_out[1]),
        .Q(slv_reg2[1]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg2_reg[20] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg2[23]_i_1_n_0 ),
        .D(p_7_out[20]),
        .Q(slv_reg2[20]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg2_reg[21] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg2[23]_i_1_n_0 ),
        .D(p_7_out[21]),
        .Q(slv_reg2[21]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg2_reg[22] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg2[23]_i_1_n_0 ),
        .D(p_7_out[22]),
        .Q(slv_reg2[22]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg2_reg[23] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg2[23]_i_1_n_0 ),
        .D(p_7_out[23]),
        .Q(slv_reg2[23]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg2_reg[24] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg2[31]_i_1_n_0 ),
        .D(p_7_out[24]),
        .Q(slv_reg2[24]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg2_reg[25] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg2[31]_i_1_n_0 ),
        .D(p_7_out[25]),
        .Q(slv_reg2[25]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg2_reg[26] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg2[31]_i_1_n_0 ),
        .D(p_7_out[26]),
        .Q(slv_reg2[26]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg2_reg[27] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg2[31]_i_1_n_0 ),
        .D(p_7_out[27]),
        .Q(slv_reg2[27]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg2_reg[28] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg2[31]_i_1_n_0 ),
        .D(p_7_out[28]),
        .Q(slv_reg2[28]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg2_reg[29] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg2[31]_i_1_n_0 ),
        .D(p_7_out[29]),
        .Q(slv_reg2[29]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg2_reg[2] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg2[7]_i_1_n_0 ),
        .D(p_7_out[2]),
        .Q(slv_reg2[2]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg2_reg[30] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg2[31]_i_1_n_0 ),
        .D(p_7_out[30]),
        .Q(slv_reg2[30]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg2_reg[31] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg2[31]_i_1_n_0 ),
        .D(p_7_out[31]),
        .Q(slv_reg2[31]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg2_reg[3] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg2[7]_i_1_n_0 ),
        .D(p_7_out[3]),
        .Q(slv_reg2[3]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg2_reg[4] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg2[7]_i_1_n_0 ),
        .D(p_7_out[4]),
        .Q(slv_reg2[4]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg2_reg[5] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg2[7]_i_1_n_0 ),
        .D(p_7_out[5]),
        .Q(slv_reg2[5]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg2_reg[6] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg2[7]_i_1_n_0 ),
        .D(p_7_out[6]),
        .Q(slv_reg2[6]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg2_reg[7] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg2[7]_i_1_n_0 ),
        .D(p_7_out[7]),
        .Q(slv_reg2[7]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg2_reg[8] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg2[15]_i_1_n_0 ),
        .D(p_7_out[8]),
        .Q(slv_reg2[8]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg2_reg[9] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg2[15]_i_1_n_0 ),
        .D(p_7_out[9]),
        .Q(slv_reg2[9]),
        .R(p_0_in__0));
  LUT5 #(
    .INIT(32'h40000000)) 
    \slv_reg3[15]_i_1 
       (.I0(p_0_in[2]),
        .I1(p_0_in[1]),
        .I2(\gen_neurons[0].u_neuron_n_12 ),
        .I3(p_0_in[0]),
        .I4(p_2_in__0),
        .O(\slv_reg3[15]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h40000000)) 
    \slv_reg3[23]_i_1 
       (.I0(p_0_in[2]),
        .I1(p_0_in[1]),
        .I2(\gen_neurons[0].u_neuron_n_12 ),
        .I3(p_0_in[0]),
        .I4(p_4_in),
        .O(\slv_reg3[23]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h40000000)) 
    \slv_reg3[31]_i_1 
       (.I0(p_0_in[2]),
        .I1(p_0_in[1]),
        .I2(\gen_neurons[0].u_neuron_n_12 ),
        .I3(p_0_in[0]),
        .I4(p_6_in),
        .O(\slv_reg3[31]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h40000000)) 
    \slv_reg3[7]_i_1 
       (.I0(p_0_in[2]),
        .I1(p_0_in[1]),
        .I2(\gen_neurons[0].u_neuron_n_12 ),
        .I3(p_0_in[0]),
        .I4(\gen_neurons[0].u_neuron_n_13 ),
        .O(\slv_reg3[7]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg3_reg[0] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg3[7]_i_1_n_0 ),
        .D(p_7_out[0]),
        .Q(slv_reg3[0]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg3_reg[10] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg3[15]_i_1_n_0 ),
        .D(p_7_out[10]),
        .Q(slv_reg3[10]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg3_reg[11] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg3[15]_i_1_n_0 ),
        .D(p_7_out[11]),
        .Q(slv_reg3[11]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg3_reg[12] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg3[15]_i_1_n_0 ),
        .D(p_7_out[12]),
        .Q(slv_reg3[12]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg3_reg[13] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg3[15]_i_1_n_0 ),
        .D(p_7_out[13]),
        .Q(slv_reg3[13]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg3_reg[14] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg3[15]_i_1_n_0 ),
        .D(p_7_out[14]),
        .Q(slv_reg3[14]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg3_reg[15] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg3[15]_i_1_n_0 ),
        .D(p_7_out[15]),
        .Q(slv_reg3[15]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg3_reg[16] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg3[23]_i_1_n_0 ),
        .D(p_7_out[16]),
        .Q(slv_reg3[16]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg3_reg[17] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg3[23]_i_1_n_0 ),
        .D(p_7_out[17]),
        .Q(slv_reg3[17]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg3_reg[18] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg3[23]_i_1_n_0 ),
        .D(p_7_out[18]),
        .Q(slv_reg3[18]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg3_reg[19] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg3[23]_i_1_n_0 ),
        .D(p_7_out[19]),
        .Q(slv_reg3[19]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg3_reg[1] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg3[7]_i_1_n_0 ),
        .D(p_7_out[1]),
        .Q(slv_reg3[1]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg3_reg[20] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg3[23]_i_1_n_0 ),
        .D(p_7_out[20]),
        .Q(slv_reg3[20]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg3_reg[21] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg3[23]_i_1_n_0 ),
        .D(p_7_out[21]),
        .Q(slv_reg3[21]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg3_reg[22] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg3[23]_i_1_n_0 ),
        .D(p_7_out[22]),
        .Q(slv_reg3[22]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg3_reg[23] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg3[23]_i_1_n_0 ),
        .D(p_7_out[23]),
        .Q(slv_reg3[23]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg3_reg[24] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg3[31]_i_1_n_0 ),
        .D(p_7_out[24]),
        .Q(slv_reg3[24]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg3_reg[25] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg3[31]_i_1_n_0 ),
        .D(p_7_out[25]),
        .Q(slv_reg3[25]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg3_reg[26] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg3[31]_i_1_n_0 ),
        .D(p_7_out[26]),
        .Q(slv_reg3[26]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg3_reg[27] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg3[31]_i_1_n_0 ),
        .D(p_7_out[27]),
        .Q(slv_reg3[27]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg3_reg[28] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg3[31]_i_1_n_0 ),
        .D(p_7_out[28]),
        .Q(slv_reg3[28]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg3_reg[29] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg3[31]_i_1_n_0 ),
        .D(p_7_out[29]),
        .Q(slv_reg3[29]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg3_reg[2] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg3[7]_i_1_n_0 ),
        .D(p_7_out[2]),
        .Q(slv_reg3[2]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg3_reg[30] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg3[31]_i_1_n_0 ),
        .D(p_7_out[30]),
        .Q(slv_reg3[30]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg3_reg[31] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg3[31]_i_1_n_0 ),
        .D(p_7_out[31]),
        .Q(slv_reg3[31]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg3_reg[3] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg3[7]_i_1_n_0 ),
        .D(p_7_out[3]),
        .Q(slv_reg3[3]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg3_reg[4] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg3[7]_i_1_n_0 ),
        .D(p_7_out[4]),
        .Q(slv_reg3[4]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg3_reg[5] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg3[7]_i_1_n_0 ),
        .D(p_7_out[5]),
        .Q(slv_reg3[5]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg3_reg[6] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg3[7]_i_1_n_0 ),
        .D(p_7_out[6]),
        .Q(slv_reg3[6]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg3_reg[7] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg3[7]_i_1_n_0 ),
        .D(p_7_out[7]),
        .Q(slv_reg3[7]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg3_reg[8] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg3[15]_i_1_n_0 ),
        .D(p_7_out[8]),
        .Q(slv_reg3[8]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg3_reg[9] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg3[15]_i_1_n_0 ),
        .D(p_7_out[9]),
        .Q(slv_reg3[9]),
        .R(p_0_in__0));
  LUT6 #(
    .INIT(64'h001D000000000000)) 
    \slv_reg4[15]_i_1 
       (.I0(npu_4n_awaddr[1]),
        .I1(aw_captured_reg_0),
        .I2(\awaddr_lat_reg_n_0_[3] ),
        .I3(p_0_in[0]),
        .I4(\slv_reg4[31]_i_2_n_0 ),
        .I5(p_2_in__0),
        .O(\slv_reg4[15]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h001D000000000000)) 
    \slv_reg4[23]_i_1 
       (.I0(npu_4n_awaddr[1]),
        .I1(aw_captured_reg_0),
        .I2(\awaddr_lat_reg_n_0_[3] ),
        .I3(p_0_in[0]),
        .I4(\slv_reg4[31]_i_2_n_0 ),
        .I5(p_4_in),
        .O(\slv_reg4[23]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h001D000000000000)) 
    \slv_reg4[31]_i_1 
       (.I0(npu_4n_awaddr[1]),
        .I1(aw_captured_reg_0),
        .I2(\awaddr_lat_reg_n_0_[3] ),
        .I3(p_0_in[0]),
        .I4(\slv_reg4[31]_i_2_n_0 ),
        .I5(p_6_in),
        .O(\slv_reg4[31]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h5050300000003000)) 
    \slv_reg4[31]_i_2 
       (.I0(\awaddr_lat_reg_n_0_[5] ),
        .I1(npu_4n_awaddr[3]),
        .I2(aw_captured),
        .I3(npu_4n_awaddr[2]),
        .I4(aw_captured_reg_0),
        .I5(\awaddr_lat_reg_n_0_[4] ),
        .O(\slv_reg4[31]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h001D000000000000)) 
    \slv_reg4[7]_i_1 
       (.I0(npu_4n_awaddr[1]),
        .I1(aw_captured_reg_0),
        .I2(\awaddr_lat_reg_n_0_[3] ),
        .I3(p_0_in[0]),
        .I4(\slv_reg4[31]_i_2_n_0 ),
        .I5(\gen_neurons[0].u_neuron_n_13 ),
        .O(\slv_reg4[7]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg4_reg[0] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg4[7]_i_1_n_0 ),
        .D(p_7_out[0]),
        .Q(slv_reg4[0]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg4_reg[10] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg4[15]_i_1_n_0 ),
        .D(p_7_out[10]),
        .Q(slv_reg4[10]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg4_reg[11] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg4[15]_i_1_n_0 ),
        .D(p_7_out[11]),
        .Q(slv_reg4[11]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg4_reg[12] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg4[15]_i_1_n_0 ),
        .D(p_7_out[12]),
        .Q(slv_reg4[12]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg4_reg[13] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg4[15]_i_1_n_0 ),
        .D(p_7_out[13]),
        .Q(slv_reg4[13]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg4_reg[14] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg4[15]_i_1_n_0 ),
        .D(p_7_out[14]),
        .Q(slv_reg4[14]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg4_reg[15] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg4[15]_i_1_n_0 ),
        .D(p_7_out[15]),
        .Q(slv_reg4[15]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg4_reg[16] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg4[23]_i_1_n_0 ),
        .D(p_7_out[16]),
        .Q(slv_reg4[16]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg4_reg[17] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg4[23]_i_1_n_0 ),
        .D(p_7_out[17]),
        .Q(slv_reg4[17]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg4_reg[18] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg4[23]_i_1_n_0 ),
        .D(p_7_out[18]),
        .Q(slv_reg4[18]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg4_reg[19] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg4[23]_i_1_n_0 ),
        .D(p_7_out[19]),
        .Q(slv_reg4[19]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg4_reg[1] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg4[7]_i_1_n_0 ),
        .D(p_7_out[1]),
        .Q(slv_reg4[1]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg4_reg[20] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg4[23]_i_1_n_0 ),
        .D(p_7_out[20]),
        .Q(slv_reg4[20]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg4_reg[21] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg4[23]_i_1_n_0 ),
        .D(p_7_out[21]),
        .Q(slv_reg4[21]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg4_reg[22] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg4[23]_i_1_n_0 ),
        .D(p_7_out[22]),
        .Q(slv_reg4[22]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg4_reg[23] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg4[23]_i_1_n_0 ),
        .D(p_7_out[23]),
        .Q(slv_reg4[23]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg4_reg[24] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg4[31]_i_1_n_0 ),
        .D(p_7_out[24]),
        .Q(slv_reg4[24]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg4_reg[25] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg4[31]_i_1_n_0 ),
        .D(p_7_out[25]),
        .Q(slv_reg4[25]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg4_reg[26] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg4[31]_i_1_n_0 ),
        .D(p_7_out[26]),
        .Q(slv_reg4[26]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg4_reg[27] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg4[31]_i_1_n_0 ),
        .D(p_7_out[27]),
        .Q(slv_reg4[27]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg4_reg[28] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg4[31]_i_1_n_0 ),
        .D(p_7_out[28]),
        .Q(slv_reg4[28]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg4_reg[29] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg4[31]_i_1_n_0 ),
        .D(p_7_out[29]),
        .Q(slv_reg4[29]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg4_reg[2] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg4[7]_i_1_n_0 ),
        .D(p_7_out[2]),
        .Q(slv_reg4[2]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg4_reg[30] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg4[31]_i_1_n_0 ),
        .D(p_7_out[30]),
        .Q(slv_reg4[30]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg4_reg[31] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg4[31]_i_1_n_0 ),
        .D(p_7_out[31]),
        .Q(slv_reg4[31]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg4_reg[3] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg4[7]_i_1_n_0 ),
        .D(p_7_out[3]),
        .Q(slv_reg4[3]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg4_reg[4] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg4[7]_i_1_n_0 ),
        .D(p_7_out[4]),
        .Q(slv_reg4[4]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg4_reg[5] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg4[7]_i_1_n_0 ),
        .D(p_7_out[5]),
        .Q(slv_reg4[5]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg4_reg[6] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg4[7]_i_1_n_0 ),
        .D(p_7_out[6]),
        .Q(slv_reg4[6]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg4_reg[7] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg4[7]_i_1_n_0 ),
        .D(p_7_out[7]),
        .Q(slv_reg4[7]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg4_reg[8] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg4[15]_i_1_n_0 ),
        .D(p_7_out[8]),
        .Q(slv_reg4[8]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg4_reg[9] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg4[15]_i_1_n_0 ),
        .D(p_7_out[9]),
        .Q(slv_reg4[9]),
        .R(p_0_in__0));
  LUT5 #(
    .INIT(32'h00800000)) 
    \slv_reg5[15]_i_1 
       (.I0(\gen_neurons[0].u_neuron_n_12 ),
        .I1(p_0_in[2]),
        .I2(p_0_in[0]),
        .I3(p_0_in[1]),
        .I4(p_2_in__0),
        .O(\slv_reg5[15]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h00800000)) 
    \slv_reg5[23]_i_1 
       (.I0(\gen_neurons[0].u_neuron_n_12 ),
        .I1(p_0_in[2]),
        .I2(p_0_in[0]),
        .I3(p_0_in[1]),
        .I4(p_4_in),
        .O(\slv_reg5[23]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h00800000)) 
    \slv_reg5[31]_i_1 
       (.I0(\gen_neurons[0].u_neuron_n_12 ),
        .I1(p_0_in[2]),
        .I2(p_0_in[0]),
        .I3(p_0_in[1]),
        .I4(p_6_in),
        .O(\slv_reg5[31]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h00800000)) 
    \slv_reg5[7]_i_1 
       (.I0(\gen_neurons[0].u_neuron_n_12 ),
        .I1(p_0_in[2]),
        .I2(p_0_in[0]),
        .I3(p_0_in[1]),
        .I4(\gen_neurons[0].u_neuron_n_13 ),
        .O(\slv_reg5[7]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg5_reg[0] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg5[7]_i_1_n_0 ),
        .D(p_7_out[0]),
        .Q(slv_reg5[0]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg5_reg[10] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg5[15]_i_1_n_0 ),
        .D(p_7_out[10]),
        .Q(slv_reg5[10]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg5_reg[11] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg5[15]_i_1_n_0 ),
        .D(p_7_out[11]),
        .Q(slv_reg5[11]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg5_reg[12] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg5[15]_i_1_n_0 ),
        .D(p_7_out[12]),
        .Q(slv_reg5[12]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg5_reg[13] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg5[15]_i_1_n_0 ),
        .D(p_7_out[13]),
        .Q(slv_reg5[13]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg5_reg[14] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg5[15]_i_1_n_0 ),
        .D(p_7_out[14]),
        .Q(slv_reg5[14]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg5_reg[15] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg5[15]_i_1_n_0 ),
        .D(p_7_out[15]),
        .Q(slv_reg5[15]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg5_reg[16] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg5[23]_i_1_n_0 ),
        .D(p_7_out[16]),
        .Q(slv_reg5[16]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg5_reg[17] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg5[23]_i_1_n_0 ),
        .D(p_7_out[17]),
        .Q(slv_reg5[17]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg5_reg[18] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg5[23]_i_1_n_0 ),
        .D(p_7_out[18]),
        .Q(slv_reg5[18]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg5_reg[19] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg5[23]_i_1_n_0 ),
        .D(p_7_out[19]),
        .Q(slv_reg5[19]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg5_reg[1] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg5[7]_i_1_n_0 ),
        .D(p_7_out[1]),
        .Q(slv_reg5[1]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg5_reg[20] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg5[23]_i_1_n_0 ),
        .D(p_7_out[20]),
        .Q(slv_reg5[20]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg5_reg[21] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg5[23]_i_1_n_0 ),
        .D(p_7_out[21]),
        .Q(slv_reg5[21]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg5_reg[22] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg5[23]_i_1_n_0 ),
        .D(p_7_out[22]),
        .Q(slv_reg5[22]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg5_reg[23] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg5[23]_i_1_n_0 ),
        .D(p_7_out[23]),
        .Q(slv_reg5[23]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg5_reg[24] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg5[31]_i_1_n_0 ),
        .D(p_7_out[24]),
        .Q(slv_reg5[24]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg5_reg[25] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg5[31]_i_1_n_0 ),
        .D(p_7_out[25]),
        .Q(slv_reg5[25]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg5_reg[26] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg5[31]_i_1_n_0 ),
        .D(p_7_out[26]),
        .Q(slv_reg5[26]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg5_reg[27] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg5[31]_i_1_n_0 ),
        .D(p_7_out[27]),
        .Q(slv_reg5[27]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg5_reg[28] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg5[31]_i_1_n_0 ),
        .D(p_7_out[28]),
        .Q(slv_reg5[28]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg5_reg[29] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg5[31]_i_1_n_0 ),
        .D(p_7_out[29]),
        .Q(slv_reg5[29]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg5_reg[2] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg5[7]_i_1_n_0 ),
        .D(p_7_out[2]),
        .Q(slv_reg5[2]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg5_reg[30] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg5[31]_i_1_n_0 ),
        .D(p_7_out[30]),
        .Q(slv_reg5[30]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg5_reg[31] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg5[31]_i_1_n_0 ),
        .D(p_7_out[31]),
        .Q(slv_reg5[31]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg5_reg[3] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg5[7]_i_1_n_0 ),
        .D(p_7_out[3]),
        .Q(slv_reg5[3]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg5_reg[4] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg5[7]_i_1_n_0 ),
        .D(p_7_out[4]),
        .Q(slv_reg5[4]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg5_reg[5] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg5[7]_i_1_n_0 ),
        .D(p_7_out[5]),
        .Q(slv_reg5[5]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg5_reg[6] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg5[7]_i_1_n_0 ),
        .D(p_7_out[6]),
        .Q(slv_reg5[6]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg5_reg[7] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg5[7]_i_1_n_0 ),
        .D(p_7_out[7]),
        .Q(slv_reg5[7]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg5_reg[8] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg5[15]_i_1_n_0 ),
        .D(p_7_out[8]),
        .Q(slv_reg5[8]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg5_reg[9] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg5[15]_i_1_n_0 ),
        .D(p_7_out[9]),
        .Q(slv_reg5[9]),
        .R(p_0_in__0));
  LUT6 #(
    .INIT(64'h4040400000004000)) 
    \slv_reg6[15]_i_1 
       (.I0(\slv_reg6[31]_i_2_n_0 ),
        .I1(\gen_neurons[0].u_neuron_n_12 ),
        .I2(p_0_in[2]),
        .I3(npu_4n_wstrb[1]),
        .I4(w_captured_reg_0),
        .I5(wstrb_lat[1]),
        .O(\slv_reg6[15]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h4040400000004000)) 
    \slv_reg6[23]_i_1 
       (.I0(\slv_reg6[31]_i_2_n_0 ),
        .I1(\gen_neurons[0].u_neuron_n_12 ),
        .I2(p_0_in[2]),
        .I3(npu_4n_wstrb[2]),
        .I4(w_captured_reg_0),
        .I5(wstrb_lat[2]),
        .O(\slv_reg6[23]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h4040400000004000)) 
    \slv_reg6[31]_i_1 
       (.I0(\slv_reg6[31]_i_2_n_0 ),
        .I1(\gen_neurons[0].u_neuron_n_12 ),
        .I2(p_0_in[2]),
        .I3(npu_4n_wstrb[3]),
        .I4(w_captured_reg_0),
        .I5(wstrb_lat[3]),
        .O(\slv_reg6[31]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hCCAFFFAF)) 
    \slv_reg6[31]_i_2 
       (.I0(npu_4n_awaddr[0]),
        .I1(\awaddr_lat_reg_n_0_[2] ),
        .I2(npu_4n_awaddr[1]),
        .I3(aw_captured_reg_0),
        .I4(\awaddr_lat_reg_n_0_[3] ),
        .O(\slv_reg6[31]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h4040400000004000)) 
    \slv_reg6[7]_i_1 
       (.I0(\slv_reg6[31]_i_2_n_0 ),
        .I1(\gen_neurons[0].u_neuron_n_12 ),
        .I2(p_0_in[2]),
        .I3(npu_4n_wstrb[0]),
        .I4(w_captured_reg_0),
        .I5(wstrb_lat[0]),
        .O(\slv_reg6[7]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg6_reg[0] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg6[7]_i_1_n_0 ),
        .D(p_7_out[0]),
        .Q(slv_reg6[0]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg6_reg[10] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg6[15]_i_1_n_0 ),
        .D(p_7_out[10]),
        .Q(slv_reg6[10]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg6_reg[11] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg6[15]_i_1_n_0 ),
        .D(p_7_out[11]),
        .Q(slv_reg6[11]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg6_reg[12] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg6[15]_i_1_n_0 ),
        .D(p_7_out[12]),
        .Q(slv_reg6[12]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg6_reg[13] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg6[15]_i_1_n_0 ),
        .D(p_7_out[13]),
        .Q(slv_reg6[13]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg6_reg[14] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg6[15]_i_1_n_0 ),
        .D(p_7_out[14]),
        .Q(slv_reg6[14]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg6_reg[15] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg6[15]_i_1_n_0 ),
        .D(p_7_out[15]),
        .Q(slv_reg6[15]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg6_reg[16] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg6[23]_i_1_n_0 ),
        .D(p_7_out[16]),
        .Q(slv_reg6[16]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg6_reg[17] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg6[23]_i_1_n_0 ),
        .D(p_7_out[17]),
        .Q(slv_reg6[17]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg6_reg[18] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg6[23]_i_1_n_0 ),
        .D(p_7_out[18]),
        .Q(slv_reg6[18]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg6_reg[19] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg6[23]_i_1_n_0 ),
        .D(p_7_out[19]),
        .Q(slv_reg6[19]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg6_reg[1] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg6[7]_i_1_n_0 ),
        .D(p_7_out[1]),
        .Q(slv_reg6[1]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg6_reg[20] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg6[23]_i_1_n_0 ),
        .D(p_7_out[20]),
        .Q(slv_reg6[20]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg6_reg[21] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg6[23]_i_1_n_0 ),
        .D(p_7_out[21]),
        .Q(slv_reg6[21]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg6_reg[22] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg6[23]_i_1_n_0 ),
        .D(p_7_out[22]),
        .Q(slv_reg6[22]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg6_reg[23] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg6[23]_i_1_n_0 ),
        .D(p_7_out[23]),
        .Q(slv_reg6[23]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg6_reg[24] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg6[31]_i_1_n_0 ),
        .D(p_7_out[24]),
        .Q(slv_reg6[24]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg6_reg[25] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg6[31]_i_1_n_0 ),
        .D(p_7_out[25]),
        .Q(slv_reg6[25]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg6_reg[26] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg6[31]_i_1_n_0 ),
        .D(p_7_out[26]),
        .Q(slv_reg6[26]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg6_reg[27] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg6[31]_i_1_n_0 ),
        .D(p_7_out[27]),
        .Q(slv_reg6[27]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg6_reg[28] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg6[31]_i_1_n_0 ),
        .D(p_7_out[28]),
        .Q(slv_reg6[28]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg6_reg[29] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg6[31]_i_1_n_0 ),
        .D(p_7_out[29]),
        .Q(slv_reg6[29]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg6_reg[2] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg6[7]_i_1_n_0 ),
        .D(p_7_out[2]),
        .Q(slv_reg6[2]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg6_reg[30] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg6[31]_i_1_n_0 ),
        .D(p_7_out[30]),
        .Q(slv_reg6[30]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg6_reg[31] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg6[31]_i_1_n_0 ),
        .D(p_7_out[31]),
        .Q(slv_reg6[31]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg6_reg[3] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg6[7]_i_1_n_0 ),
        .D(p_7_out[3]),
        .Q(slv_reg6[3]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg6_reg[4] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg6[7]_i_1_n_0 ),
        .D(p_7_out[4]),
        .Q(slv_reg6[4]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg6_reg[5] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg6[7]_i_1_n_0 ),
        .D(p_7_out[5]),
        .Q(slv_reg6[5]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg6_reg[6] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg6[7]_i_1_n_0 ),
        .D(p_7_out[6]),
        .Q(slv_reg6[6]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg6_reg[7] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg6[7]_i_1_n_0 ),
        .D(p_7_out[7]),
        .Q(slv_reg6[7]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg6_reg[8] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg6[15]_i_1_n_0 ),
        .D(p_7_out[8]),
        .Q(slv_reg6[8]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg6_reg[9] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg6[15]_i_1_n_0 ),
        .D(p_7_out[9]),
        .Q(slv_reg6[9]),
        .R(p_0_in__0));
  LUT6 #(
    .INIT(64'hE200000000000000)) 
    \slv_reg7[15]_i_1 
       (.I0(npu_4n_awaddr[1]),
        .I1(aw_captured_reg_0),
        .I2(\awaddr_lat_reg_n_0_[3] ),
        .I3(p_0_in[0]),
        .I4(\slv_reg4[31]_i_2_n_0 ),
        .I5(p_2_in__0),
        .O(\slv_reg7[15]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hE200000000000000)) 
    \slv_reg7[23]_i_1 
       (.I0(npu_4n_awaddr[1]),
        .I1(aw_captured_reg_0),
        .I2(\awaddr_lat_reg_n_0_[3] ),
        .I3(p_0_in[0]),
        .I4(\slv_reg4[31]_i_2_n_0 ),
        .I5(p_4_in),
        .O(\slv_reg7[23]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hE200000000000000)) 
    \slv_reg7[31]_i_1 
       (.I0(npu_4n_awaddr[1]),
        .I1(aw_captured_reg_0),
        .I2(\awaddr_lat_reg_n_0_[3] ),
        .I3(p_0_in[0]),
        .I4(\slv_reg4[31]_i_2_n_0 ),
        .I5(p_6_in),
        .O(\slv_reg7[31]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hE200000000000000)) 
    \slv_reg7[7]_i_1 
       (.I0(npu_4n_awaddr[1]),
        .I1(aw_captured_reg_0),
        .I2(\awaddr_lat_reg_n_0_[3] ),
        .I3(p_0_in[0]),
        .I4(\slv_reg4[31]_i_2_n_0 ),
        .I5(\gen_neurons[0].u_neuron_n_13 ),
        .O(\slv_reg7[7]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg7_reg[0] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg7[7]_i_1_n_0 ),
        .D(p_7_out[0]),
        .Q(slv_reg7[0]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg7_reg[10] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg7[15]_i_1_n_0 ),
        .D(p_7_out[10]),
        .Q(slv_reg7[10]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg7_reg[11] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg7[15]_i_1_n_0 ),
        .D(p_7_out[11]),
        .Q(slv_reg7[11]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg7_reg[12] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg7[15]_i_1_n_0 ),
        .D(p_7_out[12]),
        .Q(slv_reg7[12]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg7_reg[13] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg7[15]_i_1_n_0 ),
        .D(p_7_out[13]),
        .Q(slv_reg7[13]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg7_reg[14] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg7[15]_i_1_n_0 ),
        .D(p_7_out[14]),
        .Q(slv_reg7[14]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg7_reg[15] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg7[15]_i_1_n_0 ),
        .D(p_7_out[15]),
        .Q(slv_reg7[15]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg7_reg[16] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg7[23]_i_1_n_0 ),
        .D(p_7_out[16]),
        .Q(slv_reg7[16]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg7_reg[17] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg7[23]_i_1_n_0 ),
        .D(p_7_out[17]),
        .Q(slv_reg7[17]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg7_reg[18] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg7[23]_i_1_n_0 ),
        .D(p_7_out[18]),
        .Q(slv_reg7[18]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg7_reg[19] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg7[23]_i_1_n_0 ),
        .D(p_7_out[19]),
        .Q(slv_reg7[19]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg7_reg[1] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg7[7]_i_1_n_0 ),
        .D(p_7_out[1]),
        .Q(slv_reg7[1]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg7_reg[20] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg7[23]_i_1_n_0 ),
        .D(p_7_out[20]),
        .Q(slv_reg7[20]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg7_reg[21] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg7[23]_i_1_n_0 ),
        .D(p_7_out[21]),
        .Q(slv_reg7[21]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg7_reg[22] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg7[23]_i_1_n_0 ),
        .D(p_7_out[22]),
        .Q(slv_reg7[22]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg7_reg[23] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg7[23]_i_1_n_0 ),
        .D(p_7_out[23]),
        .Q(slv_reg7[23]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg7_reg[24] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg7[31]_i_1_n_0 ),
        .D(p_7_out[24]),
        .Q(slv_reg7[24]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg7_reg[25] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg7[31]_i_1_n_0 ),
        .D(p_7_out[25]),
        .Q(slv_reg7[25]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg7_reg[26] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg7[31]_i_1_n_0 ),
        .D(p_7_out[26]),
        .Q(slv_reg7[26]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg7_reg[27] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg7[31]_i_1_n_0 ),
        .D(p_7_out[27]),
        .Q(slv_reg7[27]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg7_reg[28] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg7[31]_i_1_n_0 ),
        .D(p_7_out[28]),
        .Q(slv_reg7[28]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg7_reg[29] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg7[31]_i_1_n_0 ),
        .D(p_7_out[29]),
        .Q(slv_reg7[29]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg7_reg[2] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg7[7]_i_1_n_0 ),
        .D(p_7_out[2]),
        .Q(slv_reg7[2]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg7_reg[30] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg7[31]_i_1_n_0 ),
        .D(p_7_out[30]),
        .Q(slv_reg7[30]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg7_reg[31] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg7[31]_i_1_n_0 ),
        .D(p_7_out[31]),
        .Q(slv_reg7[31]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg7_reg[3] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg7[7]_i_1_n_0 ),
        .D(p_7_out[3]),
        .Q(slv_reg7[3]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg7_reg[4] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg7[7]_i_1_n_0 ),
        .D(p_7_out[4]),
        .Q(slv_reg7[4]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg7_reg[5] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg7[7]_i_1_n_0 ),
        .D(p_7_out[5]),
        .Q(slv_reg7[5]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg7_reg[6] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg7[7]_i_1_n_0 ),
        .D(p_7_out[6]),
        .Q(slv_reg7[6]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg7_reg[7] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg7[7]_i_1_n_0 ),
        .D(p_7_out[7]),
        .Q(slv_reg7[7]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg7_reg[8] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg7[15]_i_1_n_0 ),
        .D(p_7_out[8]),
        .Q(slv_reg7[8]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg7_reg[9] 
       (.C(npu_4n_aclk),
        .CE(\slv_reg7[15]_i_1_n_0 ),
        .D(p_7_out[9]),
        .Q(slv_reg7[9]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    w_captured_reg
       (.C(npu_4n_aclk),
        .CE(1'b1),
        .D(w_captured_reg_1),
        .Q(w_captured_reg_0),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \wdata_lat_reg[0] 
       (.C(npu_4n_aclk),
        .CE(wdata_lat),
        .D(npu_4n_wdata[0]),
        .Q(\wdata_lat_reg_n_0_[0] ),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \wdata_lat_reg[10] 
       (.C(npu_4n_aclk),
        .CE(wdata_lat),
        .D(npu_4n_wdata[10]),
        .Q(\wdata_lat_reg_n_0_[10] ),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \wdata_lat_reg[11] 
       (.C(npu_4n_aclk),
        .CE(wdata_lat),
        .D(npu_4n_wdata[11]),
        .Q(\wdata_lat_reg_n_0_[11] ),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \wdata_lat_reg[12] 
       (.C(npu_4n_aclk),
        .CE(wdata_lat),
        .D(npu_4n_wdata[12]),
        .Q(\wdata_lat_reg_n_0_[12] ),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \wdata_lat_reg[13] 
       (.C(npu_4n_aclk),
        .CE(wdata_lat),
        .D(npu_4n_wdata[13]),
        .Q(\wdata_lat_reg_n_0_[13] ),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \wdata_lat_reg[14] 
       (.C(npu_4n_aclk),
        .CE(wdata_lat),
        .D(npu_4n_wdata[14]),
        .Q(\wdata_lat_reg_n_0_[14] ),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \wdata_lat_reg[15] 
       (.C(npu_4n_aclk),
        .CE(wdata_lat),
        .D(npu_4n_wdata[15]),
        .Q(\wdata_lat_reg_n_0_[15] ),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \wdata_lat_reg[16] 
       (.C(npu_4n_aclk),
        .CE(wdata_lat),
        .D(npu_4n_wdata[16]),
        .Q(\wdata_lat_reg_n_0_[16] ),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \wdata_lat_reg[17] 
       (.C(npu_4n_aclk),
        .CE(wdata_lat),
        .D(npu_4n_wdata[17]),
        .Q(\wdata_lat_reg_n_0_[17] ),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \wdata_lat_reg[18] 
       (.C(npu_4n_aclk),
        .CE(wdata_lat),
        .D(npu_4n_wdata[18]),
        .Q(\wdata_lat_reg_n_0_[18] ),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \wdata_lat_reg[19] 
       (.C(npu_4n_aclk),
        .CE(wdata_lat),
        .D(npu_4n_wdata[19]),
        .Q(\wdata_lat_reg_n_0_[19] ),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \wdata_lat_reg[1] 
       (.C(npu_4n_aclk),
        .CE(wdata_lat),
        .D(npu_4n_wdata[1]),
        .Q(\wdata_lat_reg_n_0_[1] ),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \wdata_lat_reg[20] 
       (.C(npu_4n_aclk),
        .CE(wdata_lat),
        .D(npu_4n_wdata[20]),
        .Q(\wdata_lat_reg_n_0_[20] ),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \wdata_lat_reg[21] 
       (.C(npu_4n_aclk),
        .CE(wdata_lat),
        .D(npu_4n_wdata[21]),
        .Q(\wdata_lat_reg_n_0_[21] ),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \wdata_lat_reg[22] 
       (.C(npu_4n_aclk),
        .CE(wdata_lat),
        .D(npu_4n_wdata[22]),
        .Q(\wdata_lat_reg_n_0_[22] ),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \wdata_lat_reg[23] 
       (.C(npu_4n_aclk),
        .CE(wdata_lat),
        .D(npu_4n_wdata[23]),
        .Q(\wdata_lat_reg_n_0_[23] ),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \wdata_lat_reg[24] 
       (.C(npu_4n_aclk),
        .CE(wdata_lat),
        .D(npu_4n_wdata[24]),
        .Q(\wdata_lat_reg_n_0_[24] ),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \wdata_lat_reg[25] 
       (.C(npu_4n_aclk),
        .CE(wdata_lat),
        .D(npu_4n_wdata[25]),
        .Q(\wdata_lat_reg_n_0_[25] ),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \wdata_lat_reg[26] 
       (.C(npu_4n_aclk),
        .CE(wdata_lat),
        .D(npu_4n_wdata[26]),
        .Q(\wdata_lat_reg_n_0_[26] ),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \wdata_lat_reg[27] 
       (.C(npu_4n_aclk),
        .CE(wdata_lat),
        .D(npu_4n_wdata[27]),
        .Q(\wdata_lat_reg_n_0_[27] ),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \wdata_lat_reg[28] 
       (.C(npu_4n_aclk),
        .CE(wdata_lat),
        .D(npu_4n_wdata[28]),
        .Q(\wdata_lat_reg_n_0_[28] ),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \wdata_lat_reg[29] 
       (.C(npu_4n_aclk),
        .CE(wdata_lat),
        .D(npu_4n_wdata[29]),
        .Q(\wdata_lat_reg_n_0_[29] ),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \wdata_lat_reg[2] 
       (.C(npu_4n_aclk),
        .CE(wdata_lat),
        .D(npu_4n_wdata[2]),
        .Q(\wdata_lat_reg_n_0_[2] ),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \wdata_lat_reg[30] 
       (.C(npu_4n_aclk),
        .CE(wdata_lat),
        .D(npu_4n_wdata[30]),
        .Q(\wdata_lat_reg_n_0_[30] ),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \wdata_lat_reg[31] 
       (.C(npu_4n_aclk),
        .CE(wdata_lat),
        .D(npu_4n_wdata[31]),
        .Q(\wdata_lat_reg_n_0_[31] ),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \wdata_lat_reg[3] 
       (.C(npu_4n_aclk),
        .CE(wdata_lat),
        .D(npu_4n_wdata[3]),
        .Q(\wdata_lat_reg_n_0_[3] ),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \wdata_lat_reg[4] 
       (.C(npu_4n_aclk),
        .CE(wdata_lat),
        .D(npu_4n_wdata[4]),
        .Q(\wdata_lat_reg_n_0_[4] ),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \wdata_lat_reg[5] 
       (.C(npu_4n_aclk),
        .CE(wdata_lat),
        .D(npu_4n_wdata[5]),
        .Q(\wdata_lat_reg_n_0_[5] ),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \wdata_lat_reg[6] 
       (.C(npu_4n_aclk),
        .CE(wdata_lat),
        .D(npu_4n_wdata[6]),
        .Q(\wdata_lat_reg_n_0_[6] ),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \wdata_lat_reg[7] 
       (.C(npu_4n_aclk),
        .CE(wdata_lat),
        .D(npu_4n_wdata[7]),
        .Q(\wdata_lat_reg_n_0_[7] ),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \wdata_lat_reg[8] 
       (.C(npu_4n_aclk),
        .CE(wdata_lat),
        .D(npu_4n_wdata[8]),
        .Q(\wdata_lat_reg_n_0_[8] ),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \wdata_lat_reg[9] 
       (.C(npu_4n_aclk),
        .CE(wdata_lat),
        .D(npu_4n_wdata[9]),
        .Q(\wdata_lat_reg_n_0_[9] ),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    wr_in_prog_reg
       (.C(npu_4n_aclk),
        .CE(1'b1),
        .D(wr_in_prog_reg_0),
        .Q(wr_in_prog),
        .R(1'b0));
  LUT6 #(
    .INIT(64'h8888808888888888)) 
    \wr_wait_cnt[0]_i_1 
       (.I0(\wr_wait_cnt_reg[0]_2 ),
        .I1(npu_4n_aresetn),
        .I2(p_0_in[0]),
        .I3(p_0_in[1]),
        .I4(loadb214_in),
        .I5(aw_captured),
        .O(\wr_wait_cnt[0]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFFFACCFA)) 
    \wr_wait_cnt[0]_i_3 
       (.I0(npu_4n_awaddr[2]),
        .I1(\awaddr_lat_reg_n_0_[4] ),
        .I2(npu_4n_awaddr[3]),
        .I3(aw_captured_reg_0),
        .I4(\awaddr_lat_reg_n_0_[5] ),
        .O(loadb214_in));
  LUT6 #(
    .INIT(64'h0F000FFF01000111)) 
    \wr_wait_cnt[0]_i_4 
       (.I0(p_0_in[1]),
        .I1(p_0_in[0]),
        .I2(\awaddr_lat_reg_n_0_[5] ),
        .I3(aw_captured_reg_0),
        .I4(npu_4n_awaddr[3]),
        .I5(p_0_in[2]),
        .O(wr_wait_cnt));
  LUT6 #(
    .INIT(64'h8888888800000F00)) 
    \wr_wait_cnt[1]_i_2 
       (.I0(\wr_wait_cnt_reg[0]_0 ),
        .I1(\wr_wait_cnt_reg[1]_0 ),
        .I2(p_0_in[0]),
        .I3(p_0_in[1]),
        .I4(loadb214_in),
        .I5(wr_in_prog),
        .O(\wr_wait_cnt_reg[0]_1 ));
  FDRE #(
    .INIT(1'b0)) 
    \wr_wait_cnt_reg[0] 
       (.C(npu_4n_aclk),
        .CE(1'b1),
        .D(\wr_wait_cnt[0]_i_1_n_0 ),
        .Q(\wr_wait_cnt_reg[0]_0 ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \wr_wait_cnt_reg[1] 
       (.C(npu_4n_aclk),
        .CE(1'b1),
        .D(\wr_wait_cnt_reg[1]_1 ),
        .Q(\wr_wait_cnt_reg[1]_0 ),
        .R(1'b0));
  LUT4 #(
    .INIT(16'h0040)) 
    \wstrb_lat[3]_i_1 
       (.I0(wr_in_prog),
        .I1(npu_4n_wvalid),
        .I2(axi_wready_reg_0),
        .I3(loadb120_out),
        .O(wdata_lat));
  FDRE #(
    .INIT(1'b0)) 
    \wstrb_lat_reg[0] 
       (.C(npu_4n_aclk),
        .CE(wdata_lat),
        .D(npu_4n_wstrb[0]),
        .Q(wstrb_lat[0]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \wstrb_lat_reg[1] 
       (.C(npu_4n_aclk),
        .CE(wdata_lat),
        .D(npu_4n_wstrb[1]),
        .Q(wstrb_lat[1]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \wstrb_lat_reg[2] 
       (.C(npu_4n_aclk),
        .CE(wdata_lat),
        .D(npu_4n_wstrb[2]),
        .Q(wstrb_lat[2]),
        .R(p_0_in__0));
  FDRE #(
    .INIT(1'b0)) 
    \wstrb_lat_reg[3] 
       (.C(npu_4n_aclk),
        .CE(wdata_lat),
        .D(npu_4n_wstrb[3]),
        .Q(wstrb_lat[3]),
        .R(p_0_in__0));
endmodule
`ifndef GLBL
`define GLBL
`timescale  1 ps / 1 ps

module glbl ();

    parameter ROC_WIDTH = 100000;
    parameter TOC_WIDTH = 0;
    parameter GRES_WIDTH = 10000;
    parameter GRES_START = 10000;

//--------   STARTUP Globals --------------
    wire GSR;
    wire GTS;
    wire GWE;
    wire PRLD;
    wire GRESTORE;
    tri1 p_up_tmp;
    tri (weak1, strong0) PLL_LOCKG = p_up_tmp;

    wire PROGB_GLBL;
    wire CCLKO_GLBL;
    wire FCSBO_GLBL;
    wire [3:0] DO_GLBL;
    wire [3:0] DI_GLBL;
   
    reg GSR_int;
    reg GTS_int;
    reg PRLD_int;
    reg GRESTORE_int;

//--------   JTAG Globals --------------
    wire JTAG_TDO_GLBL;
    wire JTAG_TCK_GLBL;
    wire JTAG_TDI_GLBL;
    wire JTAG_TMS_GLBL;
    wire JTAG_TRST_GLBL;

    reg JTAG_CAPTURE_GLBL;
    reg JTAG_RESET_GLBL;
    reg JTAG_SHIFT_GLBL;
    reg JTAG_UPDATE_GLBL;
    reg JTAG_RUNTEST_GLBL;

    reg JTAG_SEL1_GLBL = 0;
    reg JTAG_SEL2_GLBL = 0 ;
    reg JTAG_SEL3_GLBL = 0;
    reg JTAG_SEL4_GLBL = 0;

    reg JTAG_USER_TDO1_GLBL = 1'bz;
    reg JTAG_USER_TDO2_GLBL = 1'bz;
    reg JTAG_USER_TDO3_GLBL = 1'bz;
    reg JTAG_USER_TDO4_GLBL = 1'bz;

    assign (strong1, weak0) GSR = GSR_int;
    assign (strong1, weak0) GTS = GTS_int;
    assign (weak1, weak0) PRLD = PRLD_int;
    assign (strong1, weak0) GRESTORE = GRESTORE_int;

    initial begin
	GSR_int = 1'b1;
	PRLD_int = 1'b1;
	#(ROC_WIDTH)
	GSR_int = 1'b0;
	PRLD_int = 1'b0;
    end

    initial begin
	GTS_int = 1'b1;
	#(TOC_WIDTH)
	GTS_int = 1'b0;
    end

    initial begin 
	GRESTORE_int = 1'b0;
	#(GRES_START);
	GRESTORE_int = 1'b1;
	#(GRES_WIDTH);
	GRESTORE_int = 1'b0;
    end

endmodule
`endif
