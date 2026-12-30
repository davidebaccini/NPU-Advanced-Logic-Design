-- Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
-- Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2025.2 (win64) Build 6299465 Fri Nov 14 19:35:11 GMT 2025
-- Date        : Mon Nov 23 15:52:01 2026
-- Host        : Book4-Davide-Baccini running 64-bit major release  (build 9200)
-- Command     : write_vhdl -force -mode synth_stub
--               c:/Users/david/NPU-Advanced-Logic-Design/vivado/NPU/NPU.gen/sources_1/bd/NPU_Block_Design/ip/NPU_Block_Design_npu_4n_0_0/NPU_Block_Design_npu_4n_0_0_stub.vhdl
-- Design      : NPU_Block_Design_npu_4n_0_0
-- Purpose     : Stub declaration of top-level module interface
-- Device      : xc7z020clg484-1
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity NPU_Block_Design_npu_4n_0_0 is
  Port ( 
    npu_4n_awaddr : in STD_LOGIC_VECTOR ( 5 downto 0 );
    npu_4n_awprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    npu_4n_awvalid : in STD_LOGIC;
    npu_4n_awready : out STD_LOGIC;
    npu_4n_wdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    npu_4n_wstrb : in STD_LOGIC_VECTOR ( 3 downto 0 );
    npu_4n_wvalid : in STD_LOGIC;
    npu_4n_wready : out STD_LOGIC;
    npu_4n_bresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    npu_4n_bvalid : out STD_LOGIC;
    npu_4n_bready : in STD_LOGIC;
    npu_4n_araddr : in STD_LOGIC_VECTOR ( 5 downto 0 );
    npu_4n_arprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    npu_4n_arvalid : in STD_LOGIC;
    npu_4n_arready : out STD_LOGIC;
    npu_4n_rdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    npu_4n_rresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    npu_4n_rvalid : out STD_LOGIC;
    npu_4n_rready : in STD_LOGIC;
    npu_4n_aclk : in STD_LOGIC;
    npu_4n_aresetn : in STD_LOGIC
  );

  attribute CHECK_LICENSE_TYPE : string;
  attribute CHECK_LICENSE_TYPE of NPU_Block_Design_npu_4n_0_0 : entity is "NPU_Block_Design_npu_4n_0_0,npu_4n,{}";
  attribute core_generation_info : string;
  attribute core_generation_info of NPU_Block_Design_npu_4n_0_0 : entity is "NPU_Block_Design_npu_4n_0_0,npu_4n,{x_ipProduct=Vivado 2025.2,x_ipVendor=xilinx.com,x_ipLibrary=user,x_ipName=npu_4n,x_ipVersion=1.0,x_ipCoreRevision=3,x_ipLanguage=VHDL,x_ipSimLanguage=MIXED,C_npu_4n_DATA_WIDTH=32,C_npu_4n_ADDR_WIDTH=6}";
  attribute downgradeipidentifiedwarnings : string;
  attribute downgradeipidentifiedwarnings of NPU_Block_Design_npu_4n_0_0 : entity is "yes";
end NPU_Block_Design_npu_4n_0_0;

architecture stub of NPU_Block_Design_npu_4n_0_0 is
  attribute syn_black_box : boolean;
  attribute black_box_pad_pin : string;
  attribute syn_black_box of stub : architecture is true;
  attribute black_box_pad_pin of stub : architecture is "npu_4n_awaddr[5:0],npu_4n_awprot[2:0],npu_4n_awvalid,npu_4n_awready,npu_4n_wdata[31:0],npu_4n_wstrb[3:0],npu_4n_wvalid,npu_4n_wready,npu_4n_bresp[1:0],npu_4n_bvalid,npu_4n_bready,npu_4n_araddr[5:0],npu_4n_arprot[2:0],npu_4n_arvalid,npu_4n_arready,npu_4n_rdata[31:0],npu_4n_rresp[1:0],npu_4n_rvalid,npu_4n_rready,npu_4n_aclk,npu_4n_aresetn";
  attribute x_interface_info : string;
  attribute x_interface_info of npu_4n_awaddr : signal is "xilinx.com:interface:aximm:1.0 npu_4n AWADDR";
  attribute x_interface_mode : string;
  attribute x_interface_mode of npu_4n_awaddr : signal is "slave npu_4n";
  attribute x_interface_parameter : string;
  attribute x_interface_parameter of npu_4n_awaddr : signal is "XIL_INTERFACENAME npu_4n, WIZ_DATA_WIDTH 32, WIZ_NUM_REG 12, SUPPORTS_NARROW_BURST 0, DATA_WIDTH 32, PROTOCOL AXI4LITE, FREQ_HZ 1e+08, ID_WIDTH 0, ADDR_WIDTH 6, AWUSER_WIDTH 0, ARUSER_WIDTH 0, WUSER_WIDTH 0, RUSER_WIDTH 0, BUSER_WIDTH 0, READ_WRITE_MODE READ_WRITE, HAS_BURST 0, HAS_LOCK 0, HAS_PROT 1, HAS_CACHE 0, HAS_QOS 0, HAS_REGION 0, HAS_WSTRB 1, HAS_BRESP 1, HAS_RRESP 1, NUM_READ_OUTSTANDING 8, NUM_WRITE_OUTSTANDING 8, MAX_BURST_LENGTH 1, PHASE 0.0, CLK_DOMAIN NPU_Block_Design_processing_system7_0_0_FCLK_CLK0, NUM_READ_THREADS 1, NUM_WRITE_THREADS 1, RUSER_BITS_PER_BYTE 0, WUSER_BITS_PER_BYTE 0, INSERT_VIP 0";
  attribute x_interface_info of npu_4n_awprot : signal is "xilinx.com:interface:aximm:1.0 npu_4n AWPROT";
  attribute x_interface_info of npu_4n_awvalid : signal is "xilinx.com:interface:aximm:1.0 npu_4n AWVALID";
  attribute x_interface_info of npu_4n_awready : signal is "xilinx.com:interface:aximm:1.0 npu_4n AWREADY";
  attribute x_interface_info of npu_4n_wdata : signal is "xilinx.com:interface:aximm:1.0 npu_4n WDATA";
  attribute x_interface_info of npu_4n_wstrb : signal is "xilinx.com:interface:aximm:1.0 npu_4n WSTRB";
  attribute x_interface_info of npu_4n_wvalid : signal is "xilinx.com:interface:aximm:1.0 npu_4n WVALID";
  attribute x_interface_info of npu_4n_wready : signal is "xilinx.com:interface:aximm:1.0 npu_4n WREADY";
  attribute x_interface_info of npu_4n_bresp : signal is "xilinx.com:interface:aximm:1.0 npu_4n BRESP";
  attribute x_interface_info of npu_4n_bvalid : signal is "xilinx.com:interface:aximm:1.0 npu_4n BVALID";
  attribute x_interface_info of npu_4n_bready : signal is "xilinx.com:interface:aximm:1.0 npu_4n BREADY";
  attribute x_interface_info of npu_4n_araddr : signal is "xilinx.com:interface:aximm:1.0 npu_4n ARADDR";
  attribute x_interface_info of npu_4n_arprot : signal is "xilinx.com:interface:aximm:1.0 npu_4n ARPROT";
  attribute x_interface_info of npu_4n_arvalid : signal is "xilinx.com:interface:aximm:1.0 npu_4n ARVALID";
  attribute x_interface_info of npu_4n_arready : signal is "xilinx.com:interface:aximm:1.0 npu_4n ARREADY";
  attribute x_interface_info of npu_4n_rdata : signal is "xilinx.com:interface:aximm:1.0 npu_4n RDATA";
  attribute x_interface_info of npu_4n_rresp : signal is "xilinx.com:interface:aximm:1.0 npu_4n RRESP";
  attribute x_interface_info of npu_4n_rvalid : signal is "xilinx.com:interface:aximm:1.0 npu_4n RVALID";
  attribute x_interface_info of npu_4n_rready : signal is "xilinx.com:interface:aximm:1.0 npu_4n RREADY";
  attribute x_interface_info of npu_4n_aclk : signal is "xilinx.com:signal:clock:1.0 npu_4n_CLK CLK";
  attribute x_interface_mode of npu_4n_aclk : signal is "slave npu_4n_CLK";
  attribute x_interface_parameter of npu_4n_aclk : signal is "XIL_INTERFACENAME npu_4n_CLK, ASSOCIATED_BUSIF npu_4n, ASSOCIATED_RESET npu_4n_aresetn, FREQ_HZ 1e+08, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN NPU_Block_Design_processing_system7_0_0_FCLK_CLK0, INSERT_VIP 0";
  attribute x_interface_info of npu_4n_aresetn : signal is "xilinx.com:signal:reset:1.0 npu_4n_RST RST";
  attribute x_interface_mode of npu_4n_aresetn : signal is "slave npu_4n_RST";
  attribute x_interface_parameter of npu_4n_aresetn : signal is "XIL_INTERFACENAME npu_4n_RST, POLARITY ACTIVE_LOW, INSERT_VIP 0";
  attribute x_core_info : string;
  attribute x_core_info of stub : architecture is "npu_4n,Vivado 2025.2";
begin
end;
