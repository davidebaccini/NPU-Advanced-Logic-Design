-- Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
-- Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2025.2 (win64) Build 6299465 Fri Nov 14 19:35:11 GMT 2025
-- Date        : Mon Nov 23 15:52:01 2026
-- Host        : Book4-Davide-Baccini running 64-bit major release  (build 9200)
-- Command     : write_vhdl -force -mode funcsim
--               c:/Users/david/NPU-Advanced-Logic-Design/vivado/NPU/NPU.gen/sources_1/bd/NPU_Block_Design/ip/NPU_Block_Design_npu_4n_0_0/NPU_Block_Design_npu_4n_0_0_sim_netlist.vhdl
-- Design      : NPU_Block_Design_npu_4n_0_0
-- Purpose     : This VHDL netlist is a functional simulation representation of the design and should not be modified or
--               synthesized. This netlist cannot be used for SDF annotated simulation.
-- Device      : xc7z020clg484-1
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity NPU_Block_Design_npu_4n_0_0_mac is
  port (
    RSTP : out STD_LOGIC;
    D : out STD_LOGIC_VECTOR ( 30 downto 0 );
    \awaddr_lat_reg[4]\ : out STD_LOGIC;
    \wdata_lat_reg[31]\ : out STD_LOGIC_VECTOR ( 7 downto 0 );
    \awaddr_lat_reg[5]\ : out STD_LOGIC_VECTOR ( 0 to 0 );
    \p_0_in__0\ : out STD_LOGIC;
    Q : in STD_LOGIC_VECTOR ( 0 to 0 );
    \axi_rdata_reg[0]\ : in STD_LOGIC;
    \axi_rdata_reg[0]_0\ : in STD_LOGIC;
    \axi_rdata_reg[0]_1\ : in STD_LOGIC;
    npu_4n_araddr : in STD_LOGIC_VECTOR ( 3 downto 0 );
    \axi_rdata_reg[1]\ : in STD_LOGIC;
    \axi_rdata_reg[1]_0\ : in STD_LOGIC;
    \axi_rdata_reg[1]_1\ : in STD_LOGIC;
    \axi_rdata_reg[2]\ : in STD_LOGIC;
    \axi_rdata_reg[2]_0\ : in STD_LOGIC;
    \axi_rdata_reg[2]_1\ : in STD_LOGIC;
    \axi_rdata_reg[3]\ : in STD_LOGIC;
    \axi_rdata_reg[3]_0\ : in STD_LOGIC;
    \axi_rdata_reg[3]_1\ : in STD_LOGIC;
    \axi_rdata_reg[4]\ : in STD_LOGIC;
    \axi_rdata_reg[4]_0\ : in STD_LOGIC;
    \axi_rdata_reg[4]_1\ : in STD_LOGIC;
    \axi_rdata_reg[5]\ : in STD_LOGIC;
    \axi_rdata_reg[5]_0\ : in STD_LOGIC;
    \axi_rdata_reg[5]_1\ : in STD_LOGIC;
    \axi_rdata_reg[6]\ : in STD_LOGIC;
    \axi_rdata_reg[6]_0\ : in STD_LOGIC;
    \axi_rdata_reg[6]_1\ : in STD_LOGIC;
    \axi_rdata_reg[7]\ : in STD_LOGIC;
    \axi_rdata_reg[7]_0\ : in STD_LOGIC;
    \axi_rdata_reg[7]_1\ : in STD_LOGIC;
    \axi_rdata_reg[8]\ : in STD_LOGIC;
    \axi_rdata_reg[8]_0\ : in STD_LOGIC;
    \axi_rdata_reg[8]_1\ : in STD_LOGIC;
    \axi_rdata_reg[9]\ : in STD_LOGIC;
    \axi_rdata_reg[9]_0\ : in STD_LOGIC;
    \axi_rdata_reg[9]_1\ : in STD_LOGIC;
    \axi_rdata_reg[10]\ : in STD_LOGIC;
    \axi_rdata_reg[10]_0\ : in STD_LOGIC;
    \axi_rdata_reg[10]_1\ : in STD_LOGIC;
    \axi_rdata_reg[11]\ : in STD_LOGIC;
    \axi_rdata_reg[11]_0\ : in STD_LOGIC;
    \axi_rdata_reg[11]_1\ : in STD_LOGIC;
    \axi_rdata_reg[12]\ : in STD_LOGIC;
    \axi_rdata_reg[12]_0\ : in STD_LOGIC;
    \axi_rdata_reg[12]_1\ : in STD_LOGIC;
    \axi_rdata_reg[13]\ : in STD_LOGIC;
    \axi_rdata_reg[13]_0\ : in STD_LOGIC;
    \axi_rdata_reg[13]_1\ : in STD_LOGIC;
    \axi_rdata_reg[14]\ : in STD_LOGIC;
    \axi_rdata_reg[14]_0\ : in STD_LOGIC;
    \axi_rdata_reg[14]_1\ : in STD_LOGIC;
    \axi_rdata_reg[15]\ : in STD_LOGIC;
    \axi_rdata_reg[15]_0\ : in STD_LOGIC;
    \axi_rdata_reg[15]_1\ : in STD_LOGIC;
    \axi_rdata_reg[16]\ : in STD_LOGIC;
    \axi_rdata_reg[16]_0\ : in STD_LOGIC;
    \axi_rdata_reg[16]_1\ : in STD_LOGIC;
    \axi_rdata_reg[17]\ : in STD_LOGIC;
    \axi_rdata_reg[17]_0\ : in STD_LOGIC;
    \axi_rdata_reg[17]_1\ : in STD_LOGIC;
    \axi_rdata_reg[18]\ : in STD_LOGIC;
    \axi_rdata_reg[18]_0\ : in STD_LOGIC;
    \axi_rdata_reg[18]_1\ : in STD_LOGIC;
    \axi_rdata_reg[19]\ : in STD_LOGIC;
    \axi_rdata_reg[19]_0\ : in STD_LOGIC;
    \axi_rdata_reg[19]_1\ : in STD_LOGIC;
    \axi_rdata_reg[20]\ : in STD_LOGIC;
    \axi_rdata_reg[20]_0\ : in STD_LOGIC;
    \axi_rdata_reg[20]_1\ : in STD_LOGIC;
    \axi_rdata_reg[21]\ : in STD_LOGIC;
    \axi_rdata_reg[21]_0\ : in STD_LOGIC;
    \axi_rdata_reg[21]_1\ : in STD_LOGIC;
    \axi_rdata_reg[22]\ : in STD_LOGIC;
    \axi_rdata_reg[22]_0\ : in STD_LOGIC;
    \axi_rdata_reg[22]_1\ : in STD_LOGIC;
    \axi_rdata_reg[23]\ : in STD_LOGIC;
    \axi_rdata_reg[23]_0\ : in STD_LOGIC;
    \axi_rdata_reg[23]_1\ : in STD_LOGIC;
    \axi_rdata_reg[24]\ : in STD_LOGIC;
    \axi_rdata_reg[24]_0\ : in STD_LOGIC;
    \axi_rdata_reg[24]_1\ : in STD_LOGIC;
    \axi_rdata_reg[25]\ : in STD_LOGIC;
    \axi_rdata_reg[25]_0\ : in STD_LOGIC;
    \axi_rdata_reg[25]_1\ : in STD_LOGIC;
    \axi_rdata_reg[26]\ : in STD_LOGIC;
    \axi_rdata_reg[26]_0\ : in STD_LOGIC;
    \axi_rdata_reg[26]_1\ : in STD_LOGIC;
    \axi_rdata_reg[27]\ : in STD_LOGIC;
    \axi_rdata_reg[27]_0\ : in STD_LOGIC;
    \axi_rdata_reg[27]_1\ : in STD_LOGIC;
    \axi_rdata_reg[28]\ : in STD_LOGIC;
    \axi_rdata_reg[28]_0\ : in STD_LOGIC;
    \axi_rdata_reg[28]_1\ : in STD_LOGIC;
    \axi_rdata_reg[29]\ : in STD_LOGIC;
    \axi_rdata_reg[29]_0\ : in STD_LOGIC;
    \axi_rdata_reg[29]_1\ : in STD_LOGIC;
    \axi_rdata_reg[30]\ : in STD_LOGIC;
    \axi_rdata_reg[30]_0\ : in STD_LOGIC;
    \axi_rdata_reg[30]_1\ : in STD_LOGIC;
    P : in STD_LOGIC_VECTOR ( 31 downto 0 );
    acc0_0 : in STD_LOGIC_VECTOR ( 0 to 0 );
    acc0_1 : in STD_LOGIC;
    npu_4n_wstrb : in STD_LOGIC_VECTOR ( 0 to 0 );
    npu_4n_aresetn : in STD_LOGIC;
    p_0_in : in STD_LOGIC_VECTOR ( 2 downto 0 );
    acc0_2 : in STD_LOGIC;
    \loadb_reg[3]\ : in STD_LOGIC_VECTOR ( 0 to 0 );
    \loadb_reg[3]_0\ : in STD_LOGIC;
    npu_4n_awaddr : in STD_LOGIC_VECTOR ( 0 to 0 );
    \slv_reg3_reg[31]\ : in STD_LOGIC_VECTOR ( 7 downto 0 );
    npu_4n_wdata : in STD_LOGIC_VECTOR ( 7 downto 0 );
    E : in STD_LOGIC_VECTOR ( 0 to 0 );
    npu_4n_aclk : in STD_LOGIC;
    B : in STD_LOGIC_VECTOR ( 7 downto 0 );
    acc0_3 : in STD_LOGIC_VECTOR ( 31 downto 0 );
    DUMMY_MUX_Z : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of NPU_Block_Design_npu_4n_0_0_mac : entity is "mac";
end NPU_Block_Design_npu_4n_0_0_mac;

architecture STRUCTURE of NPU_Block_Design_npu_4n_0_0_mac is
  signal \^rstp\ : STD_LOGIC;
  signal \acc0_i_1__1_n_0\ : STD_LOGIC;
  signal \acc0_i_2__2_n_0\ : STD_LOGIC;
  signal \acc0_i_3__1_n_0\ : STD_LOGIC;
  signal \acc0_i_4__1_n_0\ : STD_LOGIC;
  signal \acc0_i_5__1_n_0\ : STD_LOGIC;
  signal \acc0_i_6__1_n_0\ : STD_LOGIC;
  signal \acc0_i_7__1_n_0\ : STD_LOGIC;
  signal \acc0_i_8__1_n_0\ : STD_LOGIC;
  signal acc0_i_9_n_0 : STD_LOGIC;
  signal acc_reg : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal \^awaddr_lat_reg[4]\ : STD_LOGIC;
  signal \^awaddr_lat_reg[5]\ : STD_LOGIC_VECTOR ( 0 to 0 );
  signal \axi_rdata[0]_i_4_n_0\ : STD_LOGIC;
  signal \axi_rdata[10]_i_4_n_0\ : STD_LOGIC;
  signal \axi_rdata[11]_i_4_n_0\ : STD_LOGIC;
  signal \axi_rdata[12]_i_4_n_0\ : STD_LOGIC;
  signal \axi_rdata[13]_i_4_n_0\ : STD_LOGIC;
  signal \axi_rdata[14]_i_4_n_0\ : STD_LOGIC;
  signal \axi_rdata[15]_i_4_n_0\ : STD_LOGIC;
  signal \axi_rdata[16]_i_4_n_0\ : STD_LOGIC;
  signal \axi_rdata[17]_i_4_n_0\ : STD_LOGIC;
  signal \axi_rdata[18]_i_4_n_0\ : STD_LOGIC;
  signal \axi_rdata[19]_i_4_n_0\ : STD_LOGIC;
  signal \axi_rdata[1]_i_4_n_0\ : STD_LOGIC;
  signal \axi_rdata[20]_i_4_n_0\ : STD_LOGIC;
  signal \axi_rdata[21]_i_4_n_0\ : STD_LOGIC;
  signal \axi_rdata[22]_i_4_n_0\ : STD_LOGIC;
  signal \axi_rdata[23]_i_4_n_0\ : STD_LOGIC;
  signal \axi_rdata[24]_i_4_n_0\ : STD_LOGIC;
  signal \axi_rdata[25]_i_4_n_0\ : STD_LOGIC;
  signal \axi_rdata[26]_i_4_n_0\ : STD_LOGIC;
  signal \axi_rdata[27]_i_4_n_0\ : STD_LOGIC;
  signal \axi_rdata[28]_i_4_n_0\ : STD_LOGIC;
  signal \axi_rdata[29]_i_4_n_0\ : STD_LOGIC;
  signal \axi_rdata[2]_i_4_n_0\ : STD_LOGIC;
  signal \axi_rdata[30]_i_4_n_0\ : STD_LOGIC;
  signal \axi_rdata[3]_i_4_n_0\ : STD_LOGIC;
  signal \axi_rdata[4]_i_4_n_0\ : STD_LOGIC;
  signal \axi_rdata[5]_i_4_n_0\ : STD_LOGIC;
  signal \axi_rdata[6]_i_4_n_0\ : STD_LOGIC;
  signal \axi_rdata[7]_i_4_n_0\ : STD_LOGIC;
  signal \axi_rdata[8]_i_4_n_0\ : STD_LOGIC;
  signal \axi_rdata[9]_i_4_n_0\ : STD_LOGIC;
  signal \^p_0_in__0\ : STD_LOGIC;
  signal \^wdata_lat_reg[31]\ : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal NLW_acc0_CARRYCASCOUT_UNCONNECTED : STD_LOGIC;
  signal NLW_acc0_MULTSIGNOUT_UNCONNECTED : STD_LOGIC;
  signal NLW_acc0_OVERFLOW_UNCONNECTED : STD_LOGIC;
  signal NLW_acc0_PATTERNBDETECT_UNCONNECTED : STD_LOGIC;
  signal NLW_acc0_PATTERNDETECT_UNCONNECTED : STD_LOGIC;
  signal NLW_acc0_UNDERFLOW_UNCONNECTED : STD_LOGIC;
  signal NLW_acc0_ACOUT_UNCONNECTED : STD_LOGIC_VECTOR ( 29 downto 0 );
  signal NLW_acc0_BCOUT_UNCONNECTED : STD_LOGIC_VECTOR ( 17 downto 0 );
  signal NLW_acc0_CARRYOUT_UNCONNECTED : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal NLW_acc0_P_UNCONNECTED : STD_LOGIC_VECTOR ( 47 downto 32 );
  signal NLW_acc0_PCOUT_UNCONNECTED : STD_LOGIC_VECTOR ( 47 downto 0 );
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of \slv_reg0[24]_i_1\ : label is "soft_lutpair12";
  attribute SOFT_HLUTNM of \slv_reg0[25]_i_1\ : label is "soft_lutpair12";
  attribute SOFT_HLUTNM of \slv_reg0[26]_i_1\ : label is "soft_lutpair11";
  attribute SOFT_HLUTNM of \slv_reg0[27]_i_1\ : label is "soft_lutpair11";
  attribute SOFT_HLUTNM of \slv_reg0[28]_i_1\ : label is "soft_lutpair10";
  attribute SOFT_HLUTNM of \slv_reg0[29]_i_1\ : label is "soft_lutpair10";
  attribute SOFT_HLUTNM of \slv_reg0[30]_i_1\ : label is "soft_lutpair9";
  attribute SOFT_HLUTNM of \slv_reg0[31]_i_2\ : label is "soft_lutpair9";
begin
  RSTP <= \^rstp\;
  \awaddr_lat_reg[4]\ <= \^awaddr_lat_reg[4]\;
  \awaddr_lat_reg[5]\(0) <= \^awaddr_lat_reg[5]\(0);
  \p_0_in__0\ <= \^p_0_in__0\;
  \wdata_lat_reg[31]\(7 downto 0) <= \^wdata_lat_reg[31]\(7 downto 0);
acc0: unisim.vcomponents.DSP48E1
    generic map(
      ACASCREG => 1,
      ADREG => 1,
      ALUMODEREG => 0,
      AREG => 1,
      AUTORESET_PATDET => "NO_RESET",
      A_INPUT => "DIRECT",
      BCASCREG => 1,
      BREG => 1,
      B_INPUT => "DIRECT",
      CARRYINREG => 0,
      CARRYINSELREG => 0,
      CREG => 0,
      DREG => 1,
      INMODEREG => 0,
      MASK => X"3FFFFFFFFFFF",
      MREG => 1,
      OPMODEREG => 0,
      PATTERN => X"000000000000",
      PREG => 1,
      SEL_MASK => "MASK",
      SEL_PATTERN => "PATTERN",
      USE_DPORT => false,
      USE_MULT => "MULTIPLY",
      USE_PATTERN_DETECT => "NO_PATDET",
      USE_SIMD => "ONE48"
    )
        port map (
      A(29) => \acc0_i_1__1_n_0\,
      A(28) => \acc0_i_1__1_n_0\,
      A(27) => \acc0_i_1__1_n_0\,
      A(26) => \acc0_i_1__1_n_0\,
      A(25) => \acc0_i_1__1_n_0\,
      A(24) => \acc0_i_1__1_n_0\,
      A(23) => \acc0_i_1__1_n_0\,
      A(22) => \acc0_i_1__1_n_0\,
      A(21) => \acc0_i_1__1_n_0\,
      A(20) => \acc0_i_1__1_n_0\,
      A(19) => \acc0_i_1__1_n_0\,
      A(18) => \acc0_i_1__1_n_0\,
      A(17) => \acc0_i_1__1_n_0\,
      A(16) => \acc0_i_1__1_n_0\,
      A(15) => \acc0_i_1__1_n_0\,
      A(14) => \acc0_i_1__1_n_0\,
      A(13) => \acc0_i_1__1_n_0\,
      A(12) => \acc0_i_1__1_n_0\,
      A(11) => \acc0_i_1__1_n_0\,
      A(10) => \acc0_i_1__1_n_0\,
      A(9) => \acc0_i_1__1_n_0\,
      A(8) => \acc0_i_1__1_n_0\,
      A(7) => \acc0_i_1__1_n_0\,
      A(6) => \acc0_i_2__2_n_0\,
      A(5) => \acc0_i_3__1_n_0\,
      A(4) => \acc0_i_4__1_n_0\,
      A(3) => \acc0_i_5__1_n_0\,
      A(2) => \acc0_i_6__1_n_0\,
      A(1) => \acc0_i_7__1_n_0\,
      A(0) => \acc0_i_8__1_n_0\,
      ACIN(29 downto 0) => B"000000000000000000000000000000",
      ACOUT(29 downto 0) => NLW_acc0_ACOUT_UNCONNECTED(29 downto 0),
      ALUMODE(3 downto 0) => B"0000",
      B(17) => B(7),
      B(16) => B(7),
      B(15) => B(7),
      B(14) => B(7),
      B(13) => B(7),
      B(12) => B(7),
      B(11) => B(7),
      B(10) => B(7),
      B(9) => B(7),
      B(8) => B(7),
      B(7 downto 0) => B(7 downto 0),
      BCIN(17 downto 0) => B"000000000000000000",
      BCOUT(17 downto 0) => NLW_acc0_BCOUT_UNCONNECTED(17 downto 0),
      C(47 downto 32) => B"0000000000000000",
      C(31 downto 0) => acc0_3(31 downto 0),
      CARRYCASCIN => '0',
      CARRYCASCOUT => NLW_acc0_CARRYCASCOUT_UNCONNECTED,
      CARRYIN => '0',
      CARRYINSEL(2 downto 0) => B"000",
      CARRYOUT(3 downto 0) => NLW_acc0_CARRYOUT_UNCONNECTED(3 downto 0),
      CEA1 => '0',
      CEA2 => '1',
      CEAD => '0',
      CEALUMODE => '0',
      CEB1 => '0',
      CEB2 => E(0),
      CEC => '0',
      CECARRYIN => '0',
      CECTRL => '0',
      CED => '0',
      CEINMODE => '0',
      CEM => '1',
      CEP => '1',
      CLK => npu_4n_aclk,
      D(24 downto 0) => B"0000000000000000000000000",
      INMODE(4 downto 0) => B"00000",
      MULTSIGNIN => '0',
      MULTSIGNOUT => NLW_acc0_MULTSIGNOUT_UNCONNECTED,
      OPMODE(6 downto 5) => B"01",
      OPMODE(4) => DUMMY_MUX_Z,
      OPMODE(3) => '0',
      OPMODE(2) => acc0_i_9_n_0,
      OPMODE(1) => '0',
      OPMODE(0) => acc0_i_9_n_0,
      OVERFLOW => NLW_acc0_OVERFLOW_UNCONNECTED,
      P(47 downto 32) => NLW_acc0_P_UNCONNECTED(47 downto 32),
      P(31 downto 0) => acc_reg(31 downto 0),
      PATTERNBDETECT => NLW_acc0_PATTERNBDETECT_UNCONNECTED,
      PATTERNDETECT => NLW_acc0_PATTERNDETECT_UNCONNECTED,
      PCIN(47 downto 0) => B"000000000000000000000000000000000000000000000000",
      PCOUT(47 downto 0) => NLW_acc0_PCOUT_UNCONNECTED(47 downto 0),
      RSTA => '0',
      RSTALLCARRYIN => '0',
      RSTALUMODE => '0',
      RSTB => \^p_0_in__0\,
      RSTC => '0',
      RSTCTRL => '0',
      RSTD => '0',
      RSTINMODE => '0',
      RSTM => \^rstp\,
      RSTP => \^rstp\,
      UNDERFLOW => NLW_acc0_UNDERFLOW_UNCONNECTED
    );
\acc0_i_1__1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"B800000000000000"
    )
        port map (
      I0 => acc0_0(0),
      I1 => acc0_1,
      I2 => npu_4n_wstrb(0),
      I3 => \^awaddr_lat_reg[4]\,
      I4 => npu_4n_aresetn,
      I5 => \^wdata_lat_reg[31]\(7),
      O => \acc0_i_1__1_n_0\
    );
acc0_i_2: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => Q(0),
      O => \^rstp\
    );
acc0_i_25: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00100000"
    )
        port map (
      I0 => p_0_in(2),
      I1 => p_0_in(0),
      I2 => p_0_in(1),
      I3 => \^awaddr_lat_reg[5]\(0),
      I4 => acc0_2,
      O => \^awaddr_lat_reg[4]\
    );
\acc0_i_2__2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"B800000000000000"
    )
        port map (
      I0 => acc0_0(0),
      I1 => acc0_1,
      I2 => npu_4n_wstrb(0),
      I3 => \^awaddr_lat_reg[4]\,
      I4 => npu_4n_aresetn,
      I5 => \^wdata_lat_reg[31]\(6),
      O => \acc0_i_2__2_n_0\
    );
\acc0_i_3__1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"B800000000000000"
    )
        port map (
      I0 => acc0_0(0),
      I1 => acc0_1,
      I2 => npu_4n_wstrb(0),
      I3 => \^awaddr_lat_reg[4]\,
      I4 => npu_4n_aresetn,
      I5 => \^wdata_lat_reg[31]\(5),
      O => \acc0_i_3__1_n_0\
    );
\acc0_i_4__1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"B800000000000000"
    )
        port map (
      I0 => acc0_0(0),
      I1 => acc0_1,
      I2 => npu_4n_wstrb(0),
      I3 => \^awaddr_lat_reg[4]\,
      I4 => npu_4n_aresetn,
      I5 => \^wdata_lat_reg[31]\(4),
      O => \acc0_i_4__1_n_0\
    );
\acc0_i_5__1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"B800000000000000"
    )
        port map (
      I0 => acc0_0(0),
      I1 => acc0_1,
      I2 => npu_4n_wstrb(0),
      I3 => \^awaddr_lat_reg[4]\,
      I4 => npu_4n_aresetn,
      I5 => \^wdata_lat_reg[31]\(3),
      O => \acc0_i_5__1_n_0\
    );
\acc0_i_6__1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"B800000000000000"
    )
        port map (
      I0 => acc0_0(0),
      I1 => acc0_1,
      I2 => npu_4n_wstrb(0),
      I3 => \^awaddr_lat_reg[4]\,
      I4 => npu_4n_aresetn,
      I5 => \^wdata_lat_reg[31]\(2),
      O => \acc0_i_6__1_n_0\
    );
\acc0_i_7__1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"B800000000000000"
    )
        port map (
      I0 => acc0_0(0),
      I1 => acc0_1,
      I2 => npu_4n_wstrb(0),
      I3 => \^awaddr_lat_reg[4]\,
      I4 => npu_4n_aresetn,
      I5 => \^wdata_lat_reg[31]\(1),
      O => \acc0_i_7__1_n_0\
    );
\acc0_i_8__1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"B800000000000000"
    )
        port map (
      I0 => acc0_0(0),
      I1 => acc0_1,
      I2 => npu_4n_wstrb(0),
      I3 => \^awaddr_lat_reg[4]\,
      I4 => npu_4n_aresetn,
      I5 => \^wdata_lat_reg[31]\(0),
      O => \acc0_i_8__1_n_0\
    );
acc0_i_9: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => DUMMY_MUX_Z,
      O => acc0_i_9_n_0
    );
\axi_rdata[0]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000CCCCFFF0AAAA"
    )
        port map (
      I0 => \axi_rdata_reg[0]\,
      I1 => \axi_rdata_reg[0]_0\,
      I2 => \axi_rdata[0]_i_4_n_0\,
      I3 => \axi_rdata_reg[0]_1\,
      I4 => npu_4n_araddr(3),
      I5 => npu_4n_araddr(2),
      O => D(0)
    );
\axi_rdata[0]_i_4\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"2200000022F00000"
    )
        port map (
      I0 => acc_reg(0),
      I1 => acc_reg(31),
      I2 => P(0),
      I3 => npu_4n_araddr(1),
      I4 => npu_4n_araddr(0),
      I5 => P(31),
      O => \axi_rdata[0]_i_4_n_0\
    );
\axi_rdata[10]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000CCCCFFF0AAAA"
    )
        port map (
      I0 => \axi_rdata_reg[10]\,
      I1 => \axi_rdata_reg[10]_0\,
      I2 => \axi_rdata[10]_i_4_n_0\,
      I3 => \axi_rdata_reg[10]_1\,
      I4 => npu_4n_araddr(3),
      I5 => npu_4n_araddr(2),
      O => D(10)
    );
\axi_rdata[10]_i_4\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"2200000022F00000"
    )
        port map (
      I0 => acc_reg(10),
      I1 => acc_reg(31),
      I2 => P(10),
      I3 => npu_4n_araddr(1),
      I4 => npu_4n_araddr(0),
      I5 => P(31),
      O => \axi_rdata[10]_i_4_n_0\
    );
\axi_rdata[11]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000CCCCFFF0AAAA"
    )
        port map (
      I0 => \axi_rdata_reg[11]\,
      I1 => \axi_rdata_reg[11]_0\,
      I2 => \axi_rdata[11]_i_4_n_0\,
      I3 => \axi_rdata_reg[11]_1\,
      I4 => npu_4n_araddr(3),
      I5 => npu_4n_araddr(2),
      O => D(11)
    );
\axi_rdata[11]_i_4\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"2200000022F00000"
    )
        port map (
      I0 => acc_reg(11),
      I1 => acc_reg(31),
      I2 => P(11),
      I3 => npu_4n_araddr(1),
      I4 => npu_4n_araddr(0),
      I5 => P(31),
      O => \axi_rdata[11]_i_4_n_0\
    );
\axi_rdata[12]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000CCCCFFF0AAAA"
    )
        port map (
      I0 => \axi_rdata_reg[12]\,
      I1 => \axi_rdata_reg[12]_0\,
      I2 => \axi_rdata[12]_i_4_n_0\,
      I3 => \axi_rdata_reg[12]_1\,
      I4 => npu_4n_araddr(3),
      I5 => npu_4n_araddr(2),
      O => D(12)
    );
\axi_rdata[12]_i_4\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"2200000022F00000"
    )
        port map (
      I0 => acc_reg(12),
      I1 => acc_reg(31),
      I2 => P(12),
      I3 => npu_4n_araddr(1),
      I4 => npu_4n_araddr(0),
      I5 => P(31),
      O => \axi_rdata[12]_i_4_n_0\
    );
\axi_rdata[13]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000CCCCFFF0AAAA"
    )
        port map (
      I0 => \axi_rdata_reg[13]\,
      I1 => \axi_rdata_reg[13]_0\,
      I2 => \axi_rdata[13]_i_4_n_0\,
      I3 => \axi_rdata_reg[13]_1\,
      I4 => npu_4n_araddr(3),
      I5 => npu_4n_araddr(2),
      O => D(13)
    );
\axi_rdata[13]_i_4\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"2200000022F00000"
    )
        port map (
      I0 => acc_reg(13),
      I1 => acc_reg(31),
      I2 => P(13),
      I3 => npu_4n_araddr(1),
      I4 => npu_4n_araddr(0),
      I5 => P(31),
      O => \axi_rdata[13]_i_4_n_0\
    );
\axi_rdata[14]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000CCCCFFF0AAAA"
    )
        port map (
      I0 => \axi_rdata_reg[14]\,
      I1 => \axi_rdata_reg[14]_0\,
      I2 => \axi_rdata[14]_i_4_n_0\,
      I3 => \axi_rdata_reg[14]_1\,
      I4 => npu_4n_araddr(3),
      I5 => npu_4n_araddr(2),
      O => D(14)
    );
\axi_rdata[14]_i_4\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"2200000022F00000"
    )
        port map (
      I0 => acc_reg(14),
      I1 => acc_reg(31),
      I2 => P(14),
      I3 => npu_4n_araddr(1),
      I4 => npu_4n_araddr(0),
      I5 => P(31),
      O => \axi_rdata[14]_i_4_n_0\
    );
\axi_rdata[15]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000CCCCFFF0AAAA"
    )
        port map (
      I0 => \axi_rdata_reg[15]\,
      I1 => \axi_rdata_reg[15]_0\,
      I2 => \axi_rdata[15]_i_4_n_0\,
      I3 => \axi_rdata_reg[15]_1\,
      I4 => npu_4n_araddr(3),
      I5 => npu_4n_araddr(2),
      O => D(15)
    );
\axi_rdata[15]_i_4\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"2200000022F00000"
    )
        port map (
      I0 => acc_reg(15),
      I1 => acc_reg(31),
      I2 => P(15),
      I3 => npu_4n_araddr(1),
      I4 => npu_4n_araddr(0),
      I5 => P(31),
      O => \axi_rdata[15]_i_4_n_0\
    );
\axi_rdata[16]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000CCCCFFF0AAAA"
    )
        port map (
      I0 => \axi_rdata_reg[16]\,
      I1 => \axi_rdata_reg[16]_0\,
      I2 => \axi_rdata[16]_i_4_n_0\,
      I3 => \axi_rdata_reg[16]_1\,
      I4 => npu_4n_araddr(3),
      I5 => npu_4n_araddr(2),
      O => D(16)
    );
\axi_rdata[16]_i_4\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"2200000022F00000"
    )
        port map (
      I0 => acc_reg(16),
      I1 => acc_reg(31),
      I2 => P(16),
      I3 => npu_4n_araddr(1),
      I4 => npu_4n_araddr(0),
      I5 => P(31),
      O => \axi_rdata[16]_i_4_n_0\
    );
\axi_rdata[17]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000CCCCFFF0AAAA"
    )
        port map (
      I0 => \axi_rdata_reg[17]\,
      I1 => \axi_rdata_reg[17]_0\,
      I2 => \axi_rdata[17]_i_4_n_0\,
      I3 => \axi_rdata_reg[17]_1\,
      I4 => npu_4n_araddr(3),
      I5 => npu_4n_araddr(2),
      O => D(17)
    );
\axi_rdata[17]_i_4\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"2200000022F00000"
    )
        port map (
      I0 => acc_reg(17),
      I1 => acc_reg(31),
      I2 => P(17),
      I3 => npu_4n_araddr(1),
      I4 => npu_4n_araddr(0),
      I5 => P(31),
      O => \axi_rdata[17]_i_4_n_0\
    );
\axi_rdata[18]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000CCCCFFF0AAAA"
    )
        port map (
      I0 => \axi_rdata_reg[18]\,
      I1 => \axi_rdata_reg[18]_0\,
      I2 => \axi_rdata[18]_i_4_n_0\,
      I3 => \axi_rdata_reg[18]_1\,
      I4 => npu_4n_araddr(3),
      I5 => npu_4n_araddr(2),
      O => D(18)
    );
\axi_rdata[18]_i_4\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"2200000022F00000"
    )
        port map (
      I0 => acc_reg(18),
      I1 => acc_reg(31),
      I2 => P(18),
      I3 => npu_4n_araddr(1),
      I4 => npu_4n_araddr(0),
      I5 => P(31),
      O => \axi_rdata[18]_i_4_n_0\
    );
\axi_rdata[19]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000CCCCFFF0AAAA"
    )
        port map (
      I0 => \axi_rdata_reg[19]\,
      I1 => \axi_rdata_reg[19]_0\,
      I2 => \axi_rdata[19]_i_4_n_0\,
      I3 => \axi_rdata_reg[19]_1\,
      I4 => npu_4n_araddr(3),
      I5 => npu_4n_araddr(2),
      O => D(19)
    );
\axi_rdata[19]_i_4\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"2200000022F00000"
    )
        port map (
      I0 => acc_reg(19),
      I1 => acc_reg(31),
      I2 => P(19),
      I3 => npu_4n_araddr(1),
      I4 => npu_4n_araddr(0),
      I5 => P(31),
      O => \axi_rdata[19]_i_4_n_0\
    );
\axi_rdata[1]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000CCCCFFF0AAAA"
    )
        port map (
      I0 => \axi_rdata_reg[1]\,
      I1 => \axi_rdata_reg[1]_0\,
      I2 => \axi_rdata[1]_i_4_n_0\,
      I3 => \axi_rdata_reg[1]_1\,
      I4 => npu_4n_araddr(3),
      I5 => npu_4n_araddr(2),
      O => D(1)
    );
\axi_rdata[1]_i_4\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"2200000022F00000"
    )
        port map (
      I0 => acc_reg(1),
      I1 => acc_reg(31),
      I2 => P(1),
      I3 => npu_4n_araddr(1),
      I4 => npu_4n_araddr(0),
      I5 => P(31),
      O => \axi_rdata[1]_i_4_n_0\
    );
\axi_rdata[20]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000CCCCFFF0AAAA"
    )
        port map (
      I0 => \axi_rdata_reg[20]\,
      I1 => \axi_rdata_reg[20]_0\,
      I2 => \axi_rdata[20]_i_4_n_0\,
      I3 => \axi_rdata_reg[20]_1\,
      I4 => npu_4n_araddr(3),
      I5 => npu_4n_araddr(2),
      O => D(20)
    );
\axi_rdata[20]_i_4\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"2200000022F00000"
    )
        port map (
      I0 => acc_reg(20),
      I1 => acc_reg(31),
      I2 => P(20),
      I3 => npu_4n_araddr(1),
      I4 => npu_4n_araddr(0),
      I5 => P(31),
      O => \axi_rdata[20]_i_4_n_0\
    );
\axi_rdata[21]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000CCCCFFF0AAAA"
    )
        port map (
      I0 => \axi_rdata_reg[21]\,
      I1 => \axi_rdata_reg[21]_0\,
      I2 => \axi_rdata[21]_i_4_n_0\,
      I3 => \axi_rdata_reg[21]_1\,
      I4 => npu_4n_araddr(3),
      I5 => npu_4n_araddr(2),
      O => D(21)
    );
\axi_rdata[21]_i_4\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"2200000022F00000"
    )
        port map (
      I0 => acc_reg(21),
      I1 => acc_reg(31),
      I2 => P(21),
      I3 => npu_4n_araddr(1),
      I4 => npu_4n_araddr(0),
      I5 => P(31),
      O => \axi_rdata[21]_i_4_n_0\
    );
\axi_rdata[22]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000CCCCFFF0AAAA"
    )
        port map (
      I0 => \axi_rdata_reg[22]\,
      I1 => \axi_rdata_reg[22]_0\,
      I2 => \axi_rdata[22]_i_4_n_0\,
      I3 => \axi_rdata_reg[22]_1\,
      I4 => npu_4n_araddr(3),
      I5 => npu_4n_araddr(2),
      O => D(22)
    );
\axi_rdata[22]_i_4\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"2200000022F00000"
    )
        port map (
      I0 => acc_reg(22),
      I1 => acc_reg(31),
      I2 => P(22),
      I3 => npu_4n_araddr(1),
      I4 => npu_4n_araddr(0),
      I5 => P(31),
      O => \axi_rdata[22]_i_4_n_0\
    );
\axi_rdata[23]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000CCCCFFF0AAAA"
    )
        port map (
      I0 => \axi_rdata_reg[23]\,
      I1 => \axi_rdata_reg[23]_0\,
      I2 => \axi_rdata[23]_i_4_n_0\,
      I3 => \axi_rdata_reg[23]_1\,
      I4 => npu_4n_araddr(3),
      I5 => npu_4n_araddr(2),
      O => D(23)
    );
\axi_rdata[23]_i_4\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"2200000022F00000"
    )
        port map (
      I0 => acc_reg(23),
      I1 => acc_reg(31),
      I2 => P(23),
      I3 => npu_4n_araddr(1),
      I4 => npu_4n_araddr(0),
      I5 => P(31),
      O => \axi_rdata[23]_i_4_n_0\
    );
\axi_rdata[24]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000CCCCFFF0AAAA"
    )
        port map (
      I0 => \axi_rdata_reg[24]\,
      I1 => \axi_rdata_reg[24]_0\,
      I2 => \axi_rdata[24]_i_4_n_0\,
      I3 => \axi_rdata_reg[24]_1\,
      I4 => npu_4n_araddr(3),
      I5 => npu_4n_araddr(2),
      O => D(24)
    );
\axi_rdata[24]_i_4\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"2200000022F00000"
    )
        port map (
      I0 => acc_reg(24),
      I1 => acc_reg(31),
      I2 => P(24),
      I3 => npu_4n_araddr(1),
      I4 => npu_4n_araddr(0),
      I5 => P(31),
      O => \axi_rdata[24]_i_4_n_0\
    );
\axi_rdata[25]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000CCCCFFF0AAAA"
    )
        port map (
      I0 => \axi_rdata_reg[25]\,
      I1 => \axi_rdata_reg[25]_0\,
      I2 => \axi_rdata[25]_i_4_n_0\,
      I3 => \axi_rdata_reg[25]_1\,
      I4 => npu_4n_araddr(3),
      I5 => npu_4n_araddr(2),
      O => D(25)
    );
\axi_rdata[25]_i_4\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"2200000022F00000"
    )
        port map (
      I0 => acc_reg(25),
      I1 => acc_reg(31),
      I2 => P(25),
      I3 => npu_4n_araddr(1),
      I4 => npu_4n_araddr(0),
      I5 => P(31),
      O => \axi_rdata[25]_i_4_n_0\
    );
\axi_rdata[26]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000CCCCFFF0AAAA"
    )
        port map (
      I0 => \axi_rdata_reg[26]\,
      I1 => \axi_rdata_reg[26]_0\,
      I2 => \axi_rdata[26]_i_4_n_0\,
      I3 => \axi_rdata_reg[26]_1\,
      I4 => npu_4n_araddr(3),
      I5 => npu_4n_araddr(2),
      O => D(26)
    );
\axi_rdata[26]_i_4\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"2200000022F00000"
    )
        port map (
      I0 => acc_reg(26),
      I1 => acc_reg(31),
      I2 => P(26),
      I3 => npu_4n_araddr(1),
      I4 => npu_4n_araddr(0),
      I5 => P(31),
      O => \axi_rdata[26]_i_4_n_0\
    );
\axi_rdata[27]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000CCCCFFF0AAAA"
    )
        port map (
      I0 => \axi_rdata_reg[27]\,
      I1 => \axi_rdata_reg[27]_0\,
      I2 => \axi_rdata[27]_i_4_n_0\,
      I3 => \axi_rdata_reg[27]_1\,
      I4 => npu_4n_araddr(3),
      I5 => npu_4n_araddr(2),
      O => D(27)
    );
\axi_rdata[27]_i_4\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"2200000022F00000"
    )
        port map (
      I0 => acc_reg(27),
      I1 => acc_reg(31),
      I2 => P(27),
      I3 => npu_4n_araddr(1),
      I4 => npu_4n_araddr(0),
      I5 => P(31),
      O => \axi_rdata[27]_i_4_n_0\
    );
\axi_rdata[28]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000CCCCFFF0AAAA"
    )
        port map (
      I0 => \axi_rdata_reg[28]\,
      I1 => \axi_rdata_reg[28]_0\,
      I2 => \axi_rdata[28]_i_4_n_0\,
      I3 => \axi_rdata_reg[28]_1\,
      I4 => npu_4n_araddr(3),
      I5 => npu_4n_araddr(2),
      O => D(28)
    );
\axi_rdata[28]_i_4\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"2200000022F00000"
    )
        port map (
      I0 => acc_reg(28),
      I1 => acc_reg(31),
      I2 => P(28),
      I3 => npu_4n_araddr(1),
      I4 => npu_4n_araddr(0),
      I5 => P(31),
      O => \axi_rdata[28]_i_4_n_0\
    );
\axi_rdata[29]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000CCCCFFF0AAAA"
    )
        port map (
      I0 => \axi_rdata_reg[29]\,
      I1 => \axi_rdata_reg[29]_0\,
      I2 => \axi_rdata[29]_i_4_n_0\,
      I3 => \axi_rdata_reg[29]_1\,
      I4 => npu_4n_araddr(3),
      I5 => npu_4n_araddr(2),
      O => D(29)
    );
\axi_rdata[29]_i_4\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"2200000022F00000"
    )
        port map (
      I0 => acc_reg(29),
      I1 => acc_reg(31),
      I2 => P(29),
      I3 => npu_4n_araddr(1),
      I4 => npu_4n_araddr(0),
      I5 => P(31),
      O => \axi_rdata[29]_i_4_n_0\
    );
\axi_rdata[2]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000CCCCFFF0AAAA"
    )
        port map (
      I0 => \axi_rdata_reg[2]\,
      I1 => \axi_rdata_reg[2]_0\,
      I2 => \axi_rdata[2]_i_4_n_0\,
      I3 => \axi_rdata_reg[2]_1\,
      I4 => npu_4n_araddr(3),
      I5 => npu_4n_araddr(2),
      O => D(2)
    );
\axi_rdata[2]_i_4\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"2200000022F00000"
    )
        port map (
      I0 => acc_reg(2),
      I1 => acc_reg(31),
      I2 => P(2),
      I3 => npu_4n_araddr(1),
      I4 => npu_4n_araddr(0),
      I5 => P(31),
      O => \axi_rdata[2]_i_4_n_0\
    );
\axi_rdata[30]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000CCCCFFF0AAAA"
    )
        port map (
      I0 => \axi_rdata_reg[30]\,
      I1 => \axi_rdata_reg[30]_0\,
      I2 => \axi_rdata[30]_i_4_n_0\,
      I3 => \axi_rdata_reg[30]_1\,
      I4 => npu_4n_araddr(3),
      I5 => npu_4n_araddr(2),
      O => D(30)
    );
\axi_rdata[30]_i_4\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"2200000022F00000"
    )
        port map (
      I0 => acc_reg(30),
      I1 => acc_reg(31),
      I2 => P(30),
      I3 => npu_4n_araddr(1),
      I4 => npu_4n_araddr(0),
      I5 => P(31),
      O => \axi_rdata[30]_i_4_n_0\
    );
\axi_rdata[31]_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => npu_4n_aresetn,
      O => \^p_0_in__0\
    );
\axi_rdata[3]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000CCCCFFF0AAAA"
    )
        port map (
      I0 => \axi_rdata_reg[3]\,
      I1 => \axi_rdata_reg[3]_0\,
      I2 => \axi_rdata[3]_i_4_n_0\,
      I3 => \axi_rdata_reg[3]_1\,
      I4 => npu_4n_araddr(3),
      I5 => npu_4n_araddr(2),
      O => D(3)
    );
\axi_rdata[3]_i_4\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"2200000022F00000"
    )
        port map (
      I0 => acc_reg(3),
      I1 => acc_reg(31),
      I2 => P(3),
      I3 => npu_4n_araddr(1),
      I4 => npu_4n_araddr(0),
      I5 => P(31),
      O => \axi_rdata[3]_i_4_n_0\
    );
\axi_rdata[4]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000CCCCFFF0AAAA"
    )
        port map (
      I0 => \axi_rdata_reg[4]\,
      I1 => \axi_rdata_reg[4]_0\,
      I2 => \axi_rdata[4]_i_4_n_0\,
      I3 => \axi_rdata_reg[4]_1\,
      I4 => npu_4n_araddr(3),
      I5 => npu_4n_araddr(2),
      O => D(4)
    );
\axi_rdata[4]_i_4\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"2200000022F00000"
    )
        port map (
      I0 => acc_reg(4),
      I1 => acc_reg(31),
      I2 => P(4),
      I3 => npu_4n_araddr(1),
      I4 => npu_4n_araddr(0),
      I5 => P(31),
      O => \axi_rdata[4]_i_4_n_0\
    );
\axi_rdata[5]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000CCCCFFF0AAAA"
    )
        port map (
      I0 => \axi_rdata_reg[5]\,
      I1 => \axi_rdata_reg[5]_0\,
      I2 => \axi_rdata[5]_i_4_n_0\,
      I3 => \axi_rdata_reg[5]_1\,
      I4 => npu_4n_araddr(3),
      I5 => npu_4n_araddr(2),
      O => D(5)
    );
\axi_rdata[5]_i_4\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"2200000022F00000"
    )
        port map (
      I0 => acc_reg(5),
      I1 => acc_reg(31),
      I2 => P(5),
      I3 => npu_4n_araddr(1),
      I4 => npu_4n_araddr(0),
      I5 => P(31),
      O => \axi_rdata[5]_i_4_n_0\
    );
\axi_rdata[6]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000CCCCFFF0AAAA"
    )
        port map (
      I0 => \axi_rdata_reg[6]\,
      I1 => \axi_rdata_reg[6]_0\,
      I2 => \axi_rdata[6]_i_4_n_0\,
      I3 => \axi_rdata_reg[6]_1\,
      I4 => npu_4n_araddr(3),
      I5 => npu_4n_araddr(2),
      O => D(6)
    );
\axi_rdata[6]_i_4\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"2200000022F00000"
    )
        port map (
      I0 => acc_reg(6),
      I1 => acc_reg(31),
      I2 => P(6),
      I3 => npu_4n_araddr(1),
      I4 => npu_4n_araddr(0),
      I5 => P(31),
      O => \axi_rdata[6]_i_4_n_0\
    );
\axi_rdata[7]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000CCCCFFF0AAAA"
    )
        port map (
      I0 => \axi_rdata_reg[7]\,
      I1 => \axi_rdata_reg[7]_0\,
      I2 => \axi_rdata[7]_i_4_n_0\,
      I3 => \axi_rdata_reg[7]_1\,
      I4 => npu_4n_araddr(3),
      I5 => npu_4n_araddr(2),
      O => D(7)
    );
\axi_rdata[7]_i_4\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"2200000022F00000"
    )
        port map (
      I0 => acc_reg(7),
      I1 => acc_reg(31),
      I2 => P(7),
      I3 => npu_4n_araddr(1),
      I4 => npu_4n_araddr(0),
      I5 => P(31),
      O => \axi_rdata[7]_i_4_n_0\
    );
\axi_rdata[8]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000CCCCFFF0AAAA"
    )
        port map (
      I0 => \axi_rdata_reg[8]\,
      I1 => \axi_rdata_reg[8]_0\,
      I2 => \axi_rdata[8]_i_4_n_0\,
      I3 => \axi_rdata_reg[8]_1\,
      I4 => npu_4n_araddr(3),
      I5 => npu_4n_araddr(2),
      O => D(8)
    );
\axi_rdata[8]_i_4\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"2200000022F00000"
    )
        port map (
      I0 => acc_reg(8),
      I1 => acc_reg(31),
      I2 => P(8),
      I3 => npu_4n_araddr(1),
      I4 => npu_4n_araddr(0),
      I5 => P(31),
      O => \axi_rdata[8]_i_4_n_0\
    );
\axi_rdata[9]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000CCCCFFF0AAAA"
    )
        port map (
      I0 => \axi_rdata_reg[9]\,
      I1 => \axi_rdata_reg[9]_0\,
      I2 => \axi_rdata[9]_i_4_n_0\,
      I3 => \axi_rdata_reg[9]_1\,
      I4 => npu_4n_araddr(3),
      I5 => npu_4n_araddr(2),
      O => D(9)
    );
\axi_rdata[9]_i_4\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"2200000022F00000"
    )
        port map (
      I0 => acc_reg(9),
      I1 => acc_reg(31),
      I2 => P(9),
      I3 => npu_4n_araddr(1),
      I4 => npu_4n_araddr(0),
      I5 => P(31),
      O => \axi_rdata[9]_i_4_n_0\
    );
\loadb[3]_i_3\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => \loadb_reg[3]\(0),
      I1 => \loadb_reg[3]_0\,
      I2 => npu_4n_awaddr(0),
      O => \^awaddr_lat_reg[5]\(0)
    );
\slv_reg0[24]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => \slv_reg3_reg[31]\(0),
      I1 => acc0_1,
      I2 => npu_4n_wdata(0),
      O => \^wdata_lat_reg[31]\(0)
    );
\slv_reg0[25]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => \slv_reg3_reg[31]\(1),
      I1 => acc0_1,
      I2 => npu_4n_wdata(1),
      O => \^wdata_lat_reg[31]\(1)
    );
\slv_reg0[26]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => \slv_reg3_reg[31]\(2),
      I1 => acc0_1,
      I2 => npu_4n_wdata(2),
      O => \^wdata_lat_reg[31]\(2)
    );
\slv_reg0[27]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => \slv_reg3_reg[31]\(3),
      I1 => acc0_1,
      I2 => npu_4n_wdata(3),
      O => \^wdata_lat_reg[31]\(3)
    );
\slv_reg0[28]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => \slv_reg3_reg[31]\(4),
      I1 => acc0_1,
      I2 => npu_4n_wdata(4),
      O => \^wdata_lat_reg[31]\(4)
    );
\slv_reg0[29]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => \slv_reg3_reg[31]\(5),
      I1 => acc0_1,
      I2 => npu_4n_wdata(5),
      O => \^wdata_lat_reg[31]\(5)
    );
\slv_reg0[30]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => \slv_reg3_reg[31]\(6),
      I1 => acc0_1,
      I2 => npu_4n_wdata(6),
      O => \^wdata_lat_reg[31]\(6)
    );
\slv_reg0[31]_i_2\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => \slv_reg3_reg[31]\(7),
      I1 => acc0_1,
      I2 => npu_4n_wdata(7),
      O => \^wdata_lat_reg[31]\(7)
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity NPU_Block_Design_npu_4n_0_0_mac_3 is
  port (
    acc0_0 : out STD_LOGIC;
    acc0_1 : out STD_LOGIC;
    acc0_2 : out STD_LOGIC;
    acc0_3 : out STD_LOGIC;
    acc0_4 : out STD_LOGIC;
    acc0_5 : out STD_LOGIC;
    acc0_6 : out STD_LOGIC;
    acc0_7 : out STD_LOGIC;
    acc0_8 : out STD_LOGIC;
    acc0_9 : out STD_LOGIC;
    acc0_10 : out STD_LOGIC;
    acc0_11 : out STD_LOGIC;
    acc0_12 : out STD_LOGIC;
    acc0_13 : out STD_LOGIC;
    acc0_14 : out STD_LOGIC;
    acc0_15 : out STD_LOGIC;
    acc0_16 : out STD_LOGIC;
    acc0_17 : out STD_LOGIC;
    acc0_18 : out STD_LOGIC;
    acc0_19 : out STD_LOGIC;
    acc0_20 : out STD_LOGIC;
    acc0_21 : out STD_LOGIC;
    acc0_22 : out STD_LOGIC;
    acc0_23 : out STD_LOGIC;
    acc0_24 : out STD_LOGIC;
    acc0_25 : out STD_LOGIC;
    acc0_26 : out STD_LOGIC;
    acc0_27 : out STD_LOGIC;
    acc0_28 : out STD_LOGIC;
    acc0_29 : out STD_LOGIC;
    acc0_30 : out STD_LOGIC;
    D : out STD_LOGIC_VECTOR ( 7 downto 0 );
    P : in STD_LOGIC_VECTOR ( 31 downto 0 );
    npu_4n_araddr : in STD_LOGIC_VECTOR ( 1 downto 0 );
    Q : in STD_LOGIC_VECTOR ( 0 to 0 );
    acc0_31 : in STD_LOGIC;
    npu_4n_wstrb : in STD_LOGIC_VECTOR ( 0 to 0 );
    acc0_32 : in STD_LOGIC;
    npu_4n_aresetn : in STD_LOGIC;
    \slv_reg3_reg[23]\ : in STD_LOGIC_VECTOR ( 7 downto 0 );
    npu_4n_wdata : in STD_LOGIC_VECTOR ( 7 downto 0 );
    E : in STD_LOGIC_VECTOR ( 0 to 0 );
    npu_4n_aclk : in STD_LOGIC;
    \p_0_in__0\ : in STD_LOGIC;
    RSTP : in STD_LOGIC;
    B : in STD_LOGIC_VECTOR ( 7 downto 0 );
    acc0_33 : in STD_LOGIC_VECTOR ( 31 downto 0 );
    DUMMY_MUX_Z : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of NPU_Block_Design_npu_4n_0_0_mac_3 : entity is "mac";
end NPU_Block_Design_npu_4n_0_0_mac_3;

architecture STRUCTURE of NPU_Block_Design_npu_4n_0_0_mac_3 is
  signal \^d\ : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal \acc0_i_1__0_n_0\ : STD_LOGIC;
  signal \acc0_i_2__1_n_0\ : STD_LOGIC;
  signal \acc0_i_3__0_n_0\ : STD_LOGIC;
  signal \acc0_i_4__0_n_0\ : STD_LOGIC;
  signal \acc0_i_5__0_n_0\ : STD_LOGIC;
  signal \acc0_i_6__0_n_0\ : STD_LOGIC;
  signal \acc0_i_7__0_n_0\ : STD_LOGIC;
  signal \acc0_i_8__0_n_0\ : STD_LOGIC;
  signal acc0_i_9_n_0 : STD_LOGIC;
  signal acc_reg : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal NLW_acc0_CARRYCASCOUT_UNCONNECTED : STD_LOGIC;
  signal NLW_acc0_MULTSIGNOUT_UNCONNECTED : STD_LOGIC;
  signal NLW_acc0_OVERFLOW_UNCONNECTED : STD_LOGIC;
  signal NLW_acc0_PATTERNBDETECT_UNCONNECTED : STD_LOGIC;
  signal NLW_acc0_PATTERNDETECT_UNCONNECTED : STD_LOGIC;
  signal NLW_acc0_UNDERFLOW_UNCONNECTED : STD_LOGIC;
  signal NLW_acc0_ACOUT_UNCONNECTED : STD_LOGIC_VECTOR ( 29 downto 0 );
  signal NLW_acc0_BCOUT_UNCONNECTED : STD_LOGIC_VECTOR ( 17 downto 0 );
  signal NLW_acc0_CARRYOUT_UNCONNECTED : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal NLW_acc0_P_UNCONNECTED : STD_LOGIC_VECTOR ( 47 downto 32 );
  signal NLW_acc0_PCOUT_UNCONNECTED : STD_LOGIC_VECTOR ( 47 downto 0 );
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of \slv_reg0[16]_i_1\ : label is "soft_lutpair8";
  attribute SOFT_HLUTNM of \slv_reg0[17]_i_1\ : label is "soft_lutpair8";
  attribute SOFT_HLUTNM of \slv_reg0[18]_i_1\ : label is "soft_lutpair7";
  attribute SOFT_HLUTNM of \slv_reg0[19]_i_1\ : label is "soft_lutpair7";
  attribute SOFT_HLUTNM of \slv_reg0[20]_i_1\ : label is "soft_lutpair6";
  attribute SOFT_HLUTNM of \slv_reg0[21]_i_1\ : label is "soft_lutpair6";
  attribute SOFT_HLUTNM of \slv_reg0[22]_i_1\ : label is "soft_lutpair5";
  attribute SOFT_HLUTNM of \slv_reg0[23]_i_2\ : label is "soft_lutpair5";
begin
  D(7 downto 0) <= \^d\(7 downto 0);
acc0: unisim.vcomponents.DSP48E1
    generic map(
      ACASCREG => 1,
      ADREG => 1,
      ALUMODEREG => 0,
      AREG => 1,
      AUTORESET_PATDET => "NO_RESET",
      A_INPUT => "DIRECT",
      BCASCREG => 1,
      BREG => 1,
      B_INPUT => "DIRECT",
      CARRYINREG => 0,
      CARRYINSELREG => 0,
      CREG => 0,
      DREG => 1,
      INMODEREG => 0,
      MASK => X"3FFFFFFFFFFF",
      MREG => 1,
      OPMODEREG => 0,
      PATTERN => X"000000000000",
      PREG => 1,
      SEL_MASK => "MASK",
      SEL_PATTERN => "PATTERN",
      USE_DPORT => false,
      USE_MULT => "MULTIPLY",
      USE_PATTERN_DETECT => "NO_PATDET",
      USE_SIMD => "ONE48"
    )
        port map (
      A(29) => \acc0_i_1__0_n_0\,
      A(28) => \acc0_i_1__0_n_0\,
      A(27) => \acc0_i_1__0_n_0\,
      A(26) => \acc0_i_1__0_n_0\,
      A(25) => \acc0_i_1__0_n_0\,
      A(24) => \acc0_i_1__0_n_0\,
      A(23) => \acc0_i_1__0_n_0\,
      A(22) => \acc0_i_1__0_n_0\,
      A(21) => \acc0_i_1__0_n_0\,
      A(20) => \acc0_i_1__0_n_0\,
      A(19) => \acc0_i_1__0_n_0\,
      A(18) => \acc0_i_1__0_n_0\,
      A(17) => \acc0_i_1__0_n_0\,
      A(16) => \acc0_i_1__0_n_0\,
      A(15) => \acc0_i_1__0_n_0\,
      A(14) => \acc0_i_1__0_n_0\,
      A(13) => \acc0_i_1__0_n_0\,
      A(12) => \acc0_i_1__0_n_0\,
      A(11) => \acc0_i_1__0_n_0\,
      A(10) => \acc0_i_1__0_n_0\,
      A(9) => \acc0_i_1__0_n_0\,
      A(8) => \acc0_i_1__0_n_0\,
      A(7) => \acc0_i_1__0_n_0\,
      A(6) => \acc0_i_2__1_n_0\,
      A(5) => \acc0_i_3__0_n_0\,
      A(4) => \acc0_i_4__0_n_0\,
      A(3) => \acc0_i_5__0_n_0\,
      A(2) => \acc0_i_6__0_n_0\,
      A(1) => \acc0_i_7__0_n_0\,
      A(0) => \acc0_i_8__0_n_0\,
      ACIN(29 downto 0) => B"000000000000000000000000000000",
      ACOUT(29 downto 0) => NLW_acc0_ACOUT_UNCONNECTED(29 downto 0),
      ALUMODE(3 downto 0) => B"0000",
      B(17) => B(7),
      B(16) => B(7),
      B(15) => B(7),
      B(14) => B(7),
      B(13) => B(7),
      B(12) => B(7),
      B(11) => B(7),
      B(10) => B(7),
      B(9) => B(7),
      B(8) => B(7),
      B(7 downto 0) => B(7 downto 0),
      BCIN(17 downto 0) => B"000000000000000000",
      BCOUT(17 downto 0) => NLW_acc0_BCOUT_UNCONNECTED(17 downto 0),
      C(47 downto 32) => B"0000000000000000",
      C(31 downto 0) => acc0_33(31 downto 0),
      CARRYCASCIN => '0',
      CARRYCASCOUT => NLW_acc0_CARRYCASCOUT_UNCONNECTED,
      CARRYIN => '0',
      CARRYINSEL(2 downto 0) => B"000",
      CARRYOUT(3 downto 0) => NLW_acc0_CARRYOUT_UNCONNECTED(3 downto 0),
      CEA1 => '0',
      CEA2 => '1',
      CEAD => '0',
      CEALUMODE => '0',
      CEB1 => '0',
      CEB2 => E(0),
      CEC => '0',
      CECARRYIN => '0',
      CECTRL => '0',
      CED => '0',
      CEINMODE => '0',
      CEM => '1',
      CEP => '1',
      CLK => npu_4n_aclk,
      D(24 downto 0) => B"0000000000000000000000000",
      INMODE(4 downto 0) => B"00000",
      MULTSIGNIN => '0',
      MULTSIGNOUT => NLW_acc0_MULTSIGNOUT_UNCONNECTED,
      OPMODE(6 downto 5) => B"01",
      OPMODE(4) => DUMMY_MUX_Z,
      OPMODE(3) => '0',
      OPMODE(2) => acc0_i_9_n_0,
      OPMODE(1) => '0',
      OPMODE(0) => acc0_i_9_n_0,
      OVERFLOW => NLW_acc0_OVERFLOW_UNCONNECTED,
      P(47 downto 32) => NLW_acc0_P_UNCONNECTED(47 downto 32),
      P(31 downto 0) => acc_reg(31 downto 0),
      PATTERNBDETECT => NLW_acc0_PATTERNBDETECT_UNCONNECTED,
      PATTERNDETECT => NLW_acc0_PATTERNDETECT_UNCONNECTED,
      PCIN(47 downto 0) => B"000000000000000000000000000000000000000000000000",
      PCOUT(47 downto 0) => NLW_acc0_PCOUT_UNCONNECTED(47 downto 0),
      RSTA => '0',
      RSTALLCARRYIN => '0',
      RSTALUMODE => '0',
      RSTB => \p_0_in__0\,
      RSTC => '0',
      RSTCTRL => '0',
      RSTD => '0',
      RSTINMODE => '0',
      RSTM => RSTP,
      RSTP => RSTP,
      UNDERFLOW => NLW_acc0_UNDERFLOW_UNCONNECTED
    );
\acc0_i_1__0\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"B800000000000000"
    )
        port map (
      I0 => Q(0),
      I1 => acc0_31,
      I2 => npu_4n_wstrb(0),
      I3 => acc0_32,
      I4 => npu_4n_aresetn,
      I5 => \^d\(7),
      O => \acc0_i_1__0_n_0\
    );
\acc0_i_2__1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"B800000000000000"
    )
        port map (
      I0 => Q(0),
      I1 => acc0_31,
      I2 => npu_4n_wstrb(0),
      I3 => acc0_32,
      I4 => npu_4n_aresetn,
      I5 => \^d\(6),
      O => \acc0_i_2__1_n_0\
    );
\acc0_i_3__0\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"B800000000000000"
    )
        port map (
      I0 => Q(0),
      I1 => acc0_31,
      I2 => npu_4n_wstrb(0),
      I3 => acc0_32,
      I4 => npu_4n_aresetn,
      I5 => \^d\(5),
      O => \acc0_i_3__0_n_0\
    );
\acc0_i_4__0\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"B800000000000000"
    )
        port map (
      I0 => Q(0),
      I1 => acc0_31,
      I2 => npu_4n_wstrb(0),
      I3 => acc0_32,
      I4 => npu_4n_aresetn,
      I5 => \^d\(4),
      O => \acc0_i_4__0_n_0\
    );
\acc0_i_5__0\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"B800000000000000"
    )
        port map (
      I0 => Q(0),
      I1 => acc0_31,
      I2 => npu_4n_wstrb(0),
      I3 => acc0_32,
      I4 => npu_4n_aresetn,
      I5 => \^d\(3),
      O => \acc0_i_5__0_n_0\
    );
\acc0_i_6__0\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"B800000000000000"
    )
        port map (
      I0 => Q(0),
      I1 => acc0_31,
      I2 => npu_4n_wstrb(0),
      I3 => acc0_32,
      I4 => npu_4n_aresetn,
      I5 => \^d\(2),
      O => \acc0_i_6__0_n_0\
    );
\acc0_i_7__0\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"B800000000000000"
    )
        port map (
      I0 => Q(0),
      I1 => acc0_31,
      I2 => npu_4n_wstrb(0),
      I3 => acc0_32,
      I4 => npu_4n_aresetn,
      I5 => \^d\(1),
      O => \acc0_i_7__0_n_0\
    );
\acc0_i_8__0\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"B800000000000000"
    )
        port map (
      I0 => Q(0),
      I1 => acc0_31,
      I2 => npu_4n_wstrb(0),
      I3 => acc0_32,
      I4 => npu_4n_aresetn,
      I5 => \^d\(0),
      O => \acc0_i_8__0_n_0\
    );
acc0_i_9: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => DUMMY_MUX_Z,
      O => acc0_i_9_n_0
    );
\axi_rdata[0]_i_5\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00220000002200F0"
    )
        port map (
      I0 => acc_reg(0),
      I1 => acc_reg(31),
      I2 => P(0),
      I3 => npu_4n_araddr(0),
      I4 => npu_4n_araddr(1),
      I5 => P(31),
      O => acc0_0
    );
\axi_rdata[10]_i_5\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00220000002200F0"
    )
        port map (
      I0 => acc_reg(10),
      I1 => acc_reg(31),
      I2 => P(10),
      I3 => npu_4n_araddr(0),
      I4 => npu_4n_araddr(1),
      I5 => P(31),
      O => acc0_10
    );
\axi_rdata[11]_i_5\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00220000002200F0"
    )
        port map (
      I0 => acc_reg(11),
      I1 => acc_reg(31),
      I2 => P(11),
      I3 => npu_4n_araddr(0),
      I4 => npu_4n_araddr(1),
      I5 => P(31),
      O => acc0_11
    );
\axi_rdata[12]_i_5\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00220000002200F0"
    )
        port map (
      I0 => acc_reg(12),
      I1 => acc_reg(31),
      I2 => P(12),
      I3 => npu_4n_araddr(0),
      I4 => npu_4n_araddr(1),
      I5 => P(31),
      O => acc0_12
    );
\axi_rdata[13]_i_5\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00220000002200F0"
    )
        port map (
      I0 => acc_reg(13),
      I1 => acc_reg(31),
      I2 => P(13),
      I3 => npu_4n_araddr(0),
      I4 => npu_4n_araddr(1),
      I5 => P(31),
      O => acc0_13
    );
\axi_rdata[14]_i_5\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00220000002200F0"
    )
        port map (
      I0 => acc_reg(14),
      I1 => acc_reg(31),
      I2 => P(14),
      I3 => npu_4n_araddr(0),
      I4 => npu_4n_araddr(1),
      I5 => P(31),
      O => acc0_14
    );
\axi_rdata[15]_i_5\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00220000002200F0"
    )
        port map (
      I0 => acc_reg(15),
      I1 => acc_reg(31),
      I2 => P(15),
      I3 => npu_4n_araddr(0),
      I4 => npu_4n_araddr(1),
      I5 => P(31),
      O => acc0_15
    );
\axi_rdata[16]_i_5\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00220000002200F0"
    )
        port map (
      I0 => acc_reg(16),
      I1 => acc_reg(31),
      I2 => P(16),
      I3 => npu_4n_araddr(0),
      I4 => npu_4n_araddr(1),
      I5 => P(31),
      O => acc0_16
    );
\axi_rdata[17]_i_5\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00220000002200F0"
    )
        port map (
      I0 => acc_reg(17),
      I1 => acc_reg(31),
      I2 => P(17),
      I3 => npu_4n_araddr(0),
      I4 => npu_4n_araddr(1),
      I5 => P(31),
      O => acc0_17
    );
\axi_rdata[18]_i_5\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00220000002200F0"
    )
        port map (
      I0 => acc_reg(18),
      I1 => acc_reg(31),
      I2 => P(18),
      I3 => npu_4n_araddr(0),
      I4 => npu_4n_araddr(1),
      I5 => P(31),
      O => acc0_18
    );
\axi_rdata[19]_i_5\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00220000002200F0"
    )
        port map (
      I0 => acc_reg(19),
      I1 => acc_reg(31),
      I2 => P(19),
      I3 => npu_4n_araddr(0),
      I4 => npu_4n_araddr(1),
      I5 => P(31),
      O => acc0_19
    );
\axi_rdata[1]_i_5\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00220000002200F0"
    )
        port map (
      I0 => acc_reg(1),
      I1 => acc_reg(31),
      I2 => P(1),
      I3 => npu_4n_araddr(0),
      I4 => npu_4n_araddr(1),
      I5 => P(31),
      O => acc0_1
    );
\axi_rdata[20]_i_5\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00220000002200F0"
    )
        port map (
      I0 => acc_reg(20),
      I1 => acc_reg(31),
      I2 => P(20),
      I3 => npu_4n_araddr(0),
      I4 => npu_4n_araddr(1),
      I5 => P(31),
      O => acc0_20
    );
\axi_rdata[21]_i_5\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00220000002200F0"
    )
        port map (
      I0 => acc_reg(21),
      I1 => acc_reg(31),
      I2 => P(21),
      I3 => npu_4n_araddr(0),
      I4 => npu_4n_araddr(1),
      I5 => P(31),
      O => acc0_21
    );
\axi_rdata[22]_i_5\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00220000002200F0"
    )
        port map (
      I0 => acc_reg(22),
      I1 => acc_reg(31),
      I2 => P(22),
      I3 => npu_4n_araddr(0),
      I4 => npu_4n_araddr(1),
      I5 => P(31),
      O => acc0_22
    );
\axi_rdata[23]_i_5\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00220000002200F0"
    )
        port map (
      I0 => acc_reg(23),
      I1 => acc_reg(31),
      I2 => P(23),
      I3 => npu_4n_araddr(0),
      I4 => npu_4n_araddr(1),
      I5 => P(31),
      O => acc0_23
    );
\axi_rdata[24]_i_5\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00220000002200F0"
    )
        port map (
      I0 => acc_reg(24),
      I1 => acc_reg(31),
      I2 => P(24),
      I3 => npu_4n_araddr(0),
      I4 => npu_4n_araddr(1),
      I5 => P(31),
      O => acc0_24
    );
\axi_rdata[25]_i_5\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00220000002200F0"
    )
        port map (
      I0 => acc_reg(25),
      I1 => acc_reg(31),
      I2 => P(25),
      I3 => npu_4n_araddr(0),
      I4 => npu_4n_araddr(1),
      I5 => P(31),
      O => acc0_25
    );
\axi_rdata[26]_i_5\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00220000002200F0"
    )
        port map (
      I0 => acc_reg(26),
      I1 => acc_reg(31),
      I2 => P(26),
      I3 => npu_4n_araddr(0),
      I4 => npu_4n_araddr(1),
      I5 => P(31),
      O => acc0_26
    );
\axi_rdata[27]_i_5\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00220000002200F0"
    )
        port map (
      I0 => acc_reg(27),
      I1 => acc_reg(31),
      I2 => P(27),
      I3 => npu_4n_araddr(0),
      I4 => npu_4n_araddr(1),
      I5 => P(31),
      O => acc0_27
    );
\axi_rdata[28]_i_5\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00220000002200F0"
    )
        port map (
      I0 => acc_reg(28),
      I1 => acc_reg(31),
      I2 => P(28),
      I3 => npu_4n_araddr(0),
      I4 => npu_4n_araddr(1),
      I5 => P(31),
      O => acc0_28
    );
\axi_rdata[29]_i_5\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00220000002200F0"
    )
        port map (
      I0 => acc_reg(29),
      I1 => acc_reg(31),
      I2 => P(29),
      I3 => npu_4n_araddr(0),
      I4 => npu_4n_araddr(1),
      I5 => P(31),
      O => acc0_29
    );
\axi_rdata[2]_i_5\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00220000002200F0"
    )
        port map (
      I0 => acc_reg(2),
      I1 => acc_reg(31),
      I2 => P(2),
      I3 => npu_4n_araddr(0),
      I4 => npu_4n_araddr(1),
      I5 => P(31),
      O => acc0_2
    );
\axi_rdata[30]_i_5\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00220000002200F0"
    )
        port map (
      I0 => acc_reg(30),
      I1 => acc_reg(31),
      I2 => P(30),
      I3 => npu_4n_araddr(0),
      I4 => npu_4n_araddr(1),
      I5 => P(31),
      O => acc0_30
    );
\axi_rdata[3]_i_5\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00220000002200F0"
    )
        port map (
      I0 => acc_reg(3),
      I1 => acc_reg(31),
      I2 => P(3),
      I3 => npu_4n_araddr(0),
      I4 => npu_4n_araddr(1),
      I5 => P(31),
      O => acc0_3
    );
\axi_rdata[4]_i_5\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00220000002200F0"
    )
        port map (
      I0 => acc_reg(4),
      I1 => acc_reg(31),
      I2 => P(4),
      I3 => npu_4n_araddr(0),
      I4 => npu_4n_araddr(1),
      I5 => P(31),
      O => acc0_4
    );
\axi_rdata[5]_i_5\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00220000002200F0"
    )
        port map (
      I0 => acc_reg(5),
      I1 => acc_reg(31),
      I2 => P(5),
      I3 => npu_4n_araddr(0),
      I4 => npu_4n_araddr(1),
      I5 => P(31),
      O => acc0_5
    );
\axi_rdata[6]_i_5\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00220000002200F0"
    )
        port map (
      I0 => acc_reg(6),
      I1 => acc_reg(31),
      I2 => P(6),
      I3 => npu_4n_araddr(0),
      I4 => npu_4n_araddr(1),
      I5 => P(31),
      O => acc0_6
    );
\axi_rdata[7]_i_5\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00220000002200F0"
    )
        port map (
      I0 => acc_reg(7),
      I1 => acc_reg(31),
      I2 => P(7),
      I3 => npu_4n_araddr(0),
      I4 => npu_4n_araddr(1),
      I5 => P(31),
      O => acc0_7
    );
\axi_rdata[8]_i_5\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00220000002200F0"
    )
        port map (
      I0 => acc_reg(8),
      I1 => acc_reg(31),
      I2 => P(8),
      I3 => npu_4n_araddr(0),
      I4 => npu_4n_araddr(1),
      I5 => P(31),
      O => acc0_8
    );
\axi_rdata[9]_i_5\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00220000002200F0"
    )
        port map (
      I0 => acc_reg(9),
      I1 => acc_reg(31),
      I2 => P(9),
      I3 => npu_4n_araddr(0),
      I4 => npu_4n_araddr(1),
      I5 => P(31),
      O => acc0_9
    );
\slv_reg0[16]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => \slv_reg3_reg[23]\(0),
      I1 => acc0_31,
      I2 => npu_4n_wdata(0),
      O => \^d\(0)
    );
\slv_reg0[17]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => \slv_reg3_reg[23]\(1),
      I1 => acc0_31,
      I2 => npu_4n_wdata(1),
      O => \^d\(1)
    );
\slv_reg0[18]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => \slv_reg3_reg[23]\(2),
      I1 => acc0_31,
      I2 => npu_4n_wdata(2),
      O => \^d\(2)
    );
\slv_reg0[19]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => \slv_reg3_reg[23]\(3),
      I1 => acc0_31,
      I2 => npu_4n_wdata(3),
      O => \^d\(3)
    );
\slv_reg0[20]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => \slv_reg3_reg[23]\(4),
      I1 => acc0_31,
      I2 => npu_4n_wdata(4),
      O => \^d\(4)
    );
\slv_reg0[21]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => \slv_reg3_reg[23]\(5),
      I1 => acc0_31,
      I2 => npu_4n_wdata(5),
      O => \^d\(5)
    );
\slv_reg0[22]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => \slv_reg3_reg[23]\(6),
      I1 => acc0_31,
      I2 => npu_4n_wdata(6),
      O => \^d\(6)
    );
\slv_reg0[23]_i_2\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => \slv_reg3_reg[23]\(7),
      I1 => acc0_31,
      I2 => npu_4n_wdata(7),
      O => \^d\(7)
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity NPU_Block_Design_npu_4n_0_0_mac_4 is
  port (
    D : out STD_LOGIC_VECTOR ( 7 downto 0 );
    P : out STD_LOGIC_VECTOR ( 31 downto 0 );
    Q : in STD_LOGIC_VECTOR ( 0 to 0 );
    acc0_0 : in STD_LOGIC;
    npu_4n_wstrb : in STD_LOGIC_VECTOR ( 0 to 0 );
    acc0_1 : in STD_LOGIC;
    npu_4n_aresetn : in STD_LOGIC;
    \slv_reg3_reg[15]\ : in STD_LOGIC_VECTOR ( 7 downto 0 );
    npu_4n_wdata : in STD_LOGIC_VECTOR ( 7 downto 0 );
    E : in STD_LOGIC_VECTOR ( 0 to 0 );
    npu_4n_aclk : in STD_LOGIC;
    \p_0_in__0\ : in STD_LOGIC;
    RSTP : in STD_LOGIC;
    B : in STD_LOGIC_VECTOR ( 7 downto 0 );
    acc0_2 : in STD_LOGIC_VECTOR ( 31 downto 0 );
    DUMMY_MUX_Z : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of NPU_Block_Design_npu_4n_0_0_mac_4 : entity is "mac";
end NPU_Block_Design_npu_4n_0_0_mac_4;

architecture STRUCTURE of NPU_Block_Design_npu_4n_0_0_mac_4 is
  signal \^d\ : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal acc0_i_1_n_0 : STD_LOGIC;
  signal \acc0_i_2__0_n_0\ : STD_LOGIC;
  signal acc0_i_3_n_0 : STD_LOGIC;
  signal acc0_i_4_n_0 : STD_LOGIC;
  signal acc0_i_5_n_0 : STD_LOGIC;
  signal acc0_i_6_n_0 : STD_LOGIC;
  signal acc0_i_7_n_0 : STD_LOGIC;
  signal acc0_i_8_n_0 : STD_LOGIC;
  signal acc0_i_9_n_0 : STD_LOGIC;
  signal NLW_acc0_CARRYCASCOUT_UNCONNECTED : STD_LOGIC;
  signal NLW_acc0_MULTSIGNOUT_UNCONNECTED : STD_LOGIC;
  signal NLW_acc0_OVERFLOW_UNCONNECTED : STD_LOGIC;
  signal NLW_acc0_PATTERNBDETECT_UNCONNECTED : STD_LOGIC;
  signal NLW_acc0_PATTERNDETECT_UNCONNECTED : STD_LOGIC;
  signal NLW_acc0_UNDERFLOW_UNCONNECTED : STD_LOGIC;
  signal NLW_acc0_ACOUT_UNCONNECTED : STD_LOGIC_VECTOR ( 29 downto 0 );
  signal NLW_acc0_BCOUT_UNCONNECTED : STD_LOGIC_VECTOR ( 17 downto 0 );
  signal NLW_acc0_CARRYOUT_UNCONNECTED : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal NLW_acc0_P_UNCONNECTED : STD_LOGIC_VECTOR ( 47 downto 32 );
  signal NLW_acc0_PCOUT_UNCONNECTED : STD_LOGIC_VECTOR ( 47 downto 0 );
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of \slv_reg0[10]_i_1\ : label is "soft_lutpair3";
  attribute SOFT_HLUTNM of \slv_reg0[11]_i_1\ : label is "soft_lutpair3";
  attribute SOFT_HLUTNM of \slv_reg0[12]_i_1\ : label is "soft_lutpair2";
  attribute SOFT_HLUTNM of \slv_reg0[13]_i_1\ : label is "soft_lutpair2";
  attribute SOFT_HLUTNM of \slv_reg0[14]_i_1\ : label is "soft_lutpair1";
  attribute SOFT_HLUTNM of \slv_reg0[15]_i_2\ : label is "soft_lutpair1";
  attribute SOFT_HLUTNM of \slv_reg0[8]_i_1\ : label is "soft_lutpair4";
  attribute SOFT_HLUTNM of \slv_reg0[9]_i_1\ : label is "soft_lutpair4";
begin
  D(7 downto 0) <= \^d\(7 downto 0);
acc0: unisim.vcomponents.DSP48E1
    generic map(
      ACASCREG => 1,
      ADREG => 1,
      ALUMODEREG => 0,
      AREG => 1,
      AUTORESET_PATDET => "NO_RESET",
      A_INPUT => "DIRECT",
      BCASCREG => 1,
      BREG => 1,
      B_INPUT => "DIRECT",
      CARRYINREG => 0,
      CARRYINSELREG => 0,
      CREG => 0,
      DREG => 1,
      INMODEREG => 0,
      MASK => X"3FFFFFFFFFFF",
      MREG => 1,
      OPMODEREG => 0,
      PATTERN => X"000000000000",
      PREG => 1,
      SEL_MASK => "MASK",
      SEL_PATTERN => "PATTERN",
      USE_DPORT => false,
      USE_MULT => "MULTIPLY",
      USE_PATTERN_DETECT => "NO_PATDET",
      USE_SIMD => "ONE48"
    )
        port map (
      A(29) => acc0_i_1_n_0,
      A(28) => acc0_i_1_n_0,
      A(27) => acc0_i_1_n_0,
      A(26) => acc0_i_1_n_0,
      A(25) => acc0_i_1_n_0,
      A(24) => acc0_i_1_n_0,
      A(23) => acc0_i_1_n_0,
      A(22) => acc0_i_1_n_0,
      A(21) => acc0_i_1_n_0,
      A(20) => acc0_i_1_n_0,
      A(19) => acc0_i_1_n_0,
      A(18) => acc0_i_1_n_0,
      A(17) => acc0_i_1_n_0,
      A(16) => acc0_i_1_n_0,
      A(15) => acc0_i_1_n_0,
      A(14) => acc0_i_1_n_0,
      A(13) => acc0_i_1_n_0,
      A(12) => acc0_i_1_n_0,
      A(11) => acc0_i_1_n_0,
      A(10) => acc0_i_1_n_0,
      A(9) => acc0_i_1_n_0,
      A(8) => acc0_i_1_n_0,
      A(7) => acc0_i_1_n_0,
      A(6) => \acc0_i_2__0_n_0\,
      A(5) => acc0_i_3_n_0,
      A(4) => acc0_i_4_n_0,
      A(3) => acc0_i_5_n_0,
      A(2) => acc0_i_6_n_0,
      A(1) => acc0_i_7_n_0,
      A(0) => acc0_i_8_n_0,
      ACIN(29 downto 0) => B"000000000000000000000000000000",
      ACOUT(29 downto 0) => NLW_acc0_ACOUT_UNCONNECTED(29 downto 0),
      ALUMODE(3 downto 0) => B"0000",
      B(17) => B(7),
      B(16) => B(7),
      B(15) => B(7),
      B(14) => B(7),
      B(13) => B(7),
      B(12) => B(7),
      B(11) => B(7),
      B(10) => B(7),
      B(9) => B(7),
      B(8) => B(7),
      B(7 downto 0) => B(7 downto 0),
      BCIN(17 downto 0) => B"000000000000000000",
      BCOUT(17 downto 0) => NLW_acc0_BCOUT_UNCONNECTED(17 downto 0),
      C(47 downto 32) => B"0000000000000000",
      C(31 downto 0) => acc0_2(31 downto 0),
      CARRYCASCIN => '0',
      CARRYCASCOUT => NLW_acc0_CARRYCASCOUT_UNCONNECTED,
      CARRYIN => '0',
      CARRYINSEL(2 downto 0) => B"000",
      CARRYOUT(3 downto 0) => NLW_acc0_CARRYOUT_UNCONNECTED(3 downto 0),
      CEA1 => '0',
      CEA2 => '1',
      CEAD => '0',
      CEALUMODE => '0',
      CEB1 => '0',
      CEB2 => E(0),
      CEC => '0',
      CECARRYIN => '0',
      CECTRL => '0',
      CED => '0',
      CEINMODE => '0',
      CEM => '1',
      CEP => '1',
      CLK => npu_4n_aclk,
      D(24 downto 0) => B"0000000000000000000000000",
      INMODE(4 downto 0) => B"00000",
      MULTSIGNIN => '0',
      MULTSIGNOUT => NLW_acc0_MULTSIGNOUT_UNCONNECTED,
      OPMODE(6 downto 5) => B"01",
      OPMODE(4) => DUMMY_MUX_Z,
      OPMODE(3) => '0',
      OPMODE(2) => acc0_i_9_n_0,
      OPMODE(1) => '0',
      OPMODE(0) => acc0_i_9_n_0,
      OVERFLOW => NLW_acc0_OVERFLOW_UNCONNECTED,
      P(47 downto 32) => NLW_acc0_P_UNCONNECTED(47 downto 32),
      P(31 downto 0) => P(31 downto 0),
      PATTERNBDETECT => NLW_acc0_PATTERNBDETECT_UNCONNECTED,
      PATTERNDETECT => NLW_acc0_PATTERNDETECT_UNCONNECTED,
      PCIN(47 downto 0) => B"000000000000000000000000000000000000000000000000",
      PCOUT(47 downto 0) => NLW_acc0_PCOUT_UNCONNECTED(47 downto 0),
      RSTA => '0',
      RSTALLCARRYIN => '0',
      RSTALUMODE => '0',
      RSTB => \p_0_in__0\,
      RSTC => '0',
      RSTCTRL => '0',
      RSTD => '0',
      RSTINMODE => '0',
      RSTM => RSTP,
      RSTP => RSTP,
      UNDERFLOW => NLW_acc0_UNDERFLOW_UNCONNECTED
    );
acc0_i_1: unisim.vcomponents.LUT6
    generic map(
      INIT => X"B800000000000000"
    )
        port map (
      I0 => Q(0),
      I1 => acc0_0,
      I2 => npu_4n_wstrb(0),
      I3 => acc0_1,
      I4 => npu_4n_aresetn,
      I5 => \^d\(7),
      O => acc0_i_1_n_0
    );
\acc0_i_2__0\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"B800000000000000"
    )
        port map (
      I0 => Q(0),
      I1 => acc0_0,
      I2 => npu_4n_wstrb(0),
      I3 => acc0_1,
      I4 => npu_4n_aresetn,
      I5 => \^d\(6),
      O => \acc0_i_2__0_n_0\
    );
acc0_i_3: unisim.vcomponents.LUT6
    generic map(
      INIT => X"B800000000000000"
    )
        port map (
      I0 => Q(0),
      I1 => acc0_0,
      I2 => npu_4n_wstrb(0),
      I3 => acc0_1,
      I4 => npu_4n_aresetn,
      I5 => \^d\(5),
      O => acc0_i_3_n_0
    );
acc0_i_4: unisim.vcomponents.LUT6
    generic map(
      INIT => X"B800000000000000"
    )
        port map (
      I0 => Q(0),
      I1 => acc0_0,
      I2 => npu_4n_wstrb(0),
      I3 => acc0_1,
      I4 => npu_4n_aresetn,
      I5 => \^d\(4),
      O => acc0_i_4_n_0
    );
acc0_i_5: unisim.vcomponents.LUT6
    generic map(
      INIT => X"B800000000000000"
    )
        port map (
      I0 => Q(0),
      I1 => acc0_0,
      I2 => npu_4n_wstrb(0),
      I3 => acc0_1,
      I4 => npu_4n_aresetn,
      I5 => \^d\(3),
      O => acc0_i_5_n_0
    );
acc0_i_6: unisim.vcomponents.LUT6
    generic map(
      INIT => X"B800000000000000"
    )
        port map (
      I0 => Q(0),
      I1 => acc0_0,
      I2 => npu_4n_wstrb(0),
      I3 => acc0_1,
      I4 => npu_4n_aresetn,
      I5 => \^d\(2),
      O => acc0_i_6_n_0
    );
acc0_i_7: unisim.vcomponents.LUT6
    generic map(
      INIT => X"B800000000000000"
    )
        port map (
      I0 => Q(0),
      I1 => acc0_0,
      I2 => npu_4n_wstrb(0),
      I3 => acc0_1,
      I4 => npu_4n_aresetn,
      I5 => \^d\(1),
      O => acc0_i_7_n_0
    );
acc0_i_8: unisim.vcomponents.LUT6
    generic map(
      INIT => X"B800000000000000"
    )
        port map (
      I0 => Q(0),
      I1 => acc0_0,
      I2 => npu_4n_wstrb(0),
      I3 => acc0_1,
      I4 => npu_4n_aresetn,
      I5 => \^d\(0),
      O => acc0_i_8_n_0
    );
acc0_i_9: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => DUMMY_MUX_Z,
      O => acc0_i_9_n_0
    );
\slv_reg0[10]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => \slv_reg3_reg[15]\(2),
      I1 => acc0_0,
      I2 => npu_4n_wdata(2),
      O => \^d\(2)
    );
\slv_reg0[11]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => \slv_reg3_reg[15]\(3),
      I1 => acc0_0,
      I2 => npu_4n_wdata(3),
      O => \^d\(3)
    );
\slv_reg0[12]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => \slv_reg3_reg[15]\(4),
      I1 => acc0_0,
      I2 => npu_4n_wdata(4),
      O => \^d\(4)
    );
\slv_reg0[13]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => \slv_reg3_reg[15]\(5),
      I1 => acc0_0,
      I2 => npu_4n_wdata(5),
      O => \^d\(5)
    );
\slv_reg0[14]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => \slv_reg3_reg[15]\(6),
      I1 => acc0_0,
      I2 => npu_4n_wdata(6),
      O => \^d\(6)
    );
\slv_reg0[15]_i_2\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => \slv_reg3_reg[15]\(7),
      I1 => acc0_0,
      I2 => npu_4n_wdata(7),
      O => \^d\(7)
    );
\slv_reg0[8]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => \slv_reg3_reg[15]\(0),
      I1 => acc0_0,
      I2 => npu_4n_wdata(0),
      O => \^d\(0)
    );
\slv_reg0[9]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => \slv_reg3_reg[15]\(1),
      I1 => acc0_0,
      I2 => npu_4n_wdata(1),
      O => \^d\(1)
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity NPU_Block_Design_npu_4n_0_0_mac_5 is
  port (
    B : out STD_LOGIC_VECTOR ( 7 downto 0 );
    E : out STD_LOGIC_VECTOR ( 0 to 0 );
    p_0_in : out STD_LOGIC_VECTOR ( 2 downto 0 );
    \npu_4n_awaddr[5]\ : out STD_LOGIC;
    \wstrb_lat_reg[0]\ : out STD_LOGIC;
    wr_in_prog_reg : out STD_LOGIC;
    loadb120_out : out STD_LOGIC;
    P : out STD_LOGIC_VECTOR ( 31 downto 0 );
    Q : in STD_LOGIC_VECTOR ( 0 to 0 );
    acc0_0 : in STD_LOGIC;
    npu_4n_wstrb : in STD_LOGIC_VECTOR ( 0 to 0 );
    acc0_1 : in STD_LOGIC;
    npu_4n_aresetn : in STD_LOGIC;
    npu_4n_awaddr : in STD_LOGIC_VECTOR ( 3 downto 0 );
    acc0_2 : in STD_LOGIC;
    acc0_3 : in STD_LOGIC_VECTOR ( 3 downto 0 );
    axi_bvalid_reg : in STD_LOGIC;
    npu_4n_wvalid : in STD_LOGIC;
    axi_awready_reg : in STD_LOGIC;
    axi_awready_reg_0 : in STD_LOGIC;
    npu_4n_awvalid : in STD_LOGIC;
    acc0_4 : in STD_LOGIC_VECTOR ( 7 downto 0 );
    npu_4n_wdata : in STD_LOGIC_VECTOR ( 7 downto 0 );
    npu_4n_aclk : in STD_LOGIC;
    \p_0_in__0\ : in STD_LOGIC;
    RSTP : in STD_LOGIC;
    acc0_5 : in STD_LOGIC_VECTOR ( 31 downto 0 );
    DUMMY_MUX_Z : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of NPU_Block_Design_npu_4n_0_0_mac_5 : entity is "mac";
end NPU_Block_Design_npu_4n_0_0_mac_5;

architecture STRUCTURE of NPU_Block_Design_npu_4n_0_0_mac_5 is
  signal \^b\ : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal \^e\ : STD_LOGIC_VECTOR ( 0 to 0 );
  signal acc0_i_11_n_0 : STD_LOGIC;
  signal acc0_i_12_n_0 : STD_LOGIC;
  signal acc0_i_13_n_0 : STD_LOGIC;
  signal acc0_i_14_n_0 : STD_LOGIC;
  signal acc0_i_15_n_0 : STD_LOGIC;
  signal acc0_i_16_n_0 : STD_LOGIC;
  signal acc0_i_17_n_0 : STD_LOGIC;
  signal acc0_i_18_n_0 : STD_LOGIC;
  signal acc0_i_19_n_0 : STD_LOGIC;
  signal \^loadb120_out\ : STD_LOGIC;
  signal \^npu_4n_awaddr[5]\ : STD_LOGIC;
  signal \^p_0_in\ : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal \^wr_in_prog_reg\ : STD_LOGIC;
  signal \^wstrb_lat_reg[0]\ : STD_LOGIC;
  signal NLW_acc0_CARRYCASCOUT_UNCONNECTED : STD_LOGIC;
  signal NLW_acc0_MULTSIGNOUT_UNCONNECTED : STD_LOGIC;
  signal NLW_acc0_OVERFLOW_UNCONNECTED : STD_LOGIC;
  signal NLW_acc0_PATTERNBDETECT_UNCONNECTED : STD_LOGIC;
  signal NLW_acc0_PATTERNDETECT_UNCONNECTED : STD_LOGIC;
  signal NLW_acc0_UNDERFLOW_UNCONNECTED : STD_LOGIC;
  signal NLW_acc0_ACOUT_UNCONNECTED : STD_LOGIC_VECTOR ( 29 downto 0 );
  signal NLW_acc0_BCOUT_UNCONNECTED : STD_LOGIC_VECTOR ( 17 downto 0 );
  signal NLW_acc0_CARRYOUT_UNCONNECTED : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal NLW_acc0_P_UNCONNECTED : STD_LOGIC_VECTOR ( 47 downto 32 );
  signal NLW_acc0_PCOUT_UNCONNECTED : STD_LOGIC_VECTOR ( 47 downto 0 );
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of acc0_i_20 : label is "soft_lutpair0";
  attribute SOFT_HLUTNM of acc0_i_23 : label is "soft_lutpair0";
begin
  B(7 downto 0) <= \^b\(7 downto 0);
  E(0) <= \^e\(0);
  loadb120_out <= \^loadb120_out\;
  \npu_4n_awaddr[5]\ <= \^npu_4n_awaddr[5]\;
  p_0_in(2 downto 0) <= \^p_0_in\(2 downto 0);
  wr_in_prog_reg <= \^wr_in_prog_reg\;
  \wstrb_lat_reg[0]\ <= \^wstrb_lat_reg[0]\;
acc0: unisim.vcomponents.DSP48E1
    generic map(
      ACASCREG => 1,
      ADREG => 1,
      ALUMODEREG => 0,
      AREG => 1,
      AUTORESET_PATDET => "NO_RESET",
      A_INPUT => "DIRECT",
      BCASCREG => 1,
      BREG => 1,
      B_INPUT => "DIRECT",
      CARRYINREG => 0,
      CARRYINSELREG => 0,
      CREG => 0,
      DREG => 1,
      INMODEREG => 0,
      MASK => X"3FFFFFFFFFFF",
      MREG => 1,
      OPMODEREG => 0,
      PATTERN => X"000000000000",
      PREG => 1,
      SEL_MASK => "MASK",
      SEL_PATTERN => "PATTERN",
      USE_DPORT => false,
      USE_MULT => "MULTIPLY",
      USE_PATTERN_DETECT => "NO_PATDET",
      USE_SIMD => "ONE48"
    )
        port map (
      A(29) => acc0_i_11_n_0,
      A(28) => acc0_i_11_n_0,
      A(27) => acc0_i_11_n_0,
      A(26) => acc0_i_11_n_0,
      A(25) => acc0_i_11_n_0,
      A(24) => acc0_i_11_n_0,
      A(23) => acc0_i_11_n_0,
      A(22) => acc0_i_11_n_0,
      A(21) => acc0_i_11_n_0,
      A(20) => acc0_i_11_n_0,
      A(19) => acc0_i_11_n_0,
      A(18) => acc0_i_11_n_0,
      A(17) => acc0_i_11_n_0,
      A(16) => acc0_i_11_n_0,
      A(15) => acc0_i_11_n_0,
      A(14) => acc0_i_11_n_0,
      A(13) => acc0_i_11_n_0,
      A(12) => acc0_i_11_n_0,
      A(11) => acc0_i_11_n_0,
      A(10) => acc0_i_11_n_0,
      A(9) => acc0_i_11_n_0,
      A(8) => acc0_i_11_n_0,
      A(7) => acc0_i_11_n_0,
      A(6) => acc0_i_12_n_0,
      A(5) => acc0_i_13_n_0,
      A(4) => acc0_i_14_n_0,
      A(3) => acc0_i_15_n_0,
      A(2) => acc0_i_16_n_0,
      A(1) => acc0_i_17_n_0,
      A(0) => acc0_i_18_n_0,
      ACIN(29 downto 0) => B"000000000000000000000000000000",
      ACOUT(29 downto 0) => NLW_acc0_ACOUT_UNCONNECTED(29 downto 0),
      ALUMODE(3 downto 0) => B"0000",
      B(17) => \^b\(7),
      B(16) => \^b\(7),
      B(15) => \^b\(7),
      B(14) => \^b\(7),
      B(13) => \^b\(7),
      B(12) => \^b\(7),
      B(11) => \^b\(7),
      B(10) => \^b\(7),
      B(9) => \^b\(7),
      B(8) => \^b\(7),
      B(7 downto 0) => \^b\(7 downto 0),
      BCIN(17 downto 0) => B"000000000000000000",
      BCOUT(17 downto 0) => NLW_acc0_BCOUT_UNCONNECTED(17 downto 0),
      C(47 downto 32) => B"0000000000000000",
      C(31 downto 0) => acc0_5(31 downto 0),
      CARRYCASCIN => '0',
      CARRYCASCOUT => NLW_acc0_CARRYCASCOUT_UNCONNECTED,
      CARRYIN => '0',
      CARRYINSEL(2 downto 0) => B"000",
      CARRYOUT(3 downto 0) => NLW_acc0_CARRYOUT_UNCONNECTED(3 downto 0),
      CEA1 => '0',
      CEA2 => '1',
      CEAD => '0',
      CEALUMODE => '0',
      CEB1 => '0',
      CEB2 => \^e\(0),
      CEC => '0',
      CECARRYIN => '0',
      CECTRL => '0',
      CED => '0',
      CEINMODE => '0',
      CEM => '1',
      CEP => '1',
      CLK => npu_4n_aclk,
      D(24 downto 0) => B"0000000000000000000000000",
      INMODE(4 downto 0) => B"00000",
      MULTSIGNIN => '0',
      MULTSIGNOUT => NLW_acc0_MULTSIGNOUT_UNCONNECTED,
      OPMODE(6 downto 5) => B"01",
      OPMODE(4) => DUMMY_MUX_Z,
      OPMODE(3) => '0',
      OPMODE(2) => acc0_i_19_n_0,
      OPMODE(1) => '0',
      OPMODE(0) => acc0_i_19_n_0,
      OVERFLOW => NLW_acc0_OVERFLOW_UNCONNECTED,
      P(47 downto 32) => NLW_acc0_P_UNCONNECTED(47 downto 32),
      P(31 downto 0) => P(31 downto 0),
      PATTERNBDETECT => NLW_acc0_PATTERNBDETECT_UNCONNECTED,
      PATTERNDETECT => NLW_acc0_PATTERNDETECT_UNCONNECTED,
      PCIN(47 downto 0) => B"000000000000000000000000000000000000000000000000",
      PCOUT(47 downto 0) => NLW_acc0_PCOUT_UNCONNECTED(47 downto 0),
      RSTA => '0',
      RSTALLCARRYIN => '0',
      RSTALUMODE => '0',
      RSTB => \p_0_in__0\,
      RSTC => '0',
      RSTCTRL => '0',
      RSTD => '0',
      RSTINMODE => '0',
      RSTM => RSTP,
      RSTP => RSTP,
      UNDERFLOW => NLW_acc0_UNDERFLOW_UNCONNECTED
    );
acc0_i_10: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => acc0_4(0),
      I1 => acc0_0,
      I2 => npu_4n_wdata(0),
      O => \^b\(0)
    );
acc0_i_11: unisim.vcomponents.LUT6
    generic map(
      INIT => X"B800000000000000"
    )
        port map (
      I0 => Q(0),
      I1 => acc0_0,
      I2 => npu_4n_wstrb(0),
      I3 => acc0_1,
      I4 => npu_4n_aresetn,
      I5 => \^b\(7),
      O => acc0_i_11_n_0
    );
acc0_i_12: unisim.vcomponents.LUT6
    generic map(
      INIT => X"B800000000000000"
    )
        port map (
      I0 => Q(0),
      I1 => acc0_0,
      I2 => npu_4n_wstrb(0),
      I3 => acc0_1,
      I4 => npu_4n_aresetn,
      I5 => \^b\(6),
      O => acc0_i_12_n_0
    );
acc0_i_13: unisim.vcomponents.LUT6
    generic map(
      INIT => X"B800000000000000"
    )
        port map (
      I0 => Q(0),
      I1 => acc0_0,
      I2 => npu_4n_wstrb(0),
      I3 => acc0_1,
      I4 => npu_4n_aresetn,
      I5 => \^b\(5),
      O => acc0_i_13_n_0
    );
acc0_i_14: unisim.vcomponents.LUT6
    generic map(
      INIT => X"B800000000000000"
    )
        port map (
      I0 => Q(0),
      I1 => acc0_0,
      I2 => npu_4n_wstrb(0),
      I3 => acc0_1,
      I4 => npu_4n_aresetn,
      I5 => \^b\(4),
      O => acc0_i_14_n_0
    );
acc0_i_15: unisim.vcomponents.LUT6
    generic map(
      INIT => X"B800000000000000"
    )
        port map (
      I0 => Q(0),
      I1 => acc0_0,
      I2 => npu_4n_wstrb(0),
      I3 => acc0_1,
      I4 => npu_4n_aresetn,
      I5 => \^b\(3),
      O => acc0_i_15_n_0
    );
acc0_i_16: unisim.vcomponents.LUT6
    generic map(
      INIT => X"B800000000000000"
    )
        port map (
      I0 => Q(0),
      I1 => acc0_0,
      I2 => npu_4n_wstrb(0),
      I3 => acc0_1,
      I4 => npu_4n_aresetn,
      I5 => \^b\(2),
      O => acc0_i_16_n_0
    );
acc0_i_17: unisim.vcomponents.LUT6
    generic map(
      INIT => X"B800000000000000"
    )
        port map (
      I0 => Q(0),
      I1 => acc0_0,
      I2 => npu_4n_wstrb(0),
      I3 => acc0_1,
      I4 => npu_4n_aresetn,
      I5 => \^b\(1),
      O => acc0_i_17_n_0
    );
acc0_i_18: unisim.vcomponents.LUT6
    generic map(
      INIT => X"B800000000000000"
    )
        port map (
      I0 => Q(0),
      I1 => acc0_0,
      I2 => npu_4n_wstrb(0),
      I3 => acc0_1,
      I4 => npu_4n_aresetn,
      I5 => \^b\(0),
      O => acc0_i_18_n_0
    );
acc0_i_19: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => DUMMY_MUX_Z,
      O => acc0_i_19_n_0
    );
\acc0_i_1__2\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"10000000"
    )
        port map (
      I0 => \^p_0_in\(2),
      I1 => \^p_0_in\(1),
      I2 => \^npu_4n_awaddr[5]\,
      I3 => \^p_0_in\(0),
      I4 => \^wstrb_lat_reg[0]\,
      O => \^e\(0)
    );
acc0_i_20: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => acc0_3(2),
      I1 => acc0_2,
      I2 => npu_4n_awaddr(2),
      O => \^p_0_in\(2)
    );
acc0_i_21: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => acc0_3(1),
      I1 => acc0_2,
      I2 => npu_4n_awaddr(1),
      O => \^p_0_in\(1)
    );
acc0_i_22: unisim.vcomponents.LUT4
    generic map(
      INIT => X"02A2"
    )
        port map (
      I0 => \^wr_in_prog_reg\,
      I1 => npu_4n_awaddr(3),
      I2 => acc0_2,
      I3 => acc0_3(3),
      O => \^npu_4n_awaddr[5]\
    );
acc0_i_23: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => acc0_3(0),
      I1 => acc0_2,
      I2 => npu_4n_awaddr(0),
      O => \^p_0_in\(0)
    );
acc0_i_24: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => Q(0),
      I1 => acc0_0,
      I2 => npu_4n_wstrb(0),
      O => \^wstrb_lat_reg[0]\
    );
\acc0_i_3__2\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => acc0_4(7),
      I1 => acc0_0,
      I2 => npu_4n_wdata(7),
      O => \^b\(7)
    );
\acc0_i_4__2\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => acc0_4(6),
      I1 => acc0_0,
      I2 => npu_4n_wdata(6),
      O => \^b\(6)
    );
\acc0_i_5__2\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => acc0_4(5),
      I1 => acc0_0,
      I2 => npu_4n_wdata(5),
      O => \^b\(5)
    );
\acc0_i_6__2\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => acc0_4(4),
      I1 => acc0_0,
      I2 => npu_4n_wdata(4),
      O => \^b\(4)
    );
\acc0_i_7__2\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => acc0_4(3),
      I1 => acc0_0,
      I2 => npu_4n_wdata(3),
      O => \^b\(3)
    );
\acc0_i_8__2\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => acc0_4(2),
      I1 => acc0_0,
      I2 => npu_4n_wdata(2),
      O => \^b\(2)
    );
acc0_i_9: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => acc0_4(1),
      I1 => acc0_0,
      I2 => npu_4n_wdata(1),
      O => \^b\(1)
    );
axi_awready_i_3: unisim.vcomponents.LUT6
    generic map(
      INIT => X"EAEAEA00EA00EA00"
    )
        port map (
      I0 => acc0_0,
      I1 => npu_4n_wvalid,
      I2 => axi_awready_reg,
      I3 => acc0_2,
      I4 => axi_awready_reg_0,
      I5 => npu_4n_awvalid,
      O => \^loadb120_out\
    );
axi_bvalid_i_2: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => \^loadb120_out\,
      I1 => axi_bvalid_reg,
      O => \^wr_in_prog_reg\
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity NPU_Block_Design_npu_4n_0_0_neuron is
  port (
    B : out STD_LOGIC_VECTOR ( 7 downto 0 );
    E : out STD_LOGIC_VECTOR ( 0 to 0 );
    p_0_in : out STD_LOGIC_VECTOR ( 2 downto 0 );
    \npu_4n_awaddr[5]\ : out STD_LOGIC;
    \wstrb_lat_reg[0]\ : out STD_LOGIC;
    wr_in_prog_reg : out STD_LOGIC;
    loadb120_out : out STD_LOGIC;
    P : out STD_LOGIC_VECTOR ( 31 downto 0 );
    Q : in STD_LOGIC_VECTOR ( 0 to 0 );
    acc0 : in STD_LOGIC;
    npu_4n_wstrb : in STD_LOGIC_VECTOR ( 0 to 0 );
    acc0_0 : in STD_LOGIC;
    npu_4n_aresetn : in STD_LOGIC;
    npu_4n_awaddr : in STD_LOGIC_VECTOR ( 3 downto 0 );
    acc0_1 : in STD_LOGIC;
    acc0_2 : in STD_LOGIC_VECTOR ( 3 downto 0 );
    axi_bvalid_reg : in STD_LOGIC;
    npu_4n_wvalid : in STD_LOGIC;
    axi_awready_reg : in STD_LOGIC;
    axi_awready_reg_0 : in STD_LOGIC;
    npu_4n_awvalid : in STD_LOGIC;
    acc0_3 : in STD_LOGIC_VECTOR ( 7 downto 0 );
    npu_4n_wdata : in STD_LOGIC_VECTOR ( 7 downto 0 );
    npu_4n_aclk : in STD_LOGIC;
    \p_0_in__0\ : in STD_LOGIC;
    RSTP : in STD_LOGIC;
    acc0_4 : in STD_LOGIC_VECTOR ( 31 downto 0 );
    DUMMY_MUX_Z : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of NPU_Block_Design_npu_4n_0_0_neuron : entity is "neuron";
end NPU_Block_Design_npu_4n_0_0_neuron;

architecture STRUCTURE of NPU_Block_Design_npu_4n_0_0_neuron is
begin
mac0: entity work.NPU_Block_Design_npu_4n_0_0_mac_5
     port map (
      B(7 downto 0) => B(7 downto 0),
      DUMMY_MUX_Z => DUMMY_MUX_Z,
      E(0) => E(0),
      P(31 downto 0) => P(31 downto 0),
      Q(0) => Q(0),
      RSTP => RSTP,
      acc0_0 => acc0,
      acc0_1 => acc0_0,
      acc0_2 => acc0_1,
      acc0_3(3 downto 0) => acc0_2(3 downto 0),
      acc0_4(7 downto 0) => acc0_3(7 downto 0),
      acc0_5(31 downto 0) => acc0_4(31 downto 0),
      axi_awready_reg => axi_awready_reg,
      axi_awready_reg_0 => axi_awready_reg_0,
      axi_bvalid_reg => axi_bvalid_reg,
      loadb120_out => loadb120_out,
      npu_4n_aclk => npu_4n_aclk,
      npu_4n_aresetn => npu_4n_aresetn,
      npu_4n_awaddr(3 downto 0) => npu_4n_awaddr(3 downto 0),
      \npu_4n_awaddr[5]\ => \npu_4n_awaddr[5]\,
      npu_4n_awvalid => npu_4n_awvalid,
      npu_4n_wdata(7 downto 0) => npu_4n_wdata(7 downto 0),
      npu_4n_wstrb(0) => npu_4n_wstrb(0),
      npu_4n_wvalid => npu_4n_wvalid,
      p_0_in(2 downto 0) => p_0_in(2 downto 0),
      \p_0_in__0\ => \p_0_in__0\,
      wr_in_prog_reg => wr_in_prog_reg,
      \wstrb_lat_reg[0]\ => \wstrb_lat_reg[0]\
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity NPU_Block_Design_npu_4n_0_0_neuron_0 is
  port (
    D : out STD_LOGIC_VECTOR ( 7 downto 0 );
    P : out STD_LOGIC_VECTOR ( 31 downto 0 );
    Q : in STD_LOGIC_VECTOR ( 0 to 0 );
    acc0 : in STD_LOGIC;
    npu_4n_wstrb : in STD_LOGIC_VECTOR ( 0 to 0 );
    acc0_0 : in STD_LOGIC;
    npu_4n_aresetn : in STD_LOGIC;
    \slv_reg3_reg[15]\ : in STD_LOGIC_VECTOR ( 7 downto 0 );
    npu_4n_wdata : in STD_LOGIC_VECTOR ( 7 downto 0 );
    E : in STD_LOGIC_VECTOR ( 0 to 0 );
    npu_4n_aclk : in STD_LOGIC;
    \p_0_in__0\ : in STD_LOGIC;
    RSTP : in STD_LOGIC;
    B : in STD_LOGIC_VECTOR ( 7 downto 0 );
    acc0_1 : in STD_LOGIC_VECTOR ( 31 downto 0 );
    DUMMY_MUX_Z : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of NPU_Block_Design_npu_4n_0_0_neuron_0 : entity is "neuron";
end NPU_Block_Design_npu_4n_0_0_neuron_0;

architecture STRUCTURE of NPU_Block_Design_npu_4n_0_0_neuron_0 is
begin
mac0: entity work.NPU_Block_Design_npu_4n_0_0_mac_4
     port map (
      B(7 downto 0) => B(7 downto 0),
      D(7 downto 0) => D(7 downto 0),
      DUMMY_MUX_Z => DUMMY_MUX_Z,
      E(0) => E(0),
      P(31 downto 0) => P(31 downto 0),
      Q(0) => Q(0),
      RSTP => RSTP,
      acc0_0 => acc0,
      acc0_1 => acc0_0,
      acc0_2(31 downto 0) => acc0_1(31 downto 0),
      npu_4n_aclk => npu_4n_aclk,
      npu_4n_aresetn => npu_4n_aresetn,
      npu_4n_wdata(7 downto 0) => npu_4n_wdata(7 downto 0),
      npu_4n_wstrb(0) => npu_4n_wstrb(0),
      \p_0_in__0\ => \p_0_in__0\,
      \slv_reg3_reg[15]\(7 downto 0) => \slv_reg3_reg[15]\(7 downto 0)
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity NPU_Block_Design_npu_4n_0_0_neuron_1 is
  port (
    acc0 : out STD_LOGIC;
    acc0_0 : out STD_LOGIC;
    acc0_1 : out STD_LOGIC;
    acc0_2 : out STD_LOGIC;
    acc0_3 : out STD_LOGIC;
    acc0_4 : out STD_LOGIC;
    acc0_5 : out STD_LOGIC;
    acc0_6 : out STD_LOGIC;
    acc0_7 : out STD_LOGIC;
    acc0_8 : out STD_LOGIC;
    acc0_9 : out STD_LOGIC;
    acc0_10 : out STD_LOGIC;
    acc0_11 : out STD_LOGIC;
    acc0_12 : out STD_LOGIC;
    acc0_13 : out STD_LOGIC;
    acc0_14 : out STD_LOGIC;
    acc0_15 : out STD_LOGIC;
    acc0_16 : out STD_LOGIC;
    acc0_17 : out STD_LOGIC;
    acc0_18 : out STD_LOGIC;
    acc0_19 : out STD_LOGIC;
    acc0_20 : out STD_LOGIC;
    acc0_21 : out STD_LOGIC;
    acc0_22 : out STD_LOGIC;
    acc0_23 : out STD_LOGIC;
    acc0_24 : out STD_LOGIC;
    acc0_25 : out STD_LOGIC;
    acc0_26 : out STD_LOGIC;
    acc0_27 : out STD_LOGIC;
    acc0_28 : out STD_LOGIC;
    acc0_29 : out STD_LOGIC;
    D : out STD_LOGIC_VECTOR ( 7 downto 0 );
    P : in STD_LOGIC_VECTOR ( 31 downto 0 );
    npu_4n_araddr : in STD_LOGIC_VECTOR ( 1 downto 0 );
    Q : in STD_LOGIC_VECTOR ( 0 to 0 );
    acc0_30 : in STD_LOGIC;
    npu_4n_wstrb : in STD_LOGIC_VECTOR ( 0 to 0 );
    acc0_31 : in STD_LOGIC;
    npu_4n_aresetn : in STD_LOGIC;
    \slv_reg3_reg[23]\ : in STD_LOGIC_VECTOR ( 7 downto 0 );
    npu_4n_wdata : in STD_LOGIC_VECTOR ( 7 downto 0 );
    E : in STD_LOGIC_VECTOR ( 0 to 0 );
    npu_4n_aclk : in STD_LOGIC;
    \p_0_in__0\ : in STD_LOGIC;
    RSTP : in STD_LOGIC;
    B : in STD_LOGIC_VECTOR ( 7 downto 0 );
    acc0_32 : in STD_LOGIC_VECTOR ( 31 downto 0 );
    DUMMY_MUX_Z : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of NPU_Block_Design_npu_4n_0_0_neuron_1 : entity is "neuron";
end NPU_Block_Design_npu_4n_0_0_neuron_1;

architecture STRUCTURE of NPU_Block_Design_npu_4n_0_0_neuron_1 is
begin
mac0: entity work.NPU_Block_Design_npu_4n_0_0_mac_3
     port map (
      B(7 downto 0) => B(7 downto 0),
      D(7 downto 0) => D(7 downto 0),
      DUMMY_MUX_Z => DUMMY_MUX_Z,
      E(0) => E(0),
      P(31 downto 0) => P(31 downto 0),
      Q(0) => Q(0),
      RSTP => RSTP,
      acc0_0 => acc0,
      acc0_1 => acc0_0,
      acc0_10 => acc0_9,
      acc0_11 => acc0_10,
      acc0_12 => acc0_11,
      acc0_13 => acc0_12,
      acc0_14 => acc0_13,
      acc0_15 => acc0_14,
      acc0_16 => acc0_15,
      acc0_17 => acc0_16,
      acc0_18 => acc0_17,
      acc0_19 => acc0_18,
      acc0_2 => acc0_1,
      acc0_20 => acc0_19,
      acc0_21 => acc0_20,
      acc0_22 => acc0_21,
      acc0_23 => acc0_22,
      acc0_24 => acc0_23,
      acc0_25 => acc0_24,
      acc0_26 => acc0_25,
      acc0_27 => acc0_26,
      acc0_28 => acc0_27,
      acc0_29 => acc0_28,
      acc0_3 => acc0_2,
      acc0_30 => acc0_29,
      acc0_31 => acc0_30,
      acc0_32 => acc0_31,
      acc0_33(31 downto 0) => acc0_32(31 downto 0),
      acc0_4 => acc0_3,
      acc0_5 => acc0_4,
      acc0_6 => acc0_5,
      acc0_7 => acc0_6,
      acc0_8 => acc0_7,
      acc0_9 => acc0_8,
      npu_4n_aclk => npu_4n_aclk,
      npu_4n_araddr(1 downto 0) => npu_4n_araddr(1 downto 0),
      npu_4n_aresetn => npu_4n_aresetn,
      npu_4n_wdata(7 downto 0) => npu_4n_wdata(7 downto 0),
      npu_4n_wstrb(0) => npu_4n_wstrb(0),
      \p_0_in__0\ => \p_0_in__0\,
      \slv_reg3_reg[23]\(7 downto 0) => \slv_reg3_reg[23]\(7 downto 0)
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity NPU_Block_Design_npu_4n_0_0_neuron_2 is
  port (
    RSTP : out STD_LOGIC;
    D : out STD_LOGIC_VECTOR ( 30 downto 0 );
    \awaddr_lat_reg[4]\ : out STD_LOGIC;
    \wdata_lat_reg[31]\ : out STD_LOGIC_VECTOR ( 7 downto 0 );
    \awaddr_lat_reg[5]\ : out STD_LOGIC_VECTOR ( 0 to 0 );
    \p_0_in__0\ : out STD_LOGIC;
    Q : in STD_LOGIC_VECTOR ( 0 to 0 );
    \axi_rdata_reg[0]\ : in STD_LOGIC;
    \axi_rdata_reg[0]_0\ : in STD_LOGIC;
    \axi_rdata_reg[0]_1\ : in STD_LOGIC;
    npu_4n_araddr : in STD_LOGIC_VECTOR ( 3 downto 0 );
    \axi_rdata_reg[1]\ : in STD_LOGIC;
    \axi_rdata_reg[1]_0\ : in STD_LOGIC;
    \axi_rdata_reg[1]_1\ : in STD_LOGIC;
    \axi_rdata_reg[2]\ : in STD_LOGIC;
    \axi_rdata_reg[2]_0\ : in STD_LOGIC;
    \axi_rdata_reg[2]_1\ : in STD_LOGIC;
    \axi_rdata_reg[3]\ : in STD_LOGIC;
    \axi_rdata_reg[3]_0\ : in STD_LOGIC;
    \axi_rdata_reg[3]_1\ : in STD_LOGIC;
    \axi_rdata_reg[4]\ : in STD_LOGIC;
    \axi_rdata_reg[4]_0\ : in STD_LOGIC;
    \axi_rdata_reg[4]_1\ : in STD_LOGIC;
    \axi_rdata_reg[5]\ : in STD_LOGIC;
    \axi_rdata_reg[5]_0\ : in STD_LOGIC;
    \axi_rdata_reg[5]_1\ : in STD_LOGIC;
    \axi_rdata_reg[6]\ : in STD_LOGIC;
    \axi_rdata_reg[6]_0\ : in STD_LOGIC;
    \axi_rdata_reg[6]_1\ : in STD_LOGIC;
    \axi_rdata_reg[7]\ : in STD_LOGIC;
    \axi_rdata_reg[7]_0\ : in STD_LOGIC;
    \axi_rdata_reg[7]_1\ : in STD_LOGIC;
    \axi_rdata_reg[8]\ : in STD_LOGIC;
    \axi_rdata_reg[8]_0\ : in STD_LOGIC;
    \axi_rdata_reg[8]_1\ : in STD_LOGIC;
    \axi_rdata_reg[9]\ : in STD_LOGIC;
    \axi_rdata_reg[9]_0\ : in STD_LOGIC;
    \axi_rdata_reg[9]_1\ : in STD_LOGIC;
    \axi_rdata_reg[10]\ : in STD_LOGIC;
    \axi_rdata_reg[10]_0\ : in STD_LOGIC;
    \axi_rdata_reg[10]_1\ : in STD_LOGIC;
    \axi_rdata_reg[11]\ : in STD_LOGIC;
    \axi_rdata_reg[11]_0\ : in STD_LOGIC;
    \axi_rdata_reg[11]_1\ : in STD_LOGIC;
    \axi_rdata_reg[12]\ : in STD_LOGIC;
    \axi_rdata_reg[12]_0\ : in STD_LOGIC;
    \axi_rdata_reg[12]_1\ : in STD_LOGIC;
    \axi_rdata_reg[13]\ : in STD_LOGIC;
    \axi_rdata_reg[13]_0\ : in STD_LOGIC;
    \axi_rdata_reg[13]_1\ : in STD_LOGIC;
    \axi_rdata_reg[14]\ : in STD_LOGIC;
    \axi_rdata_reg[14]_0\ : in STD_LOGIC;
    \axi_rdata_reg[14]_1\ : in STD_LOGIC;
    \axi_rdata_reg[15]\ : in STD_LOGIC;
    \axi_rdata_reg[15]_0\ : in STD_LOGIC;
    \axi_rdata_reg[15]_1\ : in STD_LOGIC;
    \axi_rdata_reg[16]\ : in STD_LOGIC;
    \axi_rdata_reg[16]_0\ : in STD_LOGIC;
    \axi_rdata_reg[16]_1\ : in STD_LOGIC;
    \axi_rdata_reg[17]\ : in STD_LOGIC;
    \axi_rdata_reg[17]_0\ : in STD_LOGIC;
    \axi_rdata_reg[17]_1\ : in STD_LOGIC;
    \axi_rdata_reg[18]\ : in STD_LOGIC;
    \axi_rdata_reg[18]_0\ : in STD_LOGIC;
    \axi_rdata_reg[18]_1\ : in STD_LOGIC;
    \axi_rdata_reg[19]\ : in STD_LOGIC;
    \axi_rdata_reg[19]_0\ : in STD_LOGIC;
    \axi_rdata_reg[19]_1\ : in STD_LOGIC;
    \axi_rdata_reg[20]\ : in STD_LOGIC;
    \axi_rdata_reg[20]_0\ : in STD_LOGIC;
    \axi_rdata_reg[20]_1\ : in STD_LOGIC;
    \axi_rdata_reg[21]\ : in STD_LOGIC;
    \axi_rdata_reg[21]_0\ : in STD_LOGIC;
    \axi_rdata_reg[21]_1\ : in STD_LOGIC;
    \axi_rdata_reg[22]\ : in STD_LOGIC;
    \axi_rdata_reg[22]_0\ : in STD_LOGIC;
    \axi_rdata_reg[22]_1\ : in STD_LOGIC;
    \axi_rdata_reg[23]\ : in STD_LOGIC;
    \axi_rdata_reg[23]_0\ : in STD_LOGIC;
    \axi_rdata_reg[23]_1\ : in STD_LOGIC;
    \axi_rdata_reg[24]\ : in STD_LOGIC;
    \axi_rdata_reg[24]_0\ : in STD_LOGIC;
    \axi_rdata_reg[24]_1\ : in STD_LOGIC;
    \axi_rdata_reg[25]\ : in STD_LOGIC;
    \axi_rdata_reg[25]_0\ : in STD_LOGIC;
    \axi_rdata_reg[25]_1\ : in STD_LOGIC;
    \axi_rdata_reg[26]\ : in STD_LOGIC;
    \axi_rdata_reg[26]_0\ : in STD_LOGIC;
    \axi_rdata_reg[26]_1\ : in STD_LOGIC;
    \axi_rdata_reg[27]\ : in STD_LOGIC;
    \axi_rdata_reg[27]_0\ : in STD_LOGIC;
    \axi_rdata_reg[27]_1\ : in STD_LOGIC;
    \axi_rdata_reg[28]\ : in STD_LOGIC;
    \axi_rdata_reg[28]_0\ : in STD_LOGIC;
    \axi_rdata_reg[28]_1\ : in STD_LOGIC;
    \axi_rdata_reg[29]\ : in STD_LOGIC;
    \axi_rdata_reg[29]_0\ : in STD_LOGIC;
    \axi_rdata_reg[29]_1\ : in STD_LOGIC;
    \axi_rdata_reg[30]\ : in STD_LOGIC;
    \axi_rdata_reg[30]_0\ : in STD_LOGIC;
    \axi_rdata_reg[30]_1\ : in STD_LOGIC;
    P : in STD_LOGIC_VECTOR ( 31 downto 0 );
    acc0 : in STD_LOGIC_VECTOR ( 0 to 0 );
    acc0_0 : in STD_LOGIC;
    npu_4n_wstrb : in STD_LOGIC_VECTOR ( 0 to 0 );
    npu_4n_aresetn : in STD_LOGIC;
    p_0_in : in STD_LOGIC_VECTOR ( 2 downto 0 );
    acc0_1 : in STD_LOGIC;
    \loadb_reg[3]\ : in STD_LOGIC_VECTOR ( 0 to 0 );
    \loadb_reg[3]_0\ : in STD_LOGIC;
    npu_4n_awaddr : in STD_LOGIC_VECTOR ( 0 to 0 );
    \slv_reg3_reg[31]\ : in STD_LOGIC_VECTOR ( 7 downto 0 );
    npu_4n_wdata : in STD_LOGIC_VECTOR ( 7 downto 0 );
    E : in STD_LOGIC_VECTOR ( 0 to 0 );
    npu_4n_aclk : in STD_LOGIC;
    B : in STD_LOGIC_VECTOR ( 7 downto 0 );
    acc0_2 : in STD_LOGIC_VECTOR ( 31 downto 0 );
    DUMMY_MUX_Z : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of NPU_Block_Design_npu_4n_0_0_neuron_2 : entity is "neuron";
end NPU_Block_Design_npu_4n_0_0_neuron_2;

architecture STRUCTURE of NPU_Block_Design_npu_4n_0_0_neuron_2 is
begin
mac0: entity work.NPU_Block_Design_npu_4n_0_0_mac
     port map (
      B(7 downto 0) => B(7 downto 0),
      D(30 downto 0) => D(30 downto 0),
      DUMMY_MUX_Z => DUMMY_MUX_Z,
      E(0) => E(0),
      P(31 downto 0) => P(31 downto 0),
      Q(0) => Q(0),
      RSTP => RSTP,
      acc0_0(0) => acc0(0),
      acc0_1 => acc0_0,
      acc0_2 => acc0_1,
      acc0_3(31 downto 0) => acc0_2(31 downto 0),
      \awaddr_lat_reg[4]\ => \awaddr_lat_reg[4]\,
      \awaddr_lat_reg[5]\(0) => \awaddr_lat_reg[5]\(0),
      \axi_rdata_reg[0]\ => \axi_rdata_reg[0]\,
      \axi_rdata_reg[0]_0\ => \axi_rdata_reg[0]_0\,
      \axi_rdata_reg[0]_1\ => \axi_rdata_reg[0]_1\,
      \axi_rdata_reg[10]\ => \axi_rdata_reg[10]\,
      \axi_rdata_reg[10]_0\ => \axi_rdata_reg[10]_0\,
      \axi_rdata_reg[10]_1\ => \axi_rdata_reg[10]_1\,
      \axi_rdata_reg[11]\ => \axi_rdata_reg[11]\,
      \axi_rdata_reg[11]_0\ => \axi_rdata_reg[11]_0\,
      \axi_rdata_reg[11]_1\ => \axi_rdata_reg[11]_1\,
      \axi_rdata_reg[12]\ => \axi_rdata_reg[12]\,
      \axi_rdata_reg[12]_0\ => \axi_rdata_reg[12]_0\,
      \axi_rdata_reg[12]_1\ => \axi_rdata_reg[12]_1\,
      \axi_rdata_reg[13]\ => \axi_rdata_reg[13]\,
      \axi_rdata_reg[13]_0\ => \axi_rdata_reg[13]_0\,
      \axi_rdata_reg[13]_1\ => \axi_rdata_reg[13]_1\,
      \axi_rdata_reg[14]\ => \axi_rdata_reg[14]\,
      \axi_rdata_reg[14]_0\ => \axi_rdata_reg[14]_0\,
      \axi_rdata_reg[14]_1\ => \axi_rdata_reg[14]_1\,
      \axi_rdata_reg[15]\ => \axi_rdata_reg[15]\,
      \axi_rdata_reg[15]_0\ => \axi_rdata_reg[15]_0\,
      \axi_rdata_reg[15]_1\ => \axi_rdata_reg[15]_1\,
      \axi_rdata_reg[16]\ => \axi_rdata_reg[16]\,
      \axi_rdata_reg[16]_0\ => \axi_rdata_reg[16]_0\,
      \axi_rdata_reg[16]_1\ => \axi_rdata_reg[16]_1\,
      \axi_rdata_reg[17]\ => \axi_rdata_reg[17]\,
      \axi_rdata_reg[17]_0\ => \axi_rdata_reg[17]_0\,
      \axi_rdata_reg[17]_1\ => \axi_rdata_reg[17]_1\,
      \axi_rdata_reg[18]\ => \axi_rdata_reg[18]\,
      \axi_rdata_reg[18]_0\ => \axi_rdata_reg[18]_0\,
      \axi_rdata_reg[18]_1\ => \axi_rdata_reg[18]_1\,
      \axi_rdata_reg[19]\ => \axi_rdata_reg[19]\,
      \axi_rdata_reg[19]_0\ => \axi_rdata_reg[19]_0\,
      \axi_rdata_reg[19]_1\ => \axi_rdata_reg[19]_1\,
      \axi_rdata_reg[1]\ => \axi_rdata_reg[1]\,
      \axi_rdata_reg[1]_0\ => \axi_rdata_reg[1]_0\,
      \axi_rdata_reg[1]_1\ => \axi_rdata_reg[1]_1\,
      \axi_rdata_reg[20]\ => \axi_rdata_reg[20]\,
      \axi_rdata_reg[20]_0\ => \axi_rdata_reg[20]_0\,
      \axi_rdata_reg[20]_1\ => \axi_rdata_reg[20]_1\,
      \axi_rdata_reg[21]\ => \axi_rdata_reg[21]\,
      \axi_rdata_reg[21]_0\ => \axi_rdata_reg[21]_0\,
      \axi_rdata_reg[21]_1\ => \axi_rdata_reg[21]_1\,
      \axi_rdata_reg[22]\ => \axi_rdata_reg[22]\,
      \axi_rdata_reg[22]_0\ => \axi_rdata_reg[22]_0\,
      \axi_rdata_reg[22]_1\ => \axi_rdata_reg[22]_1\,
      \axi_rdata_reg[23]\ => \axi_rdata_reg[23]\,
      \axi_rdata_reg[23]_0\ => \axi_rdata_reg[23]_0\,
      \axi_rdata_reg[23]_1\ => \axi_rdata_reg[23]_1\,
      \axi_rdata_reg[24]\ => \axi_rdata_reg[24]\,
      \axi_rdata_reg[24]_0\ => \axi_rdata_reg[24]_0\,
      \axi_rdata_reg[24]_1\ => \axi_rdata_reg[24]_1\,
      \axi_rdata_reg[25]\ => \axi_rdata_reg[25]\,
      \axi_rdata_reg[25]_0\ => \axi_rdata_reg[25]_0\,
      \axi_rdata_reg[25]_1\ => \axi_rdata_reg[25]_1\,
      \axi_rdata_reg[26]\ => \axi_rdata_reg[26]\,
      \axi_rdata_reg[26]_0\ => \axi_rdata_reg[26]_0\,
      \axi_rdata_reg[26]_1\ => \axi_rdata_reg[26]_1\,
      \axi_rdata_reg[27]\ => \axi_rdata_reg[27]\,
      \axi_rdata_reg[27]_0\ => \axi_rdata_reg[27]_0\,
      \axi_rdata_reg[27]_1\ => \axi_rdata_reg[27]_1\,
      \axi_rdata_reg[28]\ => \axi_rdata_reg[28]\,
      \axi_rdata_reg[28]_0\ => \axi_rdata_reg[28]_0\,
      \axi_rdata_reg[28]_1\ => \axi_rdata_reg[28]_1\,
      \axi_rdata_reg[29]\ => \axi_rdata_reg[29]\,
      \axi_rdata_reg[29]_0\ => \axi_rdata_reg[29]_0\,
      \axi_rdata_reg[29]_1\ => \axi_rdata_reg[29]_1\,
      \axi_rdata_reg[2]\ => \axi_rdata_reg[2]\,
      \axi_rdata_reg[2]_0\ => \axi_rdata_reg[2]_0\,
      \axi_rdata_reg[2]_1\ => \axi_rdata_reg[2]_1\,
      \axi_rdata_reg[30]\ => \axi_rdata_reg[30]\,
      \axi_rdata_reg[30]_0\ => \axi_rdata_reg[30]_0\,
      \axi_rdata_reg[30]_1\ => \axi_rdata_reg[30]_1\,
      \axi_rdata_reg[3]\ => \axi_rdata_reg[3]\,
      \axi_rdata_reg[3]_0\ => \axi_rdata_reg[3]_0\,
      \axi_rdata_reg[3]_1\ => \axi_rdata_reg[3]_1\,
      \axi_rdata_reg[4]\ => \axi_rdata_reg[4]\,
      \axi_rdata_reg[4]_0\ => \axi_rdata_reg[4]_0\,
      \axi_rdata_reg[4]_1\ => \axi_rdata_reg[4]_1\,
      \axi_rdata_reg[5]\ => \axi_rdata_reg[5]\,
      \axi_rdata_reg[5]_0\ => \axi_rdata_reg[5]_0\,
      \axi_rdata_reg[5]_1\ => \axi_rdata_reg[5]_1\,
      \axi_rdata_reg[6]\ => \axi_rdata_reg[6]\,
      \axi_rdata_reg[6]_0\ => \axi_rdata_reg[6]_0\,
      \axi_rdata_reg[6]_1\ => \axi_rdata_reg[6]_1\,
      \axi_rdata_reg[7]\ => \axi_rdata_reg[7]\,
      \axi_rdata_reg[7]_0\ => \axi_rdata_reg[7]_0\,
      \axi_rdata_reg[7]_1\ => \axi_rdata_reg[7]_1\,
      \axi_rdata_reg[8]\ => \axi_rdata_reg[8]\,
      \axi_rdata_reg[8]_0\ => \axi_rdata_reg[8]_0\,
      \axi_rdata_reg[8]_1\ => \axi_rdata_reg[8]_1\,
      \axi_rdata_reg[9]\ => \axi_rdata_reg[9]\,
      \axi_rdata_reg[9]_0\ => \axi_rdata_reg[9]_0\,
      \axi_rdata_reg[9]_1\ => \axi_rdata_reg[9]_1\,
      \loadb_reg[3]\(0) => \loadb_reg[3]\(0),
      \loadb_reg[3]_0\ => \loadb_reg[3]_0\,
      npu_4n_aclk => npu_4n_aclk,
      npu_4n_araddr(3 downto 0) => npu_4n_araddr(3 downto 0),
      npu_4n_aresetn => npu_4n_aresetn,
      npu_4n_awaddr(0) => npu_4n_awaddr(0),
      npu_4n_wdata(7 downto 0) => npu_4n_wdata(7 downto 0),
      npu_4n_wstrb(0) => npu_4n_wstrb(0),
      p_0_in(2 downto 0) => p_0_in(2 downto 0),
      \p_0_in__0\ => \p_0_in__0\,
      \slv_reg3_reg[31]\(7 downto 0) => \slv_reg3_reg[31]\(7 downto 0),
      \wdata_lat_reg[31]\(7 downto 0) => \wdata_lat_reg[31]\(7 downto 0)
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity NPU_Block_Design_npu_4n_0_0_npu_4n_slave_lite_v1_0_npu_4n is
  port (
    wr_in_prog : out STD_LOGIC;
    w_captured_reg_0 : out STD_LOGIC;
    axi_wready_reg_0 : out STD_LOGIC;
    aw_captured_reg_0 : out STD_LOGIC;
    axi_bvalid_reg_0 : out STD_LOGIC;
    \wr_wait_cnt_reg[1]_0\ : out STD_LOGIC;
    \wr_wait_cnt_reg[0]_0\ : out STD_LOGIC;
    axi_awready_reg_0 : out STD_LOGIC;
    axi_rvalid_reg_0 : out STD_LOGIC;
    axi_arready_reg_0 : out STD_LOGIC;
    aw_captured : out STD_LOGIC;
    npu_4n_rdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    wr_wait_cnt : out STD_LOGIC_VECTOR ( 0 to 0 );
    \wr_wait_cnt_reg[0]_1\ : out STD_LOGIC;
    wr_in_prog_reg_0 : in STD_LOGIC;
    npu_4n_aclk : in STD_LOGIC;
    w_captured_reg_1 : in STD_LOGIC;
    aw_captured_reg_1 : in STD_LOGIC;
    \wr_wait_cnt_reg[1]_1\ : in STD_LOGIC;
    axi_rvalid_reg_1 : in STD_LOGIC;
    npu_4n_aresetn : in STD_LOGIC;
    npu_4n_awaddr : in STD_LOGIC_VECTOR ( 3 downto 0 );
    npu_4n_wstrb : in STD_LOGIC_VECTOR ( 3 downto 0 );
    npu_4n_wdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    npu_4n_araddr : in STD_LOGIC_VECTOR ( 3 downto 0 );
    npu_4n_bready : in STD_LOGIC;
    \wr_wait_cnt_reg[0]_2\ : in STD_LOGIC;
    npu_4n_rready : in STD_LOGIC;
    npu_4n_arvalid : in STD_LOGIC;
    npu_4n_wvalid : in STD_LOGIC;
    npu_4n_awvalid : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of NPU_Block_Design_npu_4n_0_0_npu_4n_slave_lite_v1_0_npu_4n : entity is "npu_4n_slave_lite_v1_0_npu_4n";
end NPU_Block_Design_npu_4n_0_0_npu_4n_slave_lite_v1_0_npu_4n;

architecture STRUCTURE of NPU_Block_Design_npu_4n_0_0_npu_4n_slave_lite_v1_0_npu_4n is
  signal RSTM : STD_LOGIC;
  signal \^aw_captured\ : STD_LOGIC;
  signal \^aw_captured_reg_0\ : STD_LOGIC;
  signal awaddr_lat : STD_LOGIC_VECTOR ( 0 to 0 );
  signal \awaddr_lat_reg_n_0_[2]\ : STD_LOGIC;
  signal \awaddr_lat_reg_n_0_[3]\ : STD_LOGIC;
  signal \awaddr_lat_reg_n_0_[4]\ : STD_LOGIC;
  signal \awaddr_lat_reg_n_0_[5]\ : STD_LOGIC;
  signal axi_arready_i_1_n_0 : STD_LOGIC;
  signal \^axi_arready_reg_0\ : STD_LOGIC;
  signal axi_awready_i_1_n_0 : STD_LOGIC;
  signal axi_awready_i_2_n_0 : STD_LOGIC;
  signal \^axi_awready_reg_0\ : STD_LOGIC;
  signal axi_bvalid_i_1_n_0 : STD_LOGIC;
  signal axi_bvalid_i_3_n_0 : STD_LOGIC;
  signal \^axi_bvalid_reg_0\ : STD_LOGIC;
  signal axi_rdata : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal \axi_rdata[0]_i_2_n_0\ : STD_LOGIC;
  signal \axi_rdata[0]_i_3_n_0\ : STD_LOGIC;
  signal \axi_rdata[10]_i_2_n_0\ : STD_LOGIC;
  signal \axi_rdata[10]_i_3_n_0\ : STD_LOGIC;
  signal \axi_rdata[11]_i_2_n_0\ : STD_LOGIC;
  signal \axi_rdata[11]_i_3_n_0\ : STD_LOGIC;
  signal \axi_rdata[12]_i_2_n_0\ : STD_LOGIC;
  signal \axi_rdata[12]_i_3_n_0\ : STD_LOGIC;
  signal \axi_rdata[13]_i_2_n_0\ : STD_LOGIC;
  signal \axi_rdata[13]_i_3_n_0\ : STD_LOGIC;
  signal \axi_rdata[14]_i_2_n_0\ : STD_LOGIC;
  signal \axi_rdata[14]_i_3_n_0\ : STD_LOGIC;
  signal \axi_rdata[15]_i_2_n_0\ : STD_LOGIC;
  signal \axi_rdata[15]_i_3_n_0\ : STD_LOGIC;
  signal \axi_rdata[16]_i_2_n_0\ : STD_LOGIC;
  signal \axi_rdata[16]_i_3_n_0\ : STD_LOGIC;
  signal \axi_rdata[17]_i_2_n_0\ : STD_LOGIC;
  signal \axi_rdata[17]_i_3_n_0\ : STD_LOGIC;
  signal \axi_rdata[18]_i_2_n_0\ : STD_LOGIC;
  signal \axi_rdata[18]_i_3_n_0\ : STD_LOGIC;
  signal \axi_rdata[19]_i_2_n_0\ : STD_LOGIC;
  signal \axi_rdata[19]_i_3_n_0\ : STD_LOGIC;
  signal \axi_rdata[1]_i_2_n_0\ : STD_LOGIC;
  signal \axi_rdata[1]_i_3_n_0\ : STD_LOGIC;
  signal \axi_rdata[20]_i_2_n_0\ : STD_LOGIC;
  signal \axi_rdata[20]_i_3_n_0\ : STD_LOGIC;
  signal \axi_rdata[21]_i_2_n_0\ : STD_LOGIC;
  signal \axi_rdata[21]_i_3_n_0\ : STD_LOGIC;
  signal \axi_rdata[22]_i_2_n_0\ : STD_LOGIC;
  signal \axi_rdata[22]_i_3_n_0\ : STD_LOGIC;
  signal \axi_rdata[23]_i_2_n_0\ : STD_LOGIC;
  signal \axi_rdata[23]_i_3_n_0\ : STD_LOGIC;
  signal \axi_rdata[24]_i_2_n_0\ : STD_LOGIC;
  signal \axi_rdata[24]_i_3_n_0\ : STD_LOGIC;
  signal \axi_rdata[25]_i_2_n_0\ : STD_LOGIC;
  signal \axi_rdata[25]_i_3_n_0\ : STD_LOGIC;
  signal \axi_rdata[26]_i_2_n_0\ : STD_LOGIC;
  signal \axi_rdata[26]_i_3_n_0\ : STD_LOGIC;
  signal \axi_rdata[27]_i_2_n_0\ : STD_LOGIC;
  signal \axi_rdata[27]_i_3_n_0\ : STD_LOGIC;
  signal \axi_rdata[28]_i_2_n_0\ : STD_LOGIC;
  signal \axi_rdata[28]_i_3_n_0\ : STD_LOGIC;
  signal \axi_rdata[29]_i_2_n_0\ : STD_LOGIC;
  signal \axi_rdata[29]_i_3_n_0\ : STD_LOGIC;
  signal \axi_rdata[2]_i_2_n_0\ : STD_LOGIC;
  signal \axi_rdata[2]_i_3_n_0\ : STD_LOGIC;
  signal \axi_rdata[30]_i_2_n_0\ : STD_LOGIC;
  signal \axi_rdata[30]_i_3_n_0\ : STD_LOGIC;
  signal \axi_rdata[31]_i_4_n_0\ : STD_LOGIC;
  signal \axi_rdata[31]_i_5_n_0\ : STD_LOGIC;
  signal \axi_rdata[3]_i_2_n_0\ : STD_LOGIC;
  signal \axi_rdata[3]_i_3_n_0\ : STD_LOGIC;
  signal \axi_rdata[4]_i_2_n_0\ : STD_LOGIC;
  signal \axi_rdata[4]_i_3_n_0\ : STD_LOGIC;
  signal \axi_rdata[5]_i_2_n_0\ : STD_LOGIC;
  signal \axi_rdata[5]_i_3_n_0\ : STD_LOGIC;
  signal \axi_rdata[6]_i_2_n_0\ : STD_LOGIC;
  signal \axi_rdata[6]_i_3_n_0\ : STD_LOGIC;
  signal \axi_rdata[7]_i_2_n_0\ : STD_LOGIC;
  signal \axi_rdata[7]_i_3_n_0\ : STD_LOGIC;
  signal \axi_rdata[8]_i_2_n_0\ : STD_LOGIC;
  signal \axi_rdata[8]_i_3_n_0\ : STD_LOGIC;
  signal \axi_rdata[9]_i_2_n_0\ : STD_LOGIC;
  signal \axi_rdata[9]_i_3_n_0\ : STD_LOGIC;
  signal axi_rresp : STD_LOGIC_VECTOR ( 0 to 0 );
  signal \^axi_rvalid_reg_0\ : STD_LOGIC;
  signal axi_wready_i_1_n_0 : STD_LOGIC;
  signal axi_wready_i_2_n_0 : STD_LOGIC;
  signal \^axi_wready_reg_0\ : STD_LOGIC;
  signal \gen_neurons[0].u_neuron_n_12\ : STD_LOGIC;
  signal \gen_neurons[0].u_neuron_n_13\ : STD_LOGIC;
  signal \gen_neurons[0].u_neuron_n_8\ : STD_LOGIC;
  signal \gen_neurons[2].u_neuron_n_0\ : STD_LOGIC;
  signal \gen_neurons[2].u_neuron_n_1\ : STD_LOGIC;
  signal \gen_neurons[2].u_neuron_n_10\ : STD_LOGIC;
  signal \gen_neurons[2].u_neuron_n_11\ : STD_LOGIC;
  signal \gen_neurons[2].u_neuron_n_12\ : STD_LOGIC;
  signal \gen_neurons[2].u_neuron_n_13\ : STD_LOGIC;
  signal \gen_neurons[2].u_neuron_n_14\ : STD_LOGIC;
  signal \gen_neurons[2].u_neuron_n_15\ : STD_LOGIC;
  signal \gen_neurons[2].u_neuron_n_16\ : STD_LOGIC;
  signal \gen_neurons[2].u_neuron_n_17\ : STD_LOGIC;
  signal \gen_neurons[2].u_neuron_n_18\ : STD_LOGIC;
  signal \gen_neurons[2].u_neuron_n_19\ : STD_LOGIC;
  signal \gen_neurons[2].u_neuron_n_2\ : STD_LOGIC;
  signal \gen_neurons[2].u_neuron_n_20\ : STD_LOGIC;
  signal \gen_neurons[2].u_neuron_n_21\ : STD_LOGIC;
  signal \gen_neurons[2].u_neuron_n_22\ : STD_LOGIC;
  signal \gen_neurons[2].u_neuron_n_23\ : STD_LOGIC;
  signal \gen_neurons[2].u_neuron_n_24\ : STD_LOGIC;
  signal \gen_neurons[2].u_neuron_n_25\ : STD_LOGIC;
  signal \gen_neurons[2].u_neuron_n_26\ : STD_LOGIC;
  signal \gen_neurons[2].u_neuron_n_27\ : STD_LOGIC;
  signal \gen_neurons[2].u_neuron_n_28\ : STD_LOGIC;
  signal \gen_neurons[2].u_neuron_n_29\ : STD_LOGIC;
  signal \gen_neurons[2].u_neuron_n_3\ : STD_LOGIC;
  signal \gen_neurons[2].u_neuron_n_30\ : STD_LOGIC;
  signal \gen_neurons[2].u_neuron_n_4\ : STD_LOGIC;
  signal \gen_neurons[2].u_neuron_n_5\ : STD_LOGIC;
  signal \gen_neurons[2].u_neuron_n_6\ : STD_LOGIC;
  signal \gen_neurons[2].u_neuron_n_7\ : STD_LOGIC;
  signal \gen_neurons[2].u_neuron_n_8\ : STD_LOGIC;
  signal \gen_neurons[2].u_neuron_n_9\ : STD_LOGIC;
  signal \gen_neurons[3].u_neuron_n_32\ : STD_LOGIC;
  signal loadb : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal loadb120_out : STD_LOGIC;
  signal loadb214_in : STD_LOGIC;
  signal \loadb[0]_i_1_n_0\ : STD_LOGIC;
  signal \loadb[1]_i_1_n_0\ : STD_LOGIC;
  signal \loadb[2]_i_1_n_0\ : STD_LOGIC;
  signal \loadb[3]_i_1_n_0\ : STD_LOGIC;
  signal \loadb[3]_i_2_n_0\ : STD_LOGIC;
  signal \mac0/acc_reg\ : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal \mac0/acc_reg_0\ : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal p_0_in : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \p_0_in__0\ : STD_LOGIC;
  signal \p_2_in__0\ : STD_LOGIC;
  signal p_4_in : STD_LOGIC;
  signal p_6_in : STD_LOGIC;
  signal p_7_out : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal slv_reg0 : STD_LOGIC_VECTOR ( 0 to 0 );
  signal \slv_reg0[15]_i_1_n_0\ : STD_LOGIC;
  signal \slv_reg0[23]_i_1_n_0\ : STD_LOGIC;
  signal \slv_reg0[31]_i_1_n_0\ : STD_LOGIC;
  signal \slv_reg0[7]_i_1_n_0\ : STD_LOGIC;
  signal \slv_reg0__0\ : STD_LOGIC_VECTOR ( 31 downto 1 );
  signal slv_reg1 : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal \slv_reg1[15]_i_1_n_0\ : STD_LOGIC;
  signal \slv_reg1[23]_i_1_n_0\ : STD_LOGIC;
  signal \slv_reg1[31]_i_1_n_0\ : STD_LOGIC;
  signal \slv_reg1__0\ : STD_LOGIC_VECTOR ( 31 downto 8 );
  signal slv_reg2 : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal \slv_reg2[15]_i_1_n_0\ : STD_LOGIC;
  signal \slv_reg2[23]_i_1_n_0\ : STD_LOGIC;
  signal \slv_reg2[31]_i_1_n_0\ : STD_LOGIC;
  signal \slv_reg2[7]_i_1_n_0\ : STD_LOGIC;
  signal slv_reg3 : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal \slv_reg3[15]_i_1_n_0\ : STD_LOGIC;
  signal \slv_reg3[23]_i_1_n_0\ : STD_LOGIC;
  signal \slv_reg3[31]_i_1_n_0\ : STD_LOGIC;
  signal \slv_reg3[7]_i_1_n_0\ : STD_LOGIC;
  signal slv_reg4 : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal \slv_reg4[15]_i_1_n_0\ : STD_LOGIC;
  signal \slv_reg4[23]_i_1_n_0\ : STD_LOGIC;
  signal \slv_reg4[31]_i_1_n_0\ : STD_LOGIC;
  signal \slv_reg4[31]_i_2_n_0\ : STD_LOGIC;
  signal \slv_reg4[7]_i_1_n_0\ : STD_LOGIC;
  signal slv_reg5 : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal \slv_reg5[15]_i_1_n_0\ : STD_LOGIC;
  signal \slv_reg5[23]_i_1_n_0\ : STD_LOGIC;
  signal \slv_reg5[31]_i_1_n_0\ : STD_LOGIC;
  signal \slv_reg5[7]_i_1_n_0\ : STD_LOGIC;
  signal slv_reg6 : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal \slv_reg6[15]_i_1_n_0\ : STD_LOGIC;
  signal \slv_reg6[23]_i_1_n_0\ : STD_LOGIC;
  signal \slv_reg6[31]_i_1_n_0\ : STD_LOGIC;
  signal \slv_reg6[31]_i_2_n_0\ : STD_LOGIC;
  signal \slv_reg6[7]_i_1_n_0\ : STD_LOGIC;
  signal slv_reg7 : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal \slv_reg7[15]_i_1_n_0\ : STD_LOGIC;
  signal \slv_reg7[23]_i_1_n_0\ : STD_LOGIC;
  signal \slv_reg7[31]_i_1_n_0\ : STD_LOGIC;
  signal \slv_reg7[7]_i_1_n_0\ : STD_LOGIC;
  signal \^w_captured_reg_0\ : STD_LOGIC;
  signal wdata_lat : STD_LOGIC_VECTOR ( 0 to 0 );
  signal \wdata_lat_reg_n_0_[0]\ : STD_LOGIC;
  signal \wdata_lat_reg_n_0_[10]\ : STD_LOGIC;
  signal \wdata_lat_reg_n_0_[11]\ : STD_LOGIC;
  signal \wdata_lat_reg_n_0_[12]\ : STD_LOGIC;
  signal \wdata_lat_reg_n_0_[13]\ : STD_LOGIC;
  signal \wdata_lat_reg_n_0_[14]\ : STD_LOGIC;
  signal \wdata_lat_reg_n_0_[15]\ : STD_LOGIC;
  signal \wdata_lat_reg_n_0_[16]\ : STD_LOGIC;
  signal \wdata_lat_reg_n_0_[17]\ : STD_LOGIC;
  signal \wdata_lat_reg_n_0_[18]\ : STD_LOGIC;
  signal \wdata_lat_reg_n_0_[19]\ : STD_LOGIC;
  signal \wdata_lat_reg_n_0_[1]\ : STD_LOGIC;
  signal \wdata_lat_reg_n_0_[20]\ : STD_LOGIC;
  signal \wdata_lat_reg_n_0_[21]\ : STD_LOGIC;
  signal \wdata_lat_reg_n_0_[22]\ : STD_LOGIC;
  signal \wdata_lat_reg_n_0_[23]\ : STD_LOGIC;
  signal \wdata_lat_reg_n_0_[24]\ : STD_LOGIC;
  signal \wdata_lat_reg_n_0_[25]\ : STD_LOGIC;
  signal \wdata_lat_reg_n_0_[26]\ : STD_LOGIC;
  signal \wdata_lat_reg_n_0_[27]\ : STD_LOGIC;
  signal \wdata_lat_reg_n_0_[28]\ : STD_LOGIC;
  signal \wdata_lat_reg_n_0_[29]\ : STD_LOGIC;
  signal \wdata_lat_reg_n_0_[2]\ : STD_LOGIC;
  signal \wdata_lat_reg_n_0_[30]\ : STD_LOGIC;
  signal \wdata_lat_reg_n_0_[31]\ : STD_LOGIC;
  signal \wdata_lat_reg_n_0_[3]\ : STD_LOGIC;
  signal \wdata_lat_reg_n_0_[4]\ : STD_LOGIC;
  signal \wdata_lat_reg_n_0_[5]\ : STD_LOGIC;
  signal \wdata_lat_reg_n_0_[6]\ : STD_LOGIC;
  signal \wdata_lat_reg_n_0_[7]\ : STD_LOGIC;
  signal \wdata_lat_reg_n_0_[8]\ : STD_LOGIC;
  signal \wdata_lat_reg_n_0_[9]\ : STD_LOGIC;
  signal \^wr_in_prog\ : STD_LOGIC;
  signal \wr_wait_cnt[0]_i_1_n_0\ : STD_LOGIC;
  signal \^wr_wait_cnt_reg[0]_0\ : STD_LOGIC;
  signal \^wr_wait_cnt_reg[1]_0\ : STD_LOGIC;
  signal wstrb_lat : STD_LOGIC_VECTOR ( 3 downto 0 );
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of \loadb[0]_i_1\ : label is "soft_lutpair14";
  attribute SOFT_HLUTNM of \loadb[1]_i_1\ : label is "soft_lutpair14";
  attribute SOFT_HLUTNM of \loadb[2]_i_1\ : label is "soft_lutpair13";
  attribute SOFT_HLUTNM of \loadb[3]_i_2\ : label is "soft_lutpair13";
  attribute SOFT_HLUTNM of \slv_reg0[23]_i_3\ : label is "soft_lutpair15";
  attribute SOFT_HLUTNM of \slv_reg0[31]_i_3\ : label is "soft_lutpair15";
begin
  aw_captured <= \^aw_captured\;
  aw_captured_reg_0 <= \^aw_captured_reg_0\;
  axi_arready_reg_0 <= \^axi_arready_reg_0\;
  axi_awready_reg_0 <= \^axi_awready_reg_0\;
  axi_bvalid_reg_0 <= \^axi_bvalid_reg_0\;
  axi_rvalid_reg_0 <= \^axi_rvalid_reg_0\;
  axi_wready_reg_0 <= \^axi_wready_reg_0\;
  w_captured_reg_0 <= \^w_captured_reg_0\;
  wr_in_prog <= \^wr_in_prog\;
  \wr_wait_cnt_reg[0]_0\ <= \^wr_wait_cnt_reg[0]_0\;
  \wr_wait_cnt_reg[1]_0\ <= \^wr_wait_cnt_reg[1]_0\;
aw_captured_reg: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => '1',
      D => aw_captured_reg_1,
      Q => \^aw_captured_reg_0\,
      R => '0'
    );
\awaddr_lat[5]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0040"
    )
        port map (
      I0 => \^wr_in_prog\,
      I1 => npu_4n_awvalid,
      I2 => \^axi_awready_reg_0\,
      I3 => loadb120_out,
      O => awaddr_lat(0)
    );
\awaddr_lat_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => awaddr_lat(0),
      D => npu_4n_awaddr(0),
      Q => \awaddr_lat_reg_n_0_[2]\,
      R => \p_0_in__0\
    );
\awaddr_lat_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => awaddr_lat(0),
      D => npu_4n_awaddr(1),
      Q => \awaddr_lat_reg_n_0_[3]\,
      R => \p_0_in__0\
    );
\awaddr_lat_reg[4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => awaddr_lat(0),
      D => npu_4n_awaddr(2),
      Q => \awaddr_lat_reg_n_0_[4]\,
      R => \p_0_in__0\
    );
\awaddr_lat_reg[5]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => awaddr_lat(0),
      D => npu_4n_awaddr(3),
      Q => \awaddr_lat_reg_n_0_[5]\,
      R => \p_0_in__0\
    );
axi_arready_i_1: unisim.vcomponents.LUT5
    generic map(
      INIT => X"C0CC8C8C"
    )
        port map (
      I0 => npu_4n_rready,
      I1 => npu_4n_aresetn,
      I2 => \^axi_rvalid_reg_0\,
      I3 => npu_4n_arvalid,
      I4 => \^axi_arready_reg_0\,
      O => axi_arready_i_1_n_0
    );
axi_arready_reg: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => '1',
      D => axi_arready_i_1_n_0,
      Q => \^axi_arready_reg_0\,
      R => '0'
    );
axi_awready_i_1: unisim.vcomponents.LUT5
    generic map(
      INIT => X"888A8A8A"
    )
        port map (
      I0 => axi_awready_i_2_n_0,
      I1 => \^wr_in_prog\,
      I2 => loadb120_out,
      I3 => \^axi_awready_reg_0\,
      I4 => npu_4n_awvalid,
      O => axi_awready_i_1_n_0
    );
axi_awready_i_2: unisim.vcomponents.LUT6
    generic map(
      INIT => X"A8888888A888AAAA"
    )
        port map (
      I0 => npu_4n_aresetn,
      I1 => \^axi_awready_reg_0\,
      I2 => \^axi_bvalid_reg_0\,
      I3 => npu_4n_bready,
      I4 => \^wr_in_prog\,
      I5 => \^aw_captured_reg_0\,
      O => axi_awready_i_2_n_0
    );
axi_awready_reg: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => '1',
      D => axi_awready_i_1_n_0,
      Q => \^axi_awready_reg_0\,
      R => '0'
    );
axi_bvalid_i_1: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00000000ABFAFBFA"
    )
        port map (
      I0 => \^aw_captured\,
      I1 => \^wr_wait_cnt_reg[1]_0\,
      I2 => \^axi_bvalid_reg_0\,
      I3 => \^wr_in_prog\,
      I4 => npu_4n_bready,
      I5 => axi_bvalid_i_3_n_0,
      O => axi_bvalid_i_1_n_0
    );
axi_bvalid_i_3: unisim.vcomponents.LUT5
    generic map(
      INIT => X"5F575555"
    )
        port map (
      I0 => npu_4n_aresetn,
      I1 => p_0_in(0),
      I2 => p_0_in(3),
      I3 => p_0_in(2),
      I4 => \^aw_captured\,
      O => axi_bvalid_i_3_n_0
    );
axi_bvalid_reg: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => '1',
      D => axi_bvalid_i_1_n_0,
      Q => \^axi_bvalid_reg_0\,
      R => '0'
    );
\axi_rdata[0]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"CFAFCFA0C0AFC0A0"
    )
        port map (
      I0 => slv_reg1(0),
      I1 => slv_reg3(0),
      I2 => npu_4n_araddr(0),
      I3 => npu_4n_araddr(1),
      I4 => slv_reg0(0),
      I5 => slv_reg2(0),
      O => \axi_rdata[0]_i_2_n_0\
    );
\axi_rdata[0]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"CFAFCFA0C0AFC0A0"
    )
        port map (
      I0 => slv_reg5(0),
      I1 => slv_reg7(0),
      I2 => npu_4n_araddr(0),
      I3 => npu_4n_araddr(1),
      I4 => slv_reg4(0),
      I5 => slv_reg6(0),
      O => \axi_rdata[0]_i_3_n_0\
    );
\axi_rdata[10]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"CFAFCFA0C0AFC0A0"
    )
        port map (
      I0 => \slv_reg1__0\(10),
      I1 => slv_reg3(10),
      I2 => npu_4n_araddr(0),
      I3 => npu_4n_araddr(1),
      I4 => \slv_reg0__0\(10),
      I5 => slv_reg2(10),
      O => \axi_rdata[10]_i_2_n_0\
    );
\axi_rdata[10]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"CFAFCFA0C0AFC0A0"
    )
        port map (
      I0 => slv_reg5(10),
      I1 => slv_reg7(10),
      I2 => npu_4n_araddr(0),
      I3 => npu_4n_araddr(1),
      I4 => slv_reg4(10),
      I5 => slv_reg6(10),
      O => \axi_rdata[10]_i_3_n_0\
    );
\axi_rdata[11]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"CFAFCFA0C0AFC0A0"
    )
        port map (
      I0 => \slv_reg1__0\(11),
      I1 => slv_reg3(11),
      I2 => npu_4n_araddr(0),
      I3 => npu_4n_araddr(1),
      I4 => \slv_reg0__0\(11),
      I5 => slv_reg2(11),
      O => \axi_rdata[11]_i_2_n_0\
    );
\axi_rdata[11]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"CFAFCFA0C0AFC0A0"
    )
        port map (
      I0 => slv_reg5(11),
      I1 => slv_reg7(11),
      I2 => npu_4n_araddr(0),
      I3 => npu_4n_araddr(1),
      I4 => slv_reg4(11),
      I5 => slv_reg6(11),
      O => \axi_rdata[11]_i_3_n_0\
    );
\axi_rdata[12]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"CFAFCFA0C0AFC0A0"
    )
        port map (
      I0 => \slv_reg1__0\(12),
      I1 => slv_reg3(12),
      I2 => npu_4n_araddr(0),
      I3 => npu_4n_araddr(1),
      I4 => \slv_reg0__0\(12),
      I5 => slv_reg2(12),
      O => \axi_rdata[12]_i_2_n_0\
    );
\axi_rdata[12]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"CFAFCFA0C0AFC0A0"
    )
        port map (
      I0 => slv_reg5(12),
      I1 => slv_reg7(12),
      I2 => npu_4n_araddr(0),
      I3 => npu_4n_araddr(1),
      I4 => slv_reg4(12),
      I5 => slv_reg6(12),
      O => \axi_rdata[12]_i_3_n_0\
    );
\axi_rdata[13]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"CFAFCFA0C0AFC0A0"
    )
        port map (
      I0 => \slv_reg1__0\(13),
      I1 => slv_reg3(13),
      I2 => npu_4n_araddr(0),
      I3 => npu_4n_araddr(1),
      I4 => \slv_reg0__0\(13),
      I5 => slv_reg2(13),
      O => \axi_rdata[13]_i_2_n_0\
    );
\axi_rdata[13]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"CFAFCFA0C0AFC0A0"
    )
        port map (
      I0 => slv_reg5(13),
      I1 => slv_reg7(13),
      I2 => npu_4n_araddr(0),
      I3 => npu_4n_araddr(1),
      I4 => slv_reg4(13),
      I5 => slv_reg6(13),
      O => \axi_rdata[13]_i_3_n_0\
    );
\axi_rdata[14]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"CFAFCFA0C0AFC0A0"
    )
        port map (
      I0 => \slv_reg1__0\(14),
      I1 => slv_reg3(14),
      I2 => npu_4n_araddr(0),
      I3 => npu_4n_araddr(1),
      I4 => \slv_reg0__0\(14),
      I5 => slv_reg2(14),
      O => \axi_rdata[14]_i_2_n_0\
    );
\axi_rdata[14]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"CFAFCFA0C0AFC0A0"
    )
        port map (
      I0 => slv_reg5(14),
      I1 => slv_reg7(14),
      I2 => npu_4n_araddr(0),
      I3 => npu_4n_araddr(1),
      I4 => slv_reg4(14),
      I5 => slv_reg6(14),
      O => \axi_rdata[14]_i_3_n_0\
    );
\axi_rdata[15]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"CFAFCFA0C0AFC0A0"
    )
        port map (
      I0 => \slv_reg1__0\(15),
      I1 => slv_reg3(15),
      I2 => npu_4n_araddr(0),
      I3 => npu_4n_araddr(1),
      I4 => \slv_reg0__0\(15),
      I5 => slv_reg2(15),
      O => \axi_rdata[15]_i_2_n_0\
    );
\axi_rdata[15]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"CFAFCFA0C0AFC0A0"
    )
        port map (
      I0 => slv_reg5(15),
      I1 => slv_reg7(15),
      I2 => npu_4n_araddr(0),
      I3 => npu_4n_araddr(1),
      I4 => slv_reg4(15),
      I5 => slv_reg6(15),
      O => \axi_rdata[15]_i_3_n_0\
    );
\axi_rdata[16]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"CFAFCFA0C0AFC0A0"
    )
        port map (
      I0 => \slv_reg1__0\(16),
      I1 => slv_reg3(16),
      I2 => npu_4n_araddr(0),
      I3 => npu_4n_araddr(1),
      I4 => \slv_reg0__0\(16),
      I5 => slv_reg2(16),
      O => \axi_rdata[16]_i_2_n_0\
    );
\axi_rdata[16]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"CFAFCFA0C0AFC0A0"
    )
        port map (
      I0 => slv_reg5(16),
      I1 => slv_reg7(16),
      I2 => npu_4n_araddr(0),
      I3 => npu_4n_araddr(1),
      I4 => slv_reg4(16),
      I5 => slv_reg6(16),
      O => \axi_rdata[16]_i_3_n_0\
    );
\axi_rdata[17]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"CFAFCFA0C0AFC0A0"
    )
        port map (
      I0 => \slv_reg1__0\(17),
      I1 => slv_reg3(17),
      I2 => npu_4n_araddr(0),
      I3 => npu_4n_araddr(1),
      I4 => \slv_reg0__0\(17),
      I5 => slv_reg2(17),
      O => \axi_rdata[17]_i_2_n_0\
    );
\axi_rdata[17]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"CFAFCFA0C0AFC0A0"
    )
        port map (
      I0 => slv_reg5(17),
      I1 => slv_reg7(17),
      I2 => npu_4n_araddr(0),
      I3 => npu_4n_araddr(1),
      I4 => slv_reg4(17),
      I5 => slv_reg6(17),
      O => \axi_rdata[17]_i_3_n_0\
    );
\axi_rdata[18]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"CFAFCFA0C0AFC0A0"
    )
        port map (
      I0 => \slv_reg1__0\(18),
      I1 => slv_reg3(18),
      I2 => npu_4n_araddr(0),
      I3 => npu_4n_araddr(1),
      I4 => \slv_reg0__0\(18),
      I5 => slv_reg2(18),
      O => \axi_rdata[18]_i_2_n_0\
    );
\axi_rdata[18]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"CFAFCFA0C0AFC0A0"
    )
        port map (
      I0 => slv_reg5(18),
      I1 => slv_reg7(18),
      I2 => npu_4n_araddr(0),
      I3 => npu_4n_araddr(1),
      I4 => slv_reg4(18),
      I5 => slv_reg6(18),
      O => \axi_rdata[18]_i_3_n_0\
    );
\axi_rdata[19]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"CFAFCFA0C0AFC0A0"
    )
        port map (
      I0 => \slv_reg1__0\(19),
      I1 => slv_reg3(19),
      I2 => npu_4n_araddr(0),
      I3 => npu_4n_araddr(1),
      I4 => \slv_reg0__0\(19),
      I5 => slv_reg2(19),
      O => \axi_rdata[19]_i_2_n_0\
    );
\axi_rdata[19]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"CFAFCFA0C0AFC0A0"
    )
        port map (
      I0 => slv_reg5(19),
      I1 => slv_reg7(19),
      I2 => npu_4n_araddr(0),
      I3 => npu_4n_araddr(1),
      I4 => slv_reg4(19),
      I5 => slv_reg6(19),
      O => \axi_rdata[19]_i_3_n_0\
    );
\axi_rdata[1]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"CFAFCFA0C0AFC0A0"
    )
        port map (
      I0 => slv_reg1(1),
      I1 => slv_reg3(1),
      I2 => npu_4n_araddr(0),
      I3 => npu_4n_araddr(1),
      I4 => \slv_reg0__0\(1),
      I5 => slv_reg2(1),
      O => \axi_rdata[1]_i_2_n_0\
    );
\axi_rdata[1]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"CFAFCFA0C0AFC0A0"
    )
        port map (
      I0 => slv_reg5(1),
      I1 => slv_reg7(1),
      I2 => npu_4n_araddr(0),
      I3 => npu_4n_araddr(1),
      I4 => slv_reg4(1),
      I5 => slv_reg6(1),
      O => \axi_rdata[1]_i_3_n_0\
    );
\axi_rdata[20]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"CFAFCFA0C0AFC0A0"
    )
        port map (
      I0 => \slv_reg1__0\(20),
      I1 => slv_reg3(20),
      I2 => npu_4n_araddr(0),
      I3 => npu_4n_araddr(1),
      I4 => \slv_reg0__0\(20),
      I5 => slv_reg2(20),
      O => \axi_rdata[20]_i_2_n_0\
    );
\axi_rdata[20]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"CFAFCFA0C0AFC0A0"
    )
        port map (
      I0 => slv_reg5(20),
      I1 => slv_reg7(20),
      I2 => npu_4n_araddr(0),
      I3 => npu_4n_araddr(1),
      I4 => slv_reg4(20),
      I5 => slv_reg6(20),
      O => \axi_rdata[20]_i_3_n_0\
    );
\axi_rdata[21]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"CFAFCFA0C0AFC0A0"
    )
        port map (
      I0 => \slv_reg1__0\(21),
      I1 => slv_reg3(21),
      I2 => npu_4n_araddr(0),
      I3 => npu_4n_araddr(1),
      I4 => \slv_reg0__0\(21),
      I5 => slv_reg2(21),
      O => \axi_rdata[21]_i_2_n_0\
    );
\axi_rdata[21]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"CFAFCFA0C0AFC0A0"
    )
        port map (
      I0 => slv_reg5(21),
      I1 => slv_reg7(21),
      I2 => npu_4n_araddr(0),
      I3 => npu_4n_araddr(1),
      I4 => slv_reg4(21),
      I5 => slv_reg6(21),
      O => \axi_rdata[21]_i_3_n_0\
    );
\axi_rdata[22]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"CFAFCFA0C0AFC0A0"
    )
        port map (
      I0 => \slv_reg1__0\(22),
      I1 => slv_reg3(22),
      I2 => npu_4n_araddr(0),
      I3 => npu_4n_araddr(1),
      I4 => \slv_reg0__0\(22),
      I5 => slv_reg2(22),
      O => \axi_rdata[22]_i_2_n_0\
    );
\axi_rdata[22]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"CFAFCFA0C0AFC0A0"
    )
        port map (
      I0 => slv_reg5(22),
      I1 => slv_reg7(22),
      I2 => npu_4n_araddr(0),
      I3 => npu_4n_araddr(1),
      I4 => slv_reg4(22),
      I5 => slv_reg6(22),
      O => \axi_rdata[22]_i_3_n_0\
    );
\axi_rdata[23]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"CFAFCFA0C0AFC0A0"
    )
        port map (
      I0 => \slv_reg1__0\(23),
      I1 => slv_reg3(23),
      I2 => npu_4n_araddr(0),
      I3 => npu_4n_araddr(1),
      I4 => \slv_reg0__0\(23),
      I5 => slv_reg2(23),
      O => \axi_rdata[23]_i_2_n_0\
    );
\axi_rdata[23]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"CFAFCFA0C0AFC0A0"
    )
        port map (
      I0 => slv_reg5(23),
      I1 => slv_reg7(23),
      I2 => npu_4n_araddr(0),
      I3 => npu_4n_araddr(1),
      I4 => slv_reg4(23),
      I5 => slv_reg6(23),
      O => \axi_rdata[23]_i_3_n_0\
    );
\axi_rdata[24]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"CFAFCFA0C0AFC0A0"
    )
        port map (
      I0 => \slv_reg1__0\(24),
      I1 => slv_reg3(24),
      I2 => npu_4n_araddr(0),
      I3 => npu_4n_araddr(1),
      I4 => \slv_reg0__0\(24),
      I5 => slv_reg2(24),
      O => \axi_rdata[24]_i_2_n_0\
    );
\axi_rdata[24]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"CFAFCFA0C0AFC0A0"
    )
        port map (
      I0 => slv_reg5(24),
      I1 => slv_reg7(24),
      I2 => npu_4n_araddr(0),
      I3 => npu_4n_araddr(1),
      I4 => slv_reg4(24),
      I5 => slv_reg6(24),
      O => \axi_rdata[24]_i_3_n_0\
    );
\axi_rdata[25]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"CFAFCFA0C0AFC0A0"
    )
        port map (
      I0 => \slv_reg1__0\(25),
      I1 => slv_reg3(25),
      I2 => npu_4n_araddr(0),
      I3 => npu_4n_araddr(1),
      I4 => \slv_reg0__0\(25),
      I5 => slv_reg2(25),
      O => \axi_rdata[25]_i_2_n_0\
    );
\axi_rdata[25]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"CFAFCFA0C0AFC0A0"
    )
        port map (
      I0 => slv_reg5(25),
      I1 => slv_reg7(25),
      I2 => npu_4n_araddr(0),
      I3 => npu_4n_araddr(1),
      I4 => slv_reg4(25),
      I5 => slv_reg6(25),
      O => \axi_rdata[25]_i_3_n_0\
    );
\axi_rdata[26]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"CFAFCFA0C0AFC0A0"
    )
        port map (
      I0 => \slv_reg1__0\(26),
      I1 => slv_reg3(26),
      I2 => npu_4n_araddr(0),
      I3 => npu_4n_araddr(1),
      I4 => \slv_reg0__0\(26),
      I5 => slv_reg2(26),
      O => \axi_rdata[26]_i_2_n_0\
    );
\axi_rdata[26]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"CFAFCFA0C0AFC0A0"
    )
        port map (
      I0 => slv_reg5(26),
      I1 => slv_reg7(26),
      I2 => npu_4n_araddr(0),
      I3 => npu_4n_araddr(1),
      I4 => slv_reg4(26),
      I5 => slv_reg6(26),
      O => \axi_rdata[26]_i_3_n_0\
    );
\axi_rdata[27]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"CFAFCFA0C0AFC0A0"
    )
        port map (
      I0 => \slv_reg1__0\(27),
      I1 => slv_reg3(27),
      I2 => npu_4n_araddr(0),
      I3 => npu_4n_araddr(1),
      I4 => \slv_reg0__0\(27),
      I5 => slv_reg2(27),
      O => \axi_rdata[27]_i_2_n_0\
    );
\axi_rdata[27]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"CFAFCFA0C0AFC0A0"
    )
        port map (
      I0 => slv_reg5(27),
      I1 => slv_reg7(27),
      I2 => npu_4n_araddr(0),
      I3 => npu_4n_araddr(1),
      I4 => slv_reg4(27),
      I5 => slv_reg6(27),
      O => \axi_rdata[27]_i_3_n_0\
    );
\axi_rdata[28]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"CFAFCFA0C0AFC0A0"
    )
        port map (
      I0 => \slv_reg1__0\(28),
      I1 => slv_reg3(28),
      I2 => npu_4n_araddr(0),
      I3 => npu_4n_araddr(1),
      I4 => \slv_reg0__0\(28),
      I5 => slv_reg2(28),
      O => \axi_rdata[28]_i_2_n_0\
    );
\axi_rdata[28]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"CFAFCFA0C0AFC0A0"
    )
        port map (
      I0 => slv_reg5(28),
      I1 => slv_reg7(28),
      I2 => npu_4n_araddr(0),
      I3 => npu_4n_araddr(1),
      I4 => slv_reg4(28),
      I5 => slv_reg6(28),
      O => \axi_rdata[28]_i_3_n_0\
    );
\axi_rdata[29]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"CFAFCFA0C0AFC0A0"
    )
        port map (
      I0 => \slv_reg1__0\(29),
      I1 => slv_reg3(29),
      I2 => npu_4n_araddr(0),
      I3 => npu_4n_araddr(1),
      I4 => \slv_reg0__0\(29),
      I5 => slv_reg2(29),
      O => \axi_rdata[29]_i_2_n_0\
    );
\axi_rdata[29]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"CFAFCFA0C0AFC0A0"
    )
        port map (
      I0 => slv_reg5(29),
      I1 => slv_reg7(29),
      I2 => npu_4n_araddr(0),
      I3 => npu_4n_araddr(1),
      I4 => slv_reg4(29),
      I5 => slv_reg6(29),
      O => \axi_rdata[29]_i_3_n_0\
    );
\axi_rdata[2]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"CFAFCFA0C0AFC0A0"
    )
        port map (
      I0 => slv_reg1(2),
      I1 => slv_reg3(2),
      I2 => npu_4n_araddr(0),
      I3 => npu_4n_araddr(1),
      I4 => \slv_reg0__0\(2),
      I5 => slv_reg2(2),
      O => \axi_rdata[2]_i_2_n_0\
    );
\axi_rdata[2]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"CFAFCFA0C0AFC0A0"
    )
        port map (
      I0 => slv_reg5(2),
      I1 => slv_reg7(2),
      I2 => npu_4n_araddr(0),
      I3 => npu_4n_araddr(1),
      I4 => slv_reg4(2),
      I5 => slv_reg6(2),
      O => \axi_rdata[2]_i_3_n_0\
    );
\axi_rdata[30]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"CFAFCFA0C0AFC0A0"
    )
        port map (
      I0 => \slv_reg1__0\(30),
      I1 => slv_reg3(30),
      I2 => npu_4n_araddr(0),
      I3 => npu_4n_araddr(1),
      I4 => \slv_reg0__0\(30),
      I5 => slv_reg2(30),
      O => \axi_rdata[30]_i_2_n_0\
    );
\axi_rdata[30]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"CFAFCFA0C0AFC0A0"
    )
        port map (
      I0 => slv_reg5(30),
      I1 => slv_reg7(30),
      I2 => npu_4n_araddr(0),
      I3 => npu_4n_araddr(1),
      I4 => slv_reg4(30),
      I5 => slv_reg6(30),
      O => \axi_rdata[30]_i_3_n_0\
    );
\axi_rdata[31]_i_2\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"08"
    )
        port map (
      I0 => \^axi_arready_reg_0\,
      I1 => npu_4n_arvalid,
      I2 => \^axi_rvalid_reg_0\,
      O => axi_rresp(0)
    );
\axi_rdata[31]_i_3\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"00AC"
    )
        port map (
      I0 => \axi_rdata[31]_i_4_n_0\,
      I1 => \axi_rdata[31]_i_5_n_0\,
      I2 => npu_4n_araddr(2),
      I3 => npu_4n_araddr(3),
      O => axi_rdata(31)
    );
\axi_rdata[31]_i_4\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"CFAFCFA0C0AFC0A0"
    )
        port map (
      I0 => slv_reg5(31),
      I1 => slv_reg7(31),
      I2 => npu_4n_araddr(0),
      I3 => npu_4n_araddr(1),
      I4 => slv_reg4(31),
      I5 => slv_reg6(31),
      O => \axi_rdata[31]_i_4_n_0\
    );
\axi_rdata[31]_i_5\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"CFAFCFA0C0AFC0A0"
    )
        port map (
      I0 => \slv_reg1__0\(31),
      I1 => slv_reg3(31),
      I2 => npu_4n_araddr(0),
      I3 => npu_4n_araddr(1),
      I4 => \slv_reg0__0\(31),
      I5 => slv_reg2(31),
      O => \axi_rdata[31]_i_5_n_0\
    );
\axi_rdata[3]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"CFAFCFA0C0AFC0A0"
    )
        port map (
      I0 => slv_reg1(3),
      I1 => slv_reg3(3),
      I2 => npu_4n_araddr(0),
      I3 => npu_4n_araddr(1),
      I4 => \slv_reg0__0\(3),
      I5 => slv_reg2(3),
      O => \axi_rdata[3]_i_2_n_0\
    );
\axi_rdata[3]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"CFAFCFA0C0AFC0A0"
    )
        port map (
      I0 => slv_reg5(3),
      I1 => slv_reg7(3),
      I2 => npu_4n_araddr(0),
      I3 => npu_4n_araddr(1),
      I4 => slv_reg4(3),
      I5 => slv_reg6(3),
      O => \axi_rdata[3]_i_3_n_0\
    );
\axi_rdata[4]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"CFAFCFA0C0AFC0A0"
    )
        port map (
      I0 => slv_reg1(4),
      I1 => slv_reg3(4),
      I2 => npu_4n_araddr(0),
      I3 => npu_4n_araddr(1),
      I4 => \slv_reg0__0\(4),
      I5 => slv_reg2(4),
      O => \axi_rdata[4]_i_2_n_0\
    );
\axi_rdata[4]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"CFAFCFA0C0AFC0A0"
    )
        port map (
      I0 => slv_reg5(4),
      I1 => slv_reg7(4),
      I2 => npu_4n_araddr(0),
      I3 => npu_4n_araddr(1),
      I4 => slv_reg4(4),
      I5 => slv_reg6(4),
      O => \axi_rdata[4]_i_3_n_0\
    );
\axi_rdata[5]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"CFAFCFA0C0AFC0A0"
    )
        port map (
      I0 => slv_reg1(5),
      I1 => slv_reg3(5),
      I2 => npu_4n_araddr(0),
      I3 => npu_4n_araddr(1),
      I4 => \slv_reg0__0\(5),
      I5 => slv_reg2(5),
      O => \axi_rdata[5]_i_2_n_0\
    );
\axi_rdata[5]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"CFAFCFA0C0AFC0A0"
    )
        port map (
      I0 => slv_reg5(5),
      I1 => slv_reg7(5),
      I2 => npu_4n_araddr(0),
      I3 => npu_4n_araddr(1),
      I4 => slv_reg4(5),
      I5 => slv_reg6(5),
      O => \axi_rdata[5]_i_3_n_0\
    );
\axi_rdata[6]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"CFAFCFA0C0AFC0A0"
    )
        port map (
      I0 => slv_reg1(6),
      I1 => slv_reg3(6),
      I2 => npu_4n_araddr(0),
      I3 => npu_4n_araddr(1),
      I4 => \slv_reg0__0\(6),
      I5 => slv_reg2(6),
      O => \axi_rdata[6]_i_2_n_0\
    );
\axi_rdata[6]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"CFAFCFA0C0AFC0A0"
    )
        port map (
      I0 => slv_reg5(6),
      I1 => slv_reg7(6),
      I2 => npu_4n_araddr(0),
      I3 => npu_4n_araddr(1),
      I4 => slv_reg4(6),
      I5 => slv_reg6(6),
      O => \axi_rdata[6]_i_3_n_0\
    );
\axi_rdata[7]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"CFAFCFA0C0AFC0A0"
    )
        port map (
      I0 => slv_reg1(7),
      I1 => slv_reg3(7),
      I2 => npu_4n_araddr(0),
      I3 => npu_4n_araddr(1),
      I4 => \slv_reg0__0\(7),
      I5 => slv_reg2(7),
      O => \axi_rdata[7]_i_2_n_0\
    );
\axi_rdata[7]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"CFAFCFA0C0AFC0A0"
    )
        port map (
      I0 => slv_reg5(7),
      I1 => slv_reg7(7),
      I2 => npu_4n_araddr(0),
      I3 => npu_4n_araddr(1),
      I4 => slv_reg4(7),
      I5 => slv_reg6(7),
      O => \axi_rdata[7]_i_3_n_0\
    );
\axi_rdata[8]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"CFAFCFA0C0AFC0A0"
    )
        port map (
      I0 => \slv_reg1__0\(8),
      I1 => slv_reg3(8),
      I2 => npu_4n_araddr(0),
      I3 => npu_4n_araddr(1),
      I4 => \slv_reg0__0\(8),
      I5 => slv_reg2(8),
      O => \axi_rdata[8]_i_2_n_0\
    );
\axi_rdata[8]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"CFAFCFA0C0AFC0A0"
    )
        port map (
      I0 => slv_reg5(8),
      I1 => slv_reg7(8),
      I2 => npu_4n_araddr(0),
      I3 => npu_4n_araddr(1),
      I4 => slv_reg4(8),
      I5 => slv_reg6(8),
      O => \axi_rdata[8]_i_3_n_0\
    );
\axi_rdata[9]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"CFAFCFA0C0AFC0A0"
    )
        port map (
      I0 => \slv_reg1__0\(9),
      I1 => slv_reg3(9),
      I2 => npu_4n_araddr(0),
      I3 => npu_4n_araddr(1),
      I4 => \slv_reg0__0\(9),
      I5 => slv_reg2(9),
      O => \axi_rdata[9]_i_2_n_0\
    );
\axi_rdata[9]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"CFAFCFA0C0AFC0A0"
    )
        port map (
      I0 => slv_reg5(9),
      I1 => slv_reg7(9),
      I2 => npu_4n_araddr(0),
      I3 => npu_4n_araddr(1),
      I4 => slv_reg4(9),
      I5 => slv_reg6(9),
      O => \axi_rdata[9]_i_3_n_0\
    );
\axi_rdata_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => axi_rresp(0),
      D => axi_rdata(0),
      Q => npu_4n_rdata(0),
      R => \p_0_in__0\
    );
\axi_rdata_reg[10]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => axi_rresp(0),
      D => axi_rdata(10),
      Q => npu_4n_rdata(10),
      R => \p_0_in__0\
    );
\axi_rdata_reg[11]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => axi_rresp(0),
      D => axi_rdata(11),
      Q => npu_4n_rdata(11),
      R => \p_0_in__0\
    );
\axi_rdata_reg[12]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => axi_rresp(0),
      D => axi_rdata(12),
      Q => npu_4n_rdata(12),
      R => \p_0_in__0\
    );
\axi_rdata_reg[13]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => axi_rresp(0),
      D => axi_rdata(13),
      Q => npu_4n_rdata(13),
      R => \p_0_in__0\
    );
\axi_rdata_reg[14]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => axi_rresp(0),
      D => axi_rdata(14),
      Q => npu_4n_rdata(14),
      R => \p_0_in__0\
    );
\axi_rdata_reg[15]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => axi_rresp(0),
      D => axi_rdata(15),
      Q => npu_4n_rdata(15),
      R => \p_0_in__0\
    );
\axi_rdata_reg[16]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => axi_rresp(0),
      D => axi_rdata(16),
      Q => npu_4n_rdata(16),
      R => \p_0_in__0\
    );
\axi_rdata_reg[17]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => axi_rresp(0),
      D => axi_rdata(17),
      Q => npu_4n_rdata(17),
      R => \p_0_in__0\
    );
\axi_rdata_reg[18]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => axi_rresp(0),
      D => axi_rdata(18),
      Q => npu_4n_rdata(18),
      R => \p_0_in__0\
    );
\axi_rdata_reg[19]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => axi_rresp(0),
      D => axi_rdata(19),
      Q => npu_4n_rdata(19),
      R => \p_0_in__0\
    );
\axi_rdata_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => axi_rresp(0),
      D => axi_rdata(1),
      Q => npu_4n_rdata(1),
      R => \p_0_in__0\
    );
\axi_rdata_reg[20]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => axi_rresp(0),
      D => axi_rdata(20),
      Q => npu_4n_rdata(20),
      R => \p_0_in__0\
    );
\axi_rdata_reg[21]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => axi_rresp(0),
      D => axi_rdata(21),
      Q => npu_4n_rdata(21),
      R => \p_0_in__0\
    );
\axi_rdata_reg[22]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => axi_rresp(0),
      D => axi_rdata(22),
      Q => npu_4n_rdata(22),
      R => \p_0_in__0\
    );
\axi_rdata_reg[23]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => axi_rresp(0),
      D => axi_rdata(23),
      Q => npu_4n_rdata(23),
      R => \p_0_in__0\
    );
\axi_rdata_reg[24]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => axi_rresp(0),
      D => axi_rdata(24),
      Q => npu_4n_rdata(24),
      R => \p_0_in__0\
    );
\axi_rdata_reg[25]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => axi_rresp(0),
      D => axi_rdata(25),
      Q => npu_4n_rdata(25),
      R => \p_0_in__0\
    );
\axi_rdata_reg[26]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => axi_rresp(0),
      D => axi_rdata(26),
      Q => npu_4n_rdata(26),
      R => \p_0_in__0\
    );
\axi_rdata_reg[27]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => axi_rresp(0),
      D => axi_rdata(27),
      Q => npu_4n_rdata(27),
      R => \p_0_in__0\
    );
\axi_rdata_reg[28]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => axi_rresp(0),
      D => axi_rdata(28),
      Q => npu_4n_rdata(28),
      R => \p_0_in__0\
    );
\axi_rdata_reg[29]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => axi_rresp(0),
      D => axi_rdata(29),
      Q => npu_4n_rdata(29),
      R => \p_0_in__0\
    );
\axi_rdata_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => axi_rresp(0),
      D => axi_rdata(2),
      Q => npu_4n_rdata(2),
      R => \p_0_in__0\
    );
\axi_rdata_reg[30]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => axi_rresp(0),
      D => axi_rdata(30),
      Q => npu_4n_rdata(30),
      R => \p_0_in__0\
    );
\axi_rdata_reg[31]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => axi_rresp(0),
      D => axi_rdata(31),
      Q => npu_4n_rdata(31),
      R => \p_0_in__0\
    );
\axi_rdata_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => axi_rresp(0),
      D => axi_rdata(3),
      Q => npu_4n_rdata(3),
      R => \p_0_in__0\
    );
\axi_rdata_reg[4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => axi_rresp(0),
      D => axi_rdata(4),
      Q => npu_4n_rdata(4),
      R => \p_0_in__0\
    );
\axi_rdata_reg[5]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => axi_rresp(0),
      D => axi_rdata(5),
      Q => npu_4n_rdata(5),
      R => \p_0_in__0\
    );
\axi_rdata_reg[6]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => axi_rresp(0),
      D => axi_rdata(6),
      Q => npu_4n_rdata(6),
      R => \p_0_in__0\
    );
\axi_rdata_reg[7]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => axi_rresp(0),
      D => axi_rdata(7),
      Q => npu_4n_rdata(7),
      R => \p_0_in__0\
    );
\axi_rdata_reg[8]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => axi_rresp(0),
      D => axi_rdata(8),
      Q => npu_4n_rdata(8),
      R => \p_0_in__0\
    );
\axi_rdata_reg[9]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => axi_rresp(0),
      D => axi_rdata(9),
      Q => npu_4n_rdata(9),
      R => \p_0_in__0\
    );
axi_rvalid_reg: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => '1',
      D => axi_rvalid_reg_1,
      Q => \^axi_rvalid_reg_0\,
      R => '0'
    );
axi_wready_i_1: unisim.vcomponents.LUT5
    generic map(
      INIT => X"888A8A8A"
    )
        port map (
      I0 => axi_wready_i_2_n_0,
      I1 => \^wr_in_prog\,
      I2 => loadb120_out,
      I3 => \^axi_wready_reg_0\,
      I4 => npu_4n_wvalid,
      O => axi_wready_i_1_n_0
    );
axi_wready_i_2: unisim.vcomponents.LUT6
    generic map(
      INIT => X"A8888888A888AAAA"
    )
        port map (
      I0 => npu_4n_aresetn,
      I1 => \^axi_wready_reg_0\,
      I2 => \^axi_bvalid_reg_0\,
      I3 => npu_4n_bready,
      I4 => \^wr_in_prog\,
      I5 => \^w_captured_reg_0\,
      O => axi_wready_i_2_n_0
    );
axi_wready_reg: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => '1',
      D => axi_wready_i_1_n_0,
      Q => \^axi_wready_reg_0\,
      R => '0'
    );
\gen_neurons[0].u_neuron\: entity work.NPU_Block_Design_npu_4n_0_0_neuron
     port map (
      B(7 downto 0) => p_7_out(7 downto 0),
      DUMMY_MUX_Z => loadb(0),
      E(0) => \gen_neurons[0].u_neuron_n_8\,
      P(31 downto 0) => \mac0/acc_reg\(31 downto 0),
      Q(0) => wstrb_lat(0),
      RSTP => RSTM,
      acc0 => \^w_captured_reg_0\,
      acc0_0 => \gen_neurons[3].u_neuron_n_32\,
      acc0_1 => \^aw_captured_reg_0\,
      acc0_2(3) => \awaddr_lat_reg_n_0_[5]\,
      acc0_2(2) => \awaddr_lat_reg_n_0_[4]\,
      acc0_2(1) => \awaddr_lat_reg_n_0_[3]\,
      acc0_2(0) => \awaddr_lat_reg_n_0_[2]\,
      acc0_3(7) => \wdata_lat_reg_n_0_[7]\,
      acc0_3(6) => \wdata_lat_reg_n_0_[6]\,
      acc0_3(5) => \wdata_lat_reg_n_0_[5]\,
      acc0_3(4) => \wdata_lat_reg_n_0_[4]\,
      acc0_3(3) => \wdata_lat_reg_n_0_[3]\,
      acc0_3(2) => \wdata_lat_reg_n_0_[2]\,
      acc0_3(1) => \wdata_lat_reg_n_0_[1]\,
      acc0_3(0) => \wdata_lat_reg_n_0_[0]\,
      acc0_4(31 downto 0) => slv_reg4(31 downto 0),
      axi_awready_reg => \^axi_wready_reg_0\,
      axi_awready_reg_0 => \^axi_awready_reg_0\,
      axi_bvalid_reg => \^wr_in_prog\,
      loadb120_out => loadb120_out,
      npu_4n_aclk => npu_4n_aclk,
      npu_4n_aresetn => npu_4n_aresetn,
      npu_4n_awaddr(3 downto 0) => npu_4n_awaddr(3 downto 0),
      \npu_4n_awaddr[5]\ => \gen_neurons[0].u_neuron_n_12\,
      npu_4n_awvalid => npu_4n_awvalid,
      npu_4n_wdata(7 downto 0) => npu_4n_wdata(7 downto 0),
      npu_4n_wstrb(0) => npu_4n_wstrb(0),
      npu_4n_wvalid => npu_4n_wvalid,
      p_0_in(2 downto 0) => p_0_in(2 downto 0),
      \p_0_in__0\ => \p_0_in__0\,
      wr_in_prog_reg => \^aw_captured\,
      \wstrb_lat_reg[0]\ => \gen_neurons[0].u_neuron_n_13\
    );
\gen_neurons[1].u_neuron\: entity work.NPU_Block_Design_npu_4n_0_0_neuron_0
     port map (
      B(7 downto 0) => p_7_out(7 downto 0),
      D(7 downto 0) => p_7_out(15 downto 8),
      DUMMY_MUX_Z => loadb(1),
      E(0) => \gen_neurons[0].u_neuron_n_8\,
      P(31 downto 0) => \mac0/acc_reg_0\(31 downto 0),
      Q(0) => wstrb_lat(1),
      RSTP => RSTM,
      acc0 => \^w_captured_reg_0\,
      acc0_0 => \gen_neurons[3].u_neuron_n_32\,
      acc0_1(31 downto 0) => slv_reg5(31 downto 0),
      npu_4n_aclk => npu_4n_aclk,
      npu_4n_aresetn => npu_4n_aresetn,
      npu_4n_wdata(7 downto 0) => npu_4n_wdata(15 downto 8),
      npu_4n_wstrb(0) => npu_4n_wstrb(1),
      \p_0_in__0\ => \p_0_in__0\,
      \slv_reg3_reg[15]\(7) => \wdata_lat_reg_n_0_[15]\,
      \slv_reg3_reg[15]\(6) => \wdata_lat_reg_n_0_[14]\,
      \slv_reg3_reg[15]\(5) => \wdata_lat_reg_n_0_[13]\,
      \slv_reg3_reg[15]\(4) => \wdata_lat_reg_n_0_[12]\,
      \slv_reg3_reg[15]\(3) => \wdata_lat_reg_n_0_[11]\,
      \slv_reg3_reg[15]\(2) => \wdata_lat_reg_n_0_[10]\,
      \slv_reg3_reg[15]\(1) => \wdata_lat_reg_n_0_[9]\,
      \slv_reg3_reg[15]\(0) => \wdata_lat_reg_n_0_[8]\
    );
\gen_neurons[2].u_neuron\: entity work.NPU_Block_Design_npu_4n_0_0_neuron_1
     port map (
      B(7 downto 0) => p_7_out(7 downto 0),
      D(7 downto 0) => p_7_out(23 downto 16),
      DUMMY_MUX_Z => loadb(2),
      E(0) => \gen_neurons[0].u_neuron_n_8\,
      P(31 downto 0) => \mac0/acc_reg\(31 downto 0),
      Q(0) => wstrb_lat(2),
      RSTP => RSTM,
      acc0 => \gen_neurons[2].u_neuron_n_0\,
      acc0_0 => \gen_neurons[2].u_neuron_n_1\,
      acc0_1 => \gen_neurons[2].u_neuron_n_2\,
      acc0_10 => \gen_neurons[2].u_neuron_n_11\,
      acc0_11 => \gen_neurons[2].u_neuron_n_12\,
      acc0_12 => \gen_neurons[2].u_neuron_n_13\,
      acc0_13 => \gen_neurons[2].u_neuron_n_14\,
      acc0_14 => \gen_neurons[2].u_neuron_n_15\,
      acc0_15 => \gen_neurons[2].u_neuron_n_16\,
      acc0_16 => \gen_neurons[2].u_neuron_n_17\,
      acc0_17 => \gen_neurons[2].u_neuron_n_18\,
      acc0_18 => \gen_neurons[2].u_neuron_n_19\,
      acc0_19 => \gen_neurons[2].u_neuron_n_20\,
      acc0_2 => \gen_neurons[2].u_neuron_n_3\,
      acc0_20 => \gen_neurons[2].u_neuron_n_21\,
      acc0_21 => \gen_neurons[2].u_neuron_n_22\,
      acc0_22 => \gen_neurons[2].u_neuron_n_23\,
      acc0_23 => \gen_neurons[2].u_neuron_n_24\,
      acc0_24 => \gen_neurons[2].u_neuron_n_25\,
      acc0_25 => \gen_neurons[2].u_neuron_n_26\,
      acc0_26 => \gen_neurons[2].u_neuron_n_27\,
      acc0_27 => \gen_neurons[2].u_neuron_n_28\,
      acc0_28 => \gen_neurons[2].u_neuron_n_29\,
      acc0_29 => \gen_neurons[2].u_neuron_n_30\,
      acc0_3 => \gen_neurons[2].u_neuron_n_4\,
      acc0_30 => \^w_captured_reg_0\,
      acc0_31 => \gen_neurons[3].u_neuron_n_32\,
      acc0_32(31 downto 0) => slv_reg6(31 downto 0),
      acc0_4 => \gen_neurons[2].u_neuron_n_5\,
      acc0_5 => \gen_neurons[2].u_neuron_n_6\,
      acc0_6 => \gen_neurons[2].u_neuron_n_7\,
      acc0_7 => \gen_neurons[2].u_neuron_n_8\,
      acc0_8 => \gen_neurons[2].u_neuron_n_9\,
      acc0_9 => \gen_neurons[2].u_neuron_n_10\,
      npu_4n_aclk => npu_4n_aclk,
      npu_4n_araddr(1 downto 0) => npu_4n_araddr(1 downto 0),
      npu_4n_aresetn => npu_4n_aresetn,
      npu_4n_wdata(7 downto 0) => npu_4n_wdata(23 downto 16),
      npu_4n_wstrb(0) => npu_4n_wstrb(2),
      \p_0_in__0\ => \p_0_in__0\,
      \slv_reg3_reg[23]\(7) => \wdata_lat_reg_n_0_[23]\,
      \slv_reg3_reg[23]\(6) => \wdata_lat_reg_n_0_[22]\,
      \slv_reg3_reg[23]\(5) => \wdata_lat_reg_n_0_[21]\,
      \slv_reg3_reg[23]\(4) => \wdata_lat_reg_n_0_[20]\,
      \slv_reg3_reg[23]\(3) => \wdata_lat_reg_n_0_[19]\,
      \slv_reg3_reg[23]\(2) => \wdata_lat_reg_n_0_[18]\,
      \slv_reg3_reg[23]\(1) => \wdata_lat_reg_n_0_[17]\,
      \slv_reg3_reg[23]\(0) => \wdata_lat_reg_n_0_[16]\
    );
\gen_neurons[3].u_neuron\: entity work.NPU_Block_Design_npu_4n_0_0_neuron_2
     port map (
      B(7 downto 0) => p_7_out(7 downto 0),
      D(30 downto 0) => axi_rdata(30 downto 0),
      DUMMY_MUX_Z => loadb(3),
      E(0) => \gen_neurons[0].u_neuron_n_8\,
      P(31 downto 0) => \mac0/acc_reg_0\(31 downto 0),
      Q(0) => slv_reg0(0),
      RSTP => RSTM,
      acc0(0) => wstrb_lat(3),
      acc0_0 => \^w_captured_reg_0\,
      acc0_1 => \^aw_captured\,
      acc0_2(31 downto 0) => slv_reg7(31 downto 0),
      \awaddr_lat_reg[4]\ => \gen_neurons[3].u_neuron_n_32\,
      \awaddr_lat_reg[5]\(0) => p_0_in(3),
      \axi_rdata_reg[0]\ => \axi_rdata[0]_i_2_n_0\,
      \axi_rdata_reg[0]_0\ => \axi_rdata[0]_i_3_n_0\,
      \axi_rdata_reg[0]_1\ => \gen_neurons[2].u_neuron_n_0\,
      \axi_rdata_reg[10]\ => \axi_rdata[10]_i_2_n_0\,
      \axi_rdata_reg[10]_0\ => \axi_rdata[10]_i_3_n_0\,
      \axi_rdata_reg[10]_1\ => \gen_neurons[2].u_neuron_n_10\,
      \axi_rdata_reg[11]\ => \axi_rdata[11]_i_2_n_0\,
      \axi_rdata_reg[11]_0\ => \axi_rdata[11]_i_3_n_0\,
      \axi_rdata_reg[11]_1\ => \gen_neurons[2].u_neuron_n_11\,
      \axi_rdata_reg[12]\ => \axi_rdata[12]_i_2_n_0\,
      \axi_rdata_reg[12]_0\ => \axi_rdata[12]_i_3_n_0\,
      \axi_rdata_reg[12]_1\ => \gen_neurons[2].u_neuron_n_12\,
      \axi_rdata_reg[13]\ => \axi_rdata[13]_i_2_n_0\,
      \axi_rdata_reg[13]_0\ => \axi_rdata[13]_i_3_n_0\,
      \axi_rdata_reg[13]_1\ => \gen_neurons[2].u_neuron_n_13\,
      \axi_rdata_reg[14]\ => \axi_rdata[14]_i_2_n_0\,
      \axi_rdata_reg[14]_0\ => \axi_rdata[14]_i_3_n_0\,
      \axi_rdata_reg[14]_1\ => \gen_neurons[2].u_neuron_n_14\,
      \axi_rdata_reg[15]\ => \axi_rdata[15]_i_2_n_0\,
      \axi_rdata_reg[15]_0\ => \axi_rdata[15]_i_3_n_0\,
      \axi_rdata_reg[15]_1\ => \gen_neurons[2].u_neuron_n_15\,
      \axi_rdata_reg[16]\ => \axi_rdata[16]_i_2_n_0\,
      \axi_rdata_reg[16]_0\ => \axi_rdata[16]_i_3_n_0\,
      \axi_rdata_reg[16]_1\ => \gen_neurons[2].u_neuron_n_16\,
      \axi_rdata_reg[17]\ => \axi_rdata[17]_i_2_n_0\,
      \axi_rdata_reg[17]_0\ => \axi_rdata[17]_i_3_n_0\,
      \axi_rdata_reg[17]_1\ => \gen_neurons[2].u_neuron_n_17\,
      \axi_rdata_reg[18]\ => \axi_rdata[18]_i_2_n_0\,
      \axi_rdata_reg[18]_0\ => \axi_rdata[18]_i_3_n_0\,
      \axi_rdata_reg[18]_1\ => \gen_neurons[2].u_neuron_n_18\,
      \axi_rdata_reg[19]\ => \axi_rdata[19]_i_2_n_0\,
      \axi_rdata_reg[19]_0\ => \axi_rdata[19]_i_3_n_0\,
      \axi_rdata_reg[19]_1\ => \gen_neurons[2].u_neuron_n_19\,
      \axi_rdata_reg[1]\ => \axi_rdata[1]_i_2_n_0\,
      \axi_rdata_reg[1]_0\ => \axi_rdata[1]_i_3_n_0\,
      \axi_rdata_reg[1]_1\ => \gen_neurons[2].u_neuron_n_1\,
      \axi_rdata_reg[20]\ => \axi_rdata[20]_i_2_n_0\,
      \axi_rdata_reg[20]_0\ => \axi_rdata[20]_i_3_n_0\,
      \axi_rdata_reg[20]_1\ => \gen_neurons[2].u_neuron_n_20\,
      \axi_rdata_reg[21]\ => \axi_rdata[21]_i_2_n_0\,
      \axi_rdata_reg[21]_0\ => \axi_rdata[21]_i_3_n_0\,
      \axi_rdata_reg[21]_1\ => \gen_neurons[2].u_neuron_n_21\,
      \axi_rdata_reg[22]\ => \axi_rdata[22]_i_2_n_0\,
      \axi_rdata_reg[22]_0\ => \axi_rdata[22]_i_3_n_0\,
      \axi_rdata_reg[22]_1\ => \gen_neurons[2].u_neuron_n_22\,
      \axi_rdata_reg[23]\ => \axi_rdata[23]_i_2_n_0\,
      \axi_rdata_reg[23]_0\ => \axi_rdata[23]_i_3_n_0\,
      \axi_rdata_reg[23]_1\ => \gen_neurons[2].u_neuron_n_23\,
      \axi_rdata_reg[24]\ => \axi_rdata[24]_i_2_n_0\,
      \axi_rdata_reg[24]_0\ => \axi_rdata[24]_i_3_n_0\,
      \axi_rdata_reg[24]_1\ => \gen_neurons[2].u_neuron_n_24\,
      \axi_rdata_reg[25]\ => \axi_rdata[25]_i_2_n_0\,
      \axi_rdata_reg[25]_0\ => \axi_rdata[25]_i_3_n_0\,
      \axi_rdata_reg[25]_1\ => \gen_neurons[2].u_neuron_n_25\,
      \axi_rdata_reg[26]\ => \axi_rdata[26]_i_2_n_0\,
      \axi_rdata_reg[26]_0\ => \axi_rdata[26]_i_3_n_0\,
      \axi_rdata_reg[26]_1\ => \gen_neurons[2].u_neuron_n_26\,
      \axi_rdata_reg[27]\ => \axi_rdata[27]_i_2_n_0\,
      \axi_rdata_reg[27]_0\ => \axi_rdata[27]_i_3_n_0\,
      \axi_rdata_reg[27]_1\ => \gen_neurons[2].u_neuron_n_27\,
      \axi_rdata_reg[28]\ => \axi_rdata[28]_i_2_n_0\,
      \axi_rdata_reg[28]_0\ => \axi_rdata[28]_i_3_n_0\,
      \axi_rdata_reg[28]_1\ => \gen_neurons[2].u_neuron_n_28\,
      \axi_rdata_reg[29]\ => \axi_rdata[29]_i_2_n_0\,
      \axi_rdata_reg[29]_0\ => \axi_rdata[29]_i_3_n_0\,
      \axi_rdata_reg[29]_1\ => \gen_neurons[2].u_neuron_n_29\,
      \axi_rdata_reg[2]\ => \axi_rdata[2]_i_2_n_0\,
      \axi_rdata_reg[2]_0\ => \axi_rdata[2]_i_3_n_0\,
      \axi_rdata_reg[2]_1\ => \gen_neurons[2].u_neuron_n_2\,
      \axi_rdata_reg[30]\ => \axi_rdata[30]_i_2_n_0\,
      \axi_rdata_reg[30]_0\ => \axi_rdata[30]_i_3_n_0\,
      \axi_rdata_reg[30]_1\ => \gen_neurons[2].u_neuron_n_30\,
      \axi_rdata_reg[3]\ => \axi_rdata[3]_i_2_n_0\,
      \axi_rdata_reg[3]_0\ => \axi_rdata[3]_i_3_n_0\,
      \axi_rdata_reg[3]_1\ => \gen_neurons[2].u_neuron_n_3\,
      \axi_rdata_reg[4]\ => \axi_rdata[4]_i_2_n_0\,
      \axi_rdata_reg[4]_0\ => \axi_rdata[4]_i_3_n_0\,
      \axi_rdata_reg[4]_1\ => \gen_neurons[2].u_neuron_n_4\,
      \axi_rdata_reg[5]\ => \axi_rdata[5]_i_2_n_0\,
      \axi_rdata_reg[5]_0\ => \axi_rdata[5]_i_3_n_0\,
      \axi_rdata_reg[5]_1\ => \gen_neurons[2].u_neuron_n_5\,
      \axi_rdata_reg[6]\ => \axi_rdata[6]_i_2_n_0\,
      \axi_rdata_reg[6]_0\ => \axi_rdata[6]_i_3_n_0\,
      \axi_rdata_reg[6]_1\ => \gen_neurons[2].u_neuron_n_6\,
      \axi_rdata_reg[7]\ => \axi_rdata[7]_i_2_n_0\,
      \axi_rdata_reg[7]_0\ => \axi_rdata[7]_i_3_n_0\,
      \axi_rdata_reg[7]_1\ => \gen_neurons[2].u_neuron_n_7\,
      \axi_rdata_reg[8]\ => \axi_rdata[8]_i_2_n_0\,
      \axi_rdata_reg[8]_0\ => \axi_rdata[8]_i_3_n_0\,
      \axi_rdata_reg[8]_1\ => \gen_neurons[2].u_neuron_n_8\,
      \axi_rdata_reg[9]\ => \axi_rdata[9]_i_2_n_0\,
      \axi_rdata_reg[9]_0\ => \axi_rdata[9]_i_3_n_0\,
      \axi_rdata_reg[9]_1\ => \gen_neurons[2].u_neuron_n_9\,
      \loadb_reg[3]\(0) => \awaddr_lat_reg_n_0_[5]\,
      \loadb_reg[3]_0\ => \^aw_captured_reg_0\,
      npu_4n_aclk => npu_4n_aclk,
      npu_4n_araddr(3 downto 0) => npu_4n_araddr(3 downto 0),
      npu_4n_aresetn => npu_4n_aresetn,
      npu_4n_awaddr(0) => npu_4n_awaddr(3),
      npu_4n_wdata(7 downto 0) => npu_4n_wdata(31 downto 24),
      npu_4n_wstrb(0) => npu_4n_wstrb(3),
      p_0_in(2 downto 0) => p_0_in(2 downto 0),
      \p_0_in__0\ => \p_0_in__0\,
      \slv_reg3_reg[31]\(7) => \wdata_lat_reg_n_0_[31]\,
      \slv_reg3_reg[31]\(6) => \wdata_lat_reg_n_0_[30]\,
      \slv_reg3_reg[31]\(5) => \wdata_lat_reg_n_0_[29]\,
      \slv_reg3_reg[31]\(4) => \wdata_lat_reg_n_0_[28]\,
      \slv_reg3_reg[31]\(3) => \wdata_lat_reg_n_0_[27]\,
      \slv_reg3_reg[31]\(2) => \wdata_lat_reg_n_0_[26]\,
      \slv_reg3_reg[31]\(1) => \wdata_lat_reg_n_0_[25]\,
      \slv_reg3_reg[31]\(0) => \wdata_lat_reg_n_0_[24]\,
      \wdata_lat_reg[31]\(7 downto 0) => p_7_out(31 downto 24)
    );
\loadb[0]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00000047"
    )
        port map (
      I0 => \awaddr_lat_reg_n_0_[5]\,
      I1 => \^aw_captured_reg_0\,
      I2 => npu_4n_awaddr(3),
      I3 => p_0_in(1),
      I4 => p_0_in(0),
      O => \loadb[0]_i_1_n_0\
    );
\loadb[1]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"0000202A"
    )
        port map (
      I0 => p_0_in(0),
      I1 => \awaddr_lat_reg_n_0_[5]\,
      I2 => \^aw_captured_reg_0\,
      I3 => npu_4n_awaddr(3),
      I4 => p_0_in(1),
      O => \loadb[1]_i_1_n_0\
    );
\loadb[2]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00004700"
    )
        port map (
      I0 => \awaddr_lat_reg_n_0_[5]\,
      I1 => \^aw_captured_reg_0\,
      I2 => npu_4n_awaddr(3),
      I3 => p_0_in(1),
      I4 => p_0_in(0),
      O => \loadb[2]_i_1_n_0\
    );
\loadb[3]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FF7F"
    )
        port map (
      I0 => \^aw_captured\,
      I1 => npu_4n_aresetn,
      I2 => p_0_in(2),
      I3 => p_0_in(3),
      O => \loadb[3]_i_1_n_0\
    );
\loadb[3]_i_2\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"202A0000"
    )
        port map (
      I0 => p_0_in(0),
      I1 => \awaddr_lat_reg_n_0_[5]\,
      I2 => \^aw_captured_reg_0\,
      I3 => npu_4n_awaddr(3),
      I4 => p_0_in(1),
      O => \loadb[3]_i_2_n_0\
    );
\loadb_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => '1',
      D => \loadb[0]_i_1_n_0\,
      Q => loadb(0),
      R => \loadb[3]_i_1_n_0\
    );
\loadb_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => '1',
      D => \loadb[1]_i_1_n_0\,
      Q => loadb(1),
      R => \loadb[3]_i_1_n_0\
    );
\loadb_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => '1',
      D => \loadb[2]_i_1_n_0\,
      Q => loadb(2),
      R => \loadb[3]_i_1_n_0\
    );
\loadb_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => '1',
      D => \loadb[3]_i_2_n_0\,
      Q => loadb(3),
      R => \loadb[3]_i_1_n_0\
    );
\slv_reg0[15]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00020000"
    )
        port map (
      I0 => \gen_neurons[0].u_neuron_n_12\,
      I1 => p_0_in(0),
      I2 => p_0_in(1),
      I3 => p_0_in(2),
      I4 => \p_2_in__0\,
      O => \slv_reg0[15]_i_1_n_0\
    );
\slv_reg0[15]_i_3\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => wstrb_lat(1),
      I1 => \^w_captured_reg_0\,
      I2 => npu_4n_wstrb(1),
      O => \p_2_in__0\
    );
\slv_reg0[23]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00020000"
    )
        port map (
      I0 => \gen_neurons[0].u_neuron_n_12\,
      I1 => p_0_in(0),
      I2 => p_0_in(1),
      I3 => p_0_in(2),
      I4 => p_4_in,
      O => \slv_reg0[23]_i_1_n_0\
    );
\slv_reg0[23]_i_3\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => wstrb_lat(2),
      I1 => \^w_captured_reg_0\,
      I2 => npu_4n_wstrb(2),
      O => p_4_in
    );
\slv_reg0[31]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00020000"
    )
        port map (
      I0 => \gen_neurons[0].u_neuron_n_12\,
      I1 => p_0_in(0),
      I2 => p_0_in(1),
      I3 => p_0_in(2),
      I4 => p_6_in,
      O => \slv_reg0[31]_i_1_n_0\
    );
\slv_reg0[31]_i_3\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => wstrb_lat(3),
      I1 => \^w_captured_reg_0\,
      I2 => npu_4n_wstrb(3),
      O => p_6_in
    );
\slv_reg0[7]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00020000"
    )
        port map (
      I0 => \gen_neurons[0].u_neuron_n_12\,
      I1 => p_0_in(0),
      I2 => p_0_in(1),
      I3 => p_0_in(2),
      I4 => \gen_neurons[0].u_neuron_n_13\,
      O => \slv_reg0[7]_i_1_n_0\
    );
\slv_reg0_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg0[7]_i_1_n_0\,
      D => p_7_out(0),
      Q => slv_reg0(0),
      R => \p_0_in__0\
    );
\slv_reg0_reg[10]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg0[15]_i_1_n_0\,
      D => p_7_out(10),
      Q => \slv_reg0__0\(10),
      R => \p_0_in__0\
    );
\slv_reg0_reg[11]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg0[15]_i_1_n_0\,
      D => p_7_out(11),
      Q => \slv_reg0__0\(11),
      R => \p_0_in__0\
    );
\slv_reg0_reg[12]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg0[15]_i_1_n_0\,
      D => p_7_out(12),
      Q => \slv_reg0__0\(12),
      R => \p_0_in__0\
    );
\slv_reg0_reg[13]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg0[15]_i_1_n_0\,
      D => p_7_out(13),
      Q => \slv_reg0__0\(13),
      R => \p_0_in__0\
    );
\slv_reg0_reg[14]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg0[15]_i_1_n_0\,
      D => p_7_out(14),
      Q => \slv_reg0__0\(14),
      R => \p_0_in__0\
    );
\slv_reg0_reg[15]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg0[15]_i_1_n_0\,
      D => p_7_out(15),
      Q => \slv_reg0__0\(15),
      R => \p_0_in__0\
    );
\slv_reg0_reg[16]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg0[23]_i_1_n_0\,
      D => p_7_out(16),
      Q => \slv_reg0__0\(16),
      R => \p_0_in__0\
    );
\slv_reg0_reg[17]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg0[23]_i_1_n_0\,
      D => p_7_out(17),
      Q => \slv_reg0__0\(17),
      R => \p_0_in__0\
    );
\slv_reg0_reg[18]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg0[23]_i_1_n_0\,
      D => p_7_out(18),
      Q => \slv_reg0__0\(18),
      R => \p_0_in__0\
    );
\slv_reg0_reg[19]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg0[23]_i_1_n_0\,
      D => p_7_out(19),
      Q => \slv_reg0__0\(19),
      R => \p_0_in__0\
    );
\slv_reg0_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg0[7]_i_1_n_0\,
      D => p_7_out(1),
      Q => \slv_reg0__0\(1),
      R => \p_0_in__0\
    );
\slv_reg0_reg[20]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg0[23]_i_1_n_0\,
      D => p_7_out(20),
      Q => \slv_reg0__0\(20),
      R => \p_0_in__0\
    );
\slv_reg0_reg[21]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg0[23]_i_1_n_0\,
      D => p_7_out(21),
      Q => \slv_reg0__0\(21),
      R => \p_0_in__0\
    );
\slv_reg0_reg[22]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg0[23]_i_1_n_0\,
      D => p_7_out(22),
      Q => \slv_reg0__0\(22),
      R => \p_0_in__0\
    );
\slv_reg0_reg[23]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg0[23]_i_1_n_0\,
      D => p_7_out(23),
      Q => \slv_reg0__0\(23),
      R => \p_0_in__0\
    );
\slv_reg0_reg[24]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg0[31]_i_1_n_0\,
      D => p_7_out(24),
      Q => \slv_reg0__0\(24),
      R => \p_0_in__0\
    );
\slv_reg0_reg[25]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg0[31]_i_1_n_0\,
      D => p_7_out(25),
      Q => \slv_reg0__0\(25),
      R => \p_0_in__0\
    );
\slv_reg0_reg[26]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg0[31]_i_1_n_0\,
      D => p_7_out(26),
      Q => \slv_reg0__0\(26),
      R => \p_0_in__0\
    );
\slv_reg0_reg[27]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg0[31]_i_1_n_0\,
      D => p_7_out(27),
      Q => \slv_reg0__0\(27),
      R => \p_0_in__0\
    );
\slv_reg0_reg[28]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg0[31]_i_1_n_0\,
      D => p_7_out(28),
      Q => \slv_reg0__0\(28),
      R => \p_0_in__0\
    );
\slv_reg0_reg[29]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg0[31]_i_1_n_0\,
      D => p_7_out(29),
      Q => \slv_reg0__0\(29),
      R => \p_0_in__0\
    );
\slv_reg0_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg0[7]_i_1_n_0\,
      D => p_7_out(2),
      Q => \slv_reg0__0\(2),
      R => \p_0_in__0\
    );
\slv_reg0_reg[30]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg0[31]_i_1_n_0\,
      D => p_7_out(30),
      Q => \slv_reg0__0\(30),
      R => \p_0_in__0\
    );
\slv_reg0_reg[31]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg0[31]_i_1_n_0\,
      D => p_7_out(31),
      Q => \slv_reg0__0\(31),
      R => \p_0_in__0\
    );
\slv_reg0_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg0[7]_i_1_n_0\,
      D => p_7_out(3),
      Q => \slv_reg0__0\(3),
      R => \p_0_in__0\
    );
\slv_reg0_reg[4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg0[7]_i_1_n_0\,
      D => p_7_out(4),
      Q => \slv_reg0__0\(4),
      R => \p_0_in__0\
    );
\slv_reg0_reg[5]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg0[7]_i_1_n_0\,
      D => p_7_out(5),
      Q => \slv_reg0__0\(5),
      R => \p_0_in__0\
    );
\slv_reg0_reg[6]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg0[7]_i_1_n_0\,
      D => p_7_out(6),
      Q => \slv_reg0__0\(6),
      R => \p_0_in__0\
    );
\slv_reg0_reg[7]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg0[7]_i_1_n_0\,
      D => p_7_out(7),
      Q => \slv_reg0__0\(7),
      R => \p_0_in__0\
    );
\slv_reg0_reg[8]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg0[15]_i_1_n_0\,
      D => p_7_out(8),
      Q => \slv_reg0__0\(8),
      R => \p_0_in__0\
    );
\slv_reg0_reg[9]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg0[15]_i_1_n_0\,
      D => p_7_out(9),
      Q => \slv_reg0__0\(9),
      R => \p_0_in__0\
    );
\slv_reg1[15]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"10000000"
    )
        port map (
      I0 => p_0_in(2),
      I1 => p_0_in(1),
      I2 => \gen_neurons[0].u_neuron_n_12\,
      I3 => p_0_in(0),
      I4 => \p_2_in__0\,
      O => \slv_reg1[15]_i_1_n_0\
    );
\slv_reg1[23]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"10000000"
    )
        port map (
      I0 => p_0_in(2),
      I1 => p_0_in(1),
      I2 => \gen_neurons[0].u_neuron_n_12\,
      I3 => p_0_in(0),
      I4 => p_4_in,
      O => \slv_reg1[23]_i_1_n_0\
    );
\slv_reg1[31]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"10000000"
    )
        port map (
      I0 => p_0_in(2),
      I1 => p_0_in(1),
      I2 => \gen_neurons[0].u_neuron_n_12\,
      I3 => p_0_in(0),
      I4 => p_6_in,
      O => \slv_reg1[31]_i_1_n_0\
    );
\slv_reg1_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \gen_neurons[0].u_neuron_n_8\,
      D => p_7_out(0),
      Q => slv_reg1(0),
      R => \p_0_in__0\
    );
\slv_reg1_reg[10]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg1[15]_i_1_n_0\,
      D => p_7_out(10),
      Q => \slv_reg1__0\(10),
      R => \p_0_in__0\
    );
\slv_reg1_reg[11]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg1[15]_i_1_n_0\,
      D => p_7_out(11),
      Q => \slv_reg1__0\(11),
      R => \p_0_in__0\
    );
\slv_reg1_reg[12]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg1[15]_i_1_n_0\,
      D => p_7_out(12),
      Q => \slv_reg1__0\(12),
      R => \p_0_in__0\
    );
\slv_reg1_reg[13]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg1[15]_i_1_n_0\,
      D => p_7_out(13),
      Q => \slv_reg1__0\(13),
      R => \p_0_in__0\
    );
\slv_reg1_reg[14]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg1[15]_i_1_n_0\,
      D => p_7_out(14),
      Q => \slv_reg1__0\(14),
      R => \p_0_in__0\
    );
\slv_reg1_reg[15]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg1[15]_i_1_n_0\,
      D => p_7_out(15),
      Q => \slv_reg1__0\(15),
      R => \p_0_in__0\
    );
\slv_reg1_reg[16]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg1[23]_i_1_n_0\,
      D => p_7_out(16),
      Q => \slv_reg1__0\(16),
      R => \p_0_in__0\
    );
\slv_reg1_reg[17]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg1[23]_i_1_n_0\,
      D => p_7_out(17),
      Q => \slv_reg1__0\(17),
      R => \p_0_in__0\
    );
\slv_reg1_reg[18]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg1[23]_i_1_n_0\,
      D => p_7_out(18),
      Q => \slv_reg1__0\(18),
      R => \p_0_in__0\
    );
\slv_reg1_reg[19]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg1[23]_i_1_n_0\,
      D => p_7_out(19),
      Q => \slv_reg1__0\(19),
      R => \p_0_in__0\
    );
\slv_reg1_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \gen_neurons[0].u_neuron_n_8\,
      D => p_7_out(1),
      Q => slv_reg1(1),
      R => \p_0_in__0\
    );
\slv_reg1_reg[20]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg1[23]_i_1_n_0\,
      D => p_7_out(20),
      Q => \slv_reg1__0\(20),
      R => \p_0_in__0\
    );
\slv_reg1_reg[21]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg1[23]_i_1_n_0\,
      D => p_7_out(21),
      Q => \slv_reg1__0\(21),
      R => \p_0_in__0\
    );
\slv_reg1_reg[22]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg1[23]_i_1_n_0\,
      D => p_7_out(22),
      Q => \slv_reg1__0\(22),
      R => \p_0_in__0\
    );
\slv_reg1_reg[23]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg1[23]_i_1_n_0\,
      D => p_7_out(23),
      Q => \slv_reg1__0\(23),
      R => \p_0_in__0\
    );
\slv_reg1_reg[24]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg1[31]_i_1_n_0\,
      D => p_7_out(24),
      Q => \slv_reg1__0\(24),
      R => \p_0_in__0\
    );
\slv_reg1_reg[25]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg1[31]_i_1_n_0\,
      D => p_7_out(25),
      Q => \slv_reg1__0\(25),
      R => \p_0_in__0\
    );
\slv_reg1_reg[26]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg1[31]_i_1_n_0\,
      D => p_7_out(26),
      Q => \slv_reg1__0\(26),
      R => \p_0_in__0\
    );
\slv_reg1_reg[27]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg1[31]_i_1_n_0\,
      D => p_7_out(27),
      Q => \slv_reg1__0\(27),
      R => \p_0_in__0\
    );
\slv_reg1_reg[28]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg1[31]_i_1_n_0\,
      D => p_7_out(28),
      Q => \slv_reg1__0\(28),
      R => \p_0_in__0\
    );
\slv_reg1_reg[29]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg1[31]_i_1_n_0\,
      D => p_7_out(29),
      Q => \slv_reg1__0\(29),
      R => \p_0_in__0\
    );
\slv_reg1_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \gen_neurons[0].u_neuron_n_8\,
      D => p_7_out(2),
      Q => slv_reg1(2),
      R => \p_0_in__0\
    );
\slv_reg1_reg[30]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg1[31]_i_1_n_0\,
      D => p_7_out(30),
      Q => \slv_reg1__0\(30),
      R => \p_0_in__0\
    );
\slv_reg1_reg[31]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg1[31]_i_1_n_0\,
      D => p_7_out(31),
      Q => \slv_reg1__0\(31),
      R => \p_0_in__0\
    );
\slv_reg1_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \gen_neurons[0].u_neuron_n_8\,
      D => p_7_out(3),
      Q => slv_reg1(3),
      R => \p_0_in__0\
    );
\slv_reg1_reg[4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \gen_neurons[0].u_neuron_n_8\,
      D => p_7_out(4),
      Q => slv_reg1(4),
      R => \p_0_in__0\
    );
\slv_reg1_reg[5]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \gen_neurons[0].u_neuron_n_8\,
      D => p_7_out(5),
      Q => slv_reg1(5),
      R => \p_0_in__0\
    );
\slv_reg1_reg[6]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \gen_neurons[0].u_neuron_n_8\,
      D => p_7_out(6),
      Q => slv_reg1(6),
      R => \p_0_in__0\
    );
\slv_reg1_reg[7]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \gen_neurons[0].u_neuron_n_8\,
      D => p_7_out(7),
      Q => slv_reg1(7),
      R => \p_0_in__0\
    );
\slv_reg1_reg[8]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg1[15]_i_1_n_0\,
      D => p_7_out(8),
      Q => \slv_reg1__0\(8),
      R => \p_0_in__0\
    );
\slv_reg1_reg[9]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg1[15]_i_1_n_0\,
      D => p_7_out(9),
      Q => \slv_reg1__0\(9),
      R => \p_0_in__0\
    );
\slv_reg2[15]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"A808"
    )
        port map (
      I0 => \gen_neurons[3].u_neuron_n_32\,
      I1 => npu_4n_wstrb(1),
      I2 => \^w_captured_reg_0\,
      I3 => wstrb_lat(1),
      O => \slv_reg2[15]_i_1_n_0\
    );
\slv_reg2[23]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"A808"
    )
        port map (
      I0 => \gen_neurons[3].u_neuron_n_32\,
      I1 => npu_4n_wstrb(2),
      I2 => \^w_captured_reg_0\,
      I3 => wstrb_lat(2),
      O => \slv_reg2[23]_i_1_n_0\
    );
\slv_reg2[31]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"A808"
    )
        port map (
      I0 => \gen_neurons[3].u_neuron_n_32\,
      I1 => npu_4n_wstrb(3),
      I2 => \^w_captured_reg_0\,
      I3 => wstrb_lat(3),
      O => \slv_reg2[31]_i_1_n_0\
    );
\slv_reg2[7]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"A808"
    )
        port map (
      I0 => \gen_neurons[3].u_neuron_n_32\,
      I1 => npu_4n_wstrb(0),
      I2 => \^w_captured_reg_0\,
      I3 => wstrb_lat(0),
      O => \slv_reg2[7]_i_1_n_0\
    );
\slv_reg2_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg2[7]_i_1_n_0\,
      D => p_7_out(0),
      Q => slv_reg2(0),
      R => \p_0_in__0\
    );
\slv_reg2_reg[10]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg2[15]_i_1_n_0\,
      D => p_7_out(10),
      Q => slv_reg2(10),
      R => \p_0_in__0\
    );
\slv_reg2_reg[11]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg2[15]_i_1_n_0\,
      D => p_7_out(11),
      Q => slv_reg2(11),
      R => \p_0_in__0\
    );
\slv_reg2_reg[12]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg2[15]_i_1_n_0\,
      D => p_7_out(12),
      Q => slv_reg2(12),
      R => \p_0_in__0\
    );
\slv_reg2_reg[13]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg2[15]_i_1_n_0\,
      D => p_7_out(13),
      Q => slv_reg2(13),
      R => \p_0_in__0\
    );
\slv_reg2_reg[14]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg2[15]_i_1_n_0\,
      D => p_7_out(14),
      Q => slv_reg2(14),
      R => \p_0_in__0\
    );
\slv_reg2_reg[15]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg2[15]_i_1_n_0\,
      D => p_7_out(15),
      Q => slv_reg2(15),
      R => \p_0_in__0\
    );
\slv_reg2_reg[16]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg2[23]_i_1_n_0\,
      D => p_7_out(16),
      Q => slv_reg2(16),
      R => \p_0_in__0\
    );
\slv_reg2_reg[17]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg2[23]_i_1_n_0\,
      D => p_7_out(17),
      Q => slv_reg2(17),
      R => \p_0_in__0\
    );
\slv_reg2_reg[18]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg2[23]_i_1_n_0\,
      D => p_7_out(18),
      Q => slv_reg2(18),
      R => \p_0_in__0\
    );
\slv_reg2_reg[19]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg2[23]_i_1_n_0\,
      D => p_7_out(19),
      Q => slv_reg2(19),
      R => \p_0_in__0\
    );
\slv_reg2_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg2[7]_i_1_n_0\,
      D => p_7_out(1),
      Q => slv_reg2(1),
      R => \p_0_in__0\
    );
\slv_reg2_reg[20]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg2[23]_i_1_n_0\,
      D => p_7_out(20),
      Q => slv_reg2(20),
      R => \p_0_in__0\
    );
\slv_reg2_reg[21]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg2[23]_i_1_n_0\,
      D => p_7_out(21),
      Q => slv_reg2(21),
      R => \p_0_in__0\
    );
\slv_reg2_reg[22]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg2[23]_i_1_n_0\,
      D => p_7_out(22),
      Q => slv_reg2(22),
      R => \p_0_in__0\
    );
\slv_reg2_reg[23]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg2[23]_i_1_n_0\,
      D => p_7_out(23),
      Q => slv_reg2(23),
      R => \p_0_in__0\
    );
\slv_reg2_reg[24]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg2[31]_i_1_n_0\,
      D => p_7_out(24),
      Q => slv_reg2(24),
      R => \p_0_in__0\
    );
\slv_reg2_reg[25]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg2[31]_i_1_n_0\,
      D => p_7_out(25),
      Q => slv_reg2(25),
      R => \p_0_in__0\
    );
\slv_reg2_reg[26]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg2[31]_i_1_n_0\,
      D => p_7_out(26),
      Q => slv_reg2(26),
      R => \p_0_in__0\
    );
\slv_reg2_reg[27]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg2[31]_i_1_n_0\,
      D => p_7_out(27),
      Q => slv_reg2(27),
      R => \p_0_in__0\
    );
\slv_reg2_reg[28]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg2[31]_i_1_n_0\,
      D => p_7_out(28),
      Q => slv_reg2(28),
      R => \p_0_in__0\
    );
\slv_reg2_reg[29]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg2[31]_i_1_n_0\,
      D => p_7_out(29),
      Q => slv_reg2(29),
      R => \p_0_in__0\
    );
\slv_reg2_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg2[7]_i_1_n_0\,
      D => p_7_out(2),
      Q => slv_reg2(2),
      R => \p_0_in__0\
    );
\slv_reg2_reg[30]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg2[31]_i_1_n_0\,
      D => p_7_out(30),
      Q => slv_reg2(30),
      R => \p_0_in__0\
    );
\slv_reg2_reg[31]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg2[31]_i_1_n_0\,
      D => p_7_out(31),
      Q => slv_reg2(31),
      R => \p_0_in__0\
    );
\slv_reg2_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg2[7]_i_1_n_0\,
      D => p_7_out(3),
      Q => slv_reg2(3),
      R => \p_0_in__0\
    );
\slv_reg2_reg[4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg2[7]_i_1_n_0\,
      D => p_7_out(4),
      Q => slv_reg2(4),
      R => \p_0_in__0\
    );
\slv_reg2_reg[5]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg2[7]_i_1_n_0\,
      D => p_7_out(5),
      Q => slv_reg2(5),
      R => \p_0_in__0\
    );
\slv_reg2_reg[6]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg2[7]_i_1_n_0\,
      D => p_7_out(6),
      Q => slv_reg2(6),
      R => \p_0_in__0\
    );
\slv_reg2_reg[7]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg2[7]_i_1_n_0\,
      D => p_7_out(7),
      Q => slv_reg2(7),
      R => \p_0_in__0\
    );
\slv_reg2_reg[8]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg2[15]_i_1_n_0\,
      D => p_7_out(8),
      Q => slv_reg2(8),
      R => \p_0_in__0\
    );
\slv_reg2_reg[9]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg2[15]_i_1_n_0\,
      D => p_7_out(9),
      Q => slv_reg2(9),
      R => \p_0_in__0\
    );
\slv_reg3[15]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"40000000"
    )
        port map (
      I0 => p_0_in(2),
      I1 => p_0_in(1),
      I2 => \gen_neurons[0].u_neuron_n_12\,
      I3 => p_0_in(0),
      I4 => \p_2_in__0\,
      O => \slv_reg3[15]_i_1_n_0\
    );
\slv_reg3[23]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"40000000"
    )
        port map (
      I0 => p_0_in(2),
      I1 => p_0_in(1),
      I2 => \gen_neurons[0].u_neuron_n_12\,
      I3 => p_0_in(0),
      I4 => p_4_in,
      O => \slv_reg3[23]_i_1_n_0\
    );
\slv_reg3[31]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"40000000"
    )
        port map (
      I0 => p_0_in(2),
      I1 => p_0_in(1),
      I2 => \gen_neurons[0].u_neuron_n_12\,
      I3 => p_0_in(0),
      I4 => p_6_in,
      O => \slv_reg3[31]_i_1_n_0\
    );
\slv_reg3[7]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"40000000"
    )
        port map (
      I0 => p_0_in(2),
      I1 => p_0_in(1),
      I2 => \gen_neurons[0].u_neuron_n_12\,
      I3 => p_0_in(0),
      I4 => \gen_neurons[0].u_neuron_n_13\,
      O => \slv_reg3[7]_i_1_n_0\
    );
\slv_reg3_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg3[7]_i_1_n_0\,
      D => p_7_out(0),
      Q => slv_reg3(0),
      R => \p_0_in__0\
    );
\slv_reg3_reg[10]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg3[15]_i_1_n_0\,
      D => p_7_out(10),
      Q => slv_reg3(10),
      R => \p_0_in__0\
    );
\slv_reg3_reg[11]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg3[15]_i_1_n_0\,
      D => p_7_out(11),
      Q => slv_reg3(11),
      R => \p_0_in__0\
    );
\slv_reg3_reg[12]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg3[15]_i_1_n_0\,
      D => p_7_out(12),
      Q => slv_reg3(12),
      R => \p_0_in__0\
    );
\slv_reg3_reg[13]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg3[15]_i_1_n_0\,
      D => p_7_out(13),
      Q => slv_reg3(13),
      R => \p_0_in__0\
    );
\slv_reg3_reg[14]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg3[15]_i_1_n_0\,
      D => p_7_out(14),
      Q => slv_reg3(14),
      R => \p_0_in__0\
    );
\slv_reg3_reg[15]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg3[15]_i_1_n_0\,
      D => p_7_out(15),
      Q => slv_reg3(15),
      R => \p_0_in__0\
    );
\slv_reg3_reg[16]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg3[23]_i_1_n_0\,
      D => p_7_out(16),
      Q => slv_reg3(16),
      R => \p_0_in__0\
    );
\slv_reg3_reg[17]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg3[23]_i_1_n_0\,
      D => p_7_out(17),
      Q => slv_reg3(17),
      R => \p_0_in__0\
    );
\slv_reg3_reg[18]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg3[23]_i_1_n_0\,
      D => p_7_out(18),
      Q => slv_reg3(18),
      R => \p_0_in__0\
    );
\slv_reg3_reg[19]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg3[23]_i_1_n_0\,
      D => p_7_out(19),
      Q => slv_reg3(19),
      R => \p_0_in__0\
    );
\slv_reg3_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg3[7]_i_1_n_0\,
      D => p_7_out(1),
      Q => slv_reg3(1),
      R => \p_0_in__0\
    );
\slv_reg3_reg[20]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg3[23]_i_1_n_0\,
      D => p_7_out(20),
      Q => slv_reg3(20),
      R => \p_0_in__0\
    );
\slv_reg3_reg[21]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg3[23]_i_1_n_0\,
      D => p_7_out(21),
      Q => slv_reg3(21),
      R => \p_0_in__0\
    );
\slv_reg3_reg[22]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg3[23]_i_1_n_0\,
      D => p_7_out(22),
      Q => slv_reg3(22),
      R => \p_0_in__0\
    );
\slv_reg3_reg[23]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg3[23]_i_1_n_0\,
      D => p_7_out(23),
      Q => slv_reg3(23),
      R => \p_0_in__0\
    );
\slv_reg3_reg[24]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg3[31]_i_1_n_0\,
      D => p_7_out(24),
      Q => slv_reg3(24),
      R => \p_0_in__0\
    );
\slv_reg3_reg[25]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg3[31]_i_1_n_0\,
      D => p_7_out(25),
      Q => slv_reg3(25),
      R => \p_0_in__0\
    );
\slv_reg3_reg[26]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg3[31]_i_1_n_0\,
      D => p_7_out(26),
      Q => slv_reg3(26),
      R => \p_0_in__0\
    );
\slv_reg3_reg[27]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg3[31]_i_1_n_0\,
      D => p_7_out(27),
      Q => slv_reg3(27),
      R => \p_0_in__0\
    );
\slv_reg3_reg[28]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg3[31]_i_1_n_0\,
      D => p_7_out(28),
      Q => slv_reg3(28),
      R => \p_0_in__0\
    );
\slv_reg3_reg[29]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg3[31]_i_1_n_0\,
      D => p_7_out(29),
      Q => slv_reg3(29),
      R => \p_0_in__0\
    );
\slv_reg3_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg3[7]_i_1_n_0\,
      D => p_7_out(2),
      Q => slv_reg3(2),
      R => \p_0_in__0\
    );
\slv_reg3_reg[30]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg3[31]_i_1_n_0\,
      D => p_7_out(30),
      Q => slv_reg3(30),
      R => \p_0_in__0\
    );
\slv_reg3_reg[31]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg3[31]_i_1_n_0\,
      D => p_7_out(31),
      Q => slv_reg3(31),
      R => \p_0_in__0\
    );
\slv_reg3_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg3[7]_i_1_n_0\,
      D => p_7_out(3),
      Q => slv_reg3(3),
      R => \p_0_in__0\
    );
\slv_reg3_reg[4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg3[7]_i_1_n_0\,
      D => p_7_out(4),
      Q => slv_reg3(4),
      R => \p_0_in__0\
    );
\slv_reg3_reg[5]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg3[7]_i_1_n_0\,
      D => p_7_out(5),
      Q => slv_reg3(5),
      R => \p_0_in__0\
    );
\slv_reg3_reg[6]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg3[7]_i_1_n_0\,
      D => p_7_out(6),
      Q => slv_reg3(6),
      R => \p_0_in__0\
    );
\slv_reg3_reg[7]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg3[7]_i_1_n_0\,
      D => p_7_out(7),
      Q => slv_reg3(7),
      R => \p_0_in__0\
    );
\slv_reg3_reg[8]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg3[15]_i_1_n_0\,
      D => p_7_out(8),
      Q => slv_reg3(8),
      R => \p_0_in__0\
    );
\slv_reg3_reg[9]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg3[15]_i_1_n_0\,
      D => p_7_out(9),
      Q => slv_reg3(9),
      R => \p_0_in__0\
    );
\slv_reg4[15]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"001D000000000000"
    )
        port map (
      I0 => npu_4n_awaddr(1),
      I1 => \^aw_captured_reg_0\,
      I2 => \awaddr_lat_reg_n_0_[3]\,
      I3 => p_0_in(0),
      I4 => \slv_reg4[31]_i_2_n_0\,
      I5 => \p_2_in__0\,
      O => \slv_reg4[15]_i_1_n_0\
    );
\slv_reg4[23]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"001D000000000000"
    )
        port map (
      I0 => npu_4n_awaddr(1),
      I1 => \^aw_captured_reg_0\,
      I2 => \awaddr_lat_reg_n_0_[3]\,
      I3 => p_0_in(0),
      I4 => \slv_reg4[31]_i_2_n_0\,
      I5 => p_4_in,
      O => \slv_reg4[23]_i_1_n_0\
    );
\slv_reg4[31]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"001D000000000000"
    )
        port map (
      I0 => npu_4n_awaddr(1),
      I1 => \^aw_captured_reg_0\,
      I2 => \awaddr_lat_reg_n_0_[3]\,
      I3 => p_0_in(0),
      I4 => \slv_reg4[31]_i_2_n_0\,
      I5 => p_6_in,
      O => \slv_reg4[31]_i_1_n_0\
    );
\slv_reg4[31]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"5050300000003000"
    )
        port map (
      I0 => \awaddr_lat_reg_n_0_[5]\,
      I1 => npu_4n_awaddr(3),
      I2 => \^aw_captured\,
      I3 => npu_4n_awaddr(2),
      I4 => \^aw_captured_reg_0\,
      I5 => \awaddr_lat_reg_n_0_[4]\,
      O => \slv_reg4[31]_i_2_n_0\
    );
\slv_reg4[7]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"001D000000000000"
    )
        port map (
      I0 => npu_4n_awaddr(1),
      I1 => \^aw_captured_reg_0\,
      I2 => \awaddr_lat_reg_n_0_[3]\,
      I3 => p_0_in(0),
      I4 => \slv_reg4[31]_i_2_n_0\,
      I5 => \gen_neurons[0].u_neuron_n_13\,
      O => \slv_reg4[7]_i_1_n_0\
    );
\slv_reg4_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg4[7]_i_1_n_0\,
      D => p_7_out(0),
      Q => slv_reg4(0),
      R => \p_0_in__0\
    );
\slv_reg4_reg[10]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg4[15]_i_1_n_0\,
      D => p_7_out(10),
      Q => slv_reg4(10),
      R => \p_0_in__0\
    );
\slv_reg4_reg[11]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg4[15]_i_1_n_0\,
      D => p_7_out(11),
      Q => slv_reg4(11),
      R => \p_0_in__0\
    );
\slv_reg4_reg[12]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg4[15]_i_1_n_0\,
      D => p_7_out(12),
      Q => slv_reg4(12),
      R => \p_0_in__0\
    );
\slv_reg4_reg[13]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg4[15]_i_1_n_0\,
      D => p_7_out(13),
      Q => slv_reg4(13),
      R => \p_0_in__0\
    );
\slv_reg4_reg[14]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg4[15]_i_1_n_0\,
      D => p_7_out(14),
      Q => slv_reg4(14),
      R => \p_0_in__0\
    );
\slv_reg4_reg[15]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg4[15]_i_1_n_0\,
      D => p_7_out(15),
      Q => slv_reg4(15),
      R => \p_0_in__0\
    );
\slv_reg4_reg[16]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg4[23]_i_1_n_0\,
      D => p_7_out(16),
      Q => slv_reg4(16),
      R => \p_0_in__0\
    );
\slv_reg4_reg[17]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg4[23]_i_1_n_0\,
      D => p_7_out(17),
      Q => slv_reg4(17),
      R => \p_0_in__0\
    );
\slv_reg4_reg[18]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg4[23]_i_1_n_0\,
      D => p_7_out(18),
      Q => slv_reg4(18),
      R => \p_0_in__0\
    );
\slv_reg4_reg[19]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg4[23]_i_1_n_0\,
      D => p_7_out(19),
      Q => slv_reg4(19),
      R => \p_0_in__0\
    );
\slv_reg4_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg4[7]_i_1_n_0\,
      D => p_7_out(1),
      Q => slv_reg4(1),
      R => \p_0_in__0\
    );
\slv_reg4_reg[20]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg4[23]_i_1_n_0\,
      D => p_7_out(20),
      Q => slv_reg4(20),
      R => \p_0_in__0\
    );
\slv_reg4_reg[21]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg4[23]_i_1_n_0\,
      D => p_7_out(21),
      Q => slv_reg4(21),
      R => \p_0_in__0\
    );
\slv_reg4_reg[22]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg4[23]_i_1_n_0\,
      D => p_7_out(22),
      Q => slv_reg4(22),
      R => \p_0_in__0\
    );
\slv_reg4_reg[23]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg4[23]_i_1_n_0\,
      D => p_7_out(23),
      Q => slv_reg4(23),
      R => \p_0_in__0\
    );
\slv_reg4_reg[24]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg4[31]_i_1_n_0\,
      D => p_7_out(24),
      Q => slv_reg4(24),
      R => \p_0_in__0\
    );
\slv_reg4_reg[25]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg4[31]_i_1_n_0\,
      D => p_7_out(25),
      Q => slv_reg4(25),
      R => \p_0_in__0\
    );
\slv_reg4_reg[26]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg4[31]_i_1_n_0\,
      D => p_7_out(26),
      Q => slv_reg4(26),
      R => \p_0_in__0\
    );
\slv_reg4_reg[27]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg4[31]_i_1_n_0\,
      D => p_7_out(27),
      Q => slv_reg4(27),
      R => \p_0_in__0\
    );
\slv_reg4_reg[28]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg4[31]_i_1_n_0\,
      D => p_7_out(28),
      Q => slv_reg4(28),
      R => \p_0_in__0\
    );
\slv_reg4_reg[29]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg4[31]_i_1_n_0\,
      D => p_7_out(29),
      Q => slv_reg4(29),
      R => \p_0_in__0\
    );
\slv_reg4_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg4[7]_i_1_n_0\,
      D => p_7_out(2),
      Q => slv_reg4(2),
      R => \p_0_in__0\
    );
\slv_reg4_reg[30]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg4[31]_i_1_n_0\,
      D => p_7_out(30),
      Q => slv_reg4(30),
      R => \p_0_in__0\
    );
\slv_reg4_reg[31]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg4[31]_i_1_n_0\,
      D => p_7_out(31),
      Q => slv_reg4(31),
      R => \p_0_in__0\
    );
\slv_reg4_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg4[7]_i_1_n_0\,
      D => p_7_out(3),
      Q => slv_reg4(3),
      R => \p_0_in__0\
    );
\slv_reg4_reg[4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg4[7]_i_1_n_0\,
      D => p_7_out(4),
      Q => slv_reg4(4),
      R => \p_0_in__0\
    );
\slv_reg4_reg[5]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg4[7]_i_1_n_0\,
      D => p_7_out(5),
      Q => slv_reg4(5),
      R => \p_0_in__0\
    );
\slv_reg4_reg[6]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg4[7]_i_1_n_0\,
      D => p_7_out(6),
      Q => slv_reg4(6),
      R => \p_0_in__0\
    );
\slv_reg4_reg[7]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg4[7]_i_1_n_0\,
      D => p_7_out(7),
      Q => slv_reg4(7),
      R => \p_0_in__0\
    );
\slv_reg4_reg[8]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg4[15]_i_1_n_0\,
      D => p_7_out(8),
      Q => slv_reg4(8),
      R => \p_0_in__0\
    );
\slv_reg4_reg[9]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg4[15]_i_1_n_0\,
      D => p_7_out(9),
      Q => slv_reg4(9),
      R => \p_0_in__0\
    );
\slv_reg5[15]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00800000"
    )
        port map (
      I0 => \gen_neurons[0].u_neuron_n_12\,
      I1 => p_0_in(2),
      I2 => p_0_in(0),
      I3 => p_0_in(1),
      I4 => \p_2_in__0\,
      O => \slv_reg5[15]_i_1_n_0\
    );
\slv_reg5[23]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00800000"
    )
        port map (
      I0 => \gen_neurons[0].u_neuron_n_12\,
      I1 => p_0_in(2),
      I2 => p_0_in(0),
      I3 => p_0_in(1),
      I4 => p_4_in,
      O => \slv_reg5[23]_i_1_n_0\
    );
\slv_reg5[31]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00800000"
    )
        port map (
      I0 => \gen_neurons[0].u_neuron_n_12\,
      I1 => p_0_in(2),
      I2 => p_0_in(0),
      I3 => p_0_in(1),
      I4 => p_6_in,
      O => \slv_reg5[31]_i_1_n_0\
    );
\slv_reg5[7]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00800000"
    )
        port map (
      I0 => \gen_neurons[0].u_neuron_n_12\,
      I1 => p_0_in(2),
      I2 => p_0_in(0),
      I3 => p_0_in(1),
      I4 => \gen_neurons[0].u_neuron_n_13\,
      O => \slv_reg5[7]_i_1_n_0\
    );
\slv_reg5_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg5[7]_i_1_n_0\,
      D => p_7_out(0),
      Q => slv_reg5(0),
      R => \p_0_in__0\
    );
\slv_reg5_reg[10]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg5[15]_i_1_n_0\,
      D => p_7_out(10),
      Q => slv_reg5(10),
      R => \p_0_in__0\
    );
\slv_reg5_reg[11]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg5[15]_i_1_n_0\,
      D => p_7_out(11),
      Q => slv_reg5(11),
      R => \p_0_in__0\
    );
\slv_reg5_reg[12]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg5[15]_i_1_n_0\,
      D => p_7_out(12),
      Q => slv_reg5(12),
      R => \p_0_in__0\
    );
\slv_reg5_reg[13]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg5[15]_i_1_n_0\,
      D => p_7_out(13),
      Q => slv_reg5(13),
      R => \p_0_in__0\
    );
\slv_reg5_reg[14]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg5[15]_i_1_n_0\,
      D => p_7_out(14),
      Q => slv_reg5(14),
      R => \p_0_in__0\
    );
\slv_reg5_reg[15]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg5[15]_i_1_n_0\,
      D => p_7_out(15),
      Q => slv_reg5(15),
      R => \p_0_in__0\
    );
\slv_reg5_reg[16]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg5[23]_i_1_n_0\,
      D => p_7_out(16),
      Q => slv_reg5(16),
      R => \p_0_in__0\
    );
\slv_reg5_reg[17]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg5[23]_i_1_n_0\,
      D => p_7_out(17),
      Q => slv_reg5(17),
      R => \p_0_in__0\
    );
\slv_reg5_reg[18]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg5[23]_i_1_n_0\,
      D => p_7_out(18),
      Q => slv_reg5(18),
      R => \p_0_in__0\
    );
\slv_reg5_reg[19]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg5[23]_i_1_n_0\,
      D => p_7_out(19),
      Q => slv_reg5(19),
      R => \p_0_in__0\
    );
\slv_reg5_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg5[7]_i_1_n_0\,
      D => p_7_out(1),
      Q => slv_reg5(1),
      R => \p_0_in__0\
    );
\slv_reg5_reg[20]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg5[23]_i_1_n_0\,
      D => p_7_out(20),
      Q => slv_reg5(20),
      R => \p_0_in__0\
    );
\slv_reg5_reg[21]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg5[23]_i_1_n_0\,
      D => p_7_out(21),
      Q => slv_reg5(21),
      R => \p_0_in__0\
    );
\slv_reg5_reg[22]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg5[23]_i_1_n_0\,
      D => p_7_out(22),
      Q => slv_reg5(22),
      R => \p_0_in__0\
    );
\slv_reg5_reg[23]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg5[23]_i_1_n_0\,
      D => p_7_out(23),
      Q => slv_reg5(23),
      R => \p_0_in__0\
    );
\slv_reg5_reg[24]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg5[31]_i_1_n_0\,
      D => p_7_out(24),
      Q => slv_reg5(24),
      R => \p_0_in__0\
    );
\slv_reg5_reg[25]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg5[31]_i_1_n_0\,
      D => p_7_out(25),
      Q => slv_reg5(25),
      R => \p_0_in__0\
    );
\slv_reg5_reg[26]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg5[31]_i_1_n_0\,
      D => p_7_out(26),
      Q => slv_reg5(26),
      R => \p_0_in__0\
    );
\slv_reg5_reg[27]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg5[31]_i_1_n_0\,
      D => p_7_out(27),
      Q => slv_reg5(27),
      R => \p_0_in__0\
    );
\slv_reg5_reg[28]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg5[31]_i_1_n_0\,
      D => p_7_out(28),
      Q => slv_reg5(28),
      R => \p_0_in__0\
    );
\slv_reg5_reg[29]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg5[31]_i_1_n_0\,
      D => p_7_out(29),
      Q => slv_reg5(29),
      R => \p_0_in__0\
    );
\slv_reg5_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg5[7]_i_1_n_0\,
      D => p_7_out(2),
      Q => slv_reg5(2),
      R => \p_0_in__0\
    );
\slv_reg5_reg[30]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg5[31]_i_1_n_0\,
      D => p_7_out(30),
      Q => slv_reg5(30),
      R => \p_0_in__0\
    );
\slv_reg5_reg[31]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg5[31]_i_1_n_0\,
      D => p_7_out(31),
      Q => slv_reg5(31),
      R => \p_0_in__0\
    );
\slv_reg5_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg5[7]_i_1_n_0\,
      D => p_7_out(3),
      Q => slv_reg5(3),
      R => \p_0_in__0\
    );
\slv_reg5_reg[4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg5[7]_i_1_n_0\,
      D => p_7_out(4),
      Q => slv_reg5(4),
      R => \p_0_in__0\
    );
\slv_reg5_reg[5]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg5[7]_i_1_n_0\,
      D => p_7_out(5),
      Q => slv_reg5(5),
      R => \p_0_in__0\
    );
\slv_reg5_reg[6]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg5[7]_i_1_n_0\,
      D => p_7_out(6),
      Q => slv_reg5(6),
      R => \p_0_in__0\
    );
\slv_reg5_reg[7]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg5[7]_i_1_n_0\,
      D => p_7_out(7),
      Q => slv_reg5(7),
      R => \p_0_in__0\
    );
\slv_reg5_reg[8]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg5[15]_i_1_n_0\,
      D => p_7_out(8),
      Q => slv_reg5(8),
      R => \p_0_in__0\
    );
\slv_reg5_reg[9]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg5[15]_i_1_n_0\,
      D => p_7_out(9),
      Q => slv_reg5(9),
      R => \p_0_in__0\
    );
\slv_reg6[15]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"4040400000004000"
    )
        port map (
      I0 => \slv_reg6[31]_i_2_n_0\,
      I1 => \gen_neurons[0].u_neuron_n_12\,
      I2 => p_0_in(2),
      I3 => npu_4n_wstrb(1),
      I4 => \^w_captured_reg_0\,
      I5 => wstrb_lat(1),
      O => \slv_reg6[15]_i_1_n_0\
    );
\slv_reg6[23]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"4040400000004000"
    )
        port map (
      I0 => \slv_reg6[31]_i_2_n_0\,
      I1 => \gen_neurons[0].u_neuron_n_12\,
      I2 => p_0_in(2),
      I3 => npu_4n_wstrb(2),
      I4 => \^w_captured_reg_0\,
      I5 => wstrb_lat(2),
      O => \slv_reg6[23]_i_1_n_0\
    );
\slv_reg6[31]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"4040400000004000"
    )
        port map (
      I0 => \slv_reg6[31]_i_2_n_0\,
      I1 => \gen_neurons[0].u_neuron_n_12\,
      I2 => p_0_in(2),
      I3 => npu_4n_wstrb(3),
      I4 => \^w_captured_reg_0\,
      I5 => wstrb_lat(3),
      O => \slv_reg6[31]_i_1_n_0\
    );
\slv_reg6[31]_i_2\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"CCAFFFAF"
    )
        port map (
      I0 => npu_4n_awaddr(0),
      I1 => \awaddr_lat_reg_n_0_[2]\,
      I2 => npu_4n_awaddr(1),
      I3 => \^aw_captured_reg_0\,
      I4 => \awaddr_lat_reg_n_0_[3]\,
      O => \slv_reg6[31]_i_2_n_0\
    );
\slv_reg6[7]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"4040400000004000"
    )
        port map (
      I0 => \slv_reg6[31]_i_2_n_0\,
      I1 => \gen_neurons[0].u_neuron_n_12\,
      I2 => p_0_in(2),
      I3 => npu_4n_wstrb(0),
      I4 => \^w_captured_reg_0\,
      I5 => wstrb_lat(0),
      O => \slv_reg6[7]_i_1_n_0\
    );
\slv_reg6_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg6[7]_i_1_n_0\,
      D => p_7_out(0),
      Q => slv_reg6(0),
      R => \p_0_in__0\
    );
\slv_reg6_reg[10]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg6[15]_i_1_n_0\,
      D => p_7_out(10),
      Q => slv_reg6(10),
      R => \p_0_in__0\
    );
\slv_reg6_reg[11]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg6[15]_i_1_n_0\,
      D => p_7_out(11),
      Q => slv_reg6(11),
      R => \p_0_in__0\
    );
\slv_reg6_reg[12]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg6[15]_i_1_n_0\,
      D => p_7_out(12),
      Q => slv_reg6(12),
      R => \p_0_in__0\
    );
\slv_reg6_reg[13]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg6[15]_i_1_n_0\,
      D => p_7_out(13),
      Q => slv_reg6(13),
      R => \p_0_in__0\
    );
\slv_reg6_reg[14]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg6[15]_i_1_n_0\,
      D => p_7_out(14),
      Q => slv_reg6(14),
      R => \p_0_in__0\
    );
\slv_reg6_reg[15]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg6[15]_i_1_n_0\,
      D => p_7_out(15),
      Q => slv_reg6(15),
      R => \p_0_in__0\
    );
\slv_reg6_reg[16]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg6[23]_i_1_n_0\,
      D => p_7_out(16),
      Q => slv_reg6(16),
      R => \p_0_in__0\
    );
\slv_reg6_reg[17]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg6[23]_i_1_n_0\,
      D => p_7_out(17),
      Q => slv_reg6(17),
      R => \p_0_in__0\
    );
\slv_reg6_reg[18]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg6[23]_i_1_n_0\,
      D => p_7_out(18),
      Q => slv_reg6(18),
      R => \p_0_in__0\
    );
\slv_reg6_reg[19]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg6[23]_i_1_n_0\,
      D => p_7_out(19),
      Q => slv_reg6(19),
      R => \p_0_in__0\
    );
\slv_reg6_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg6[7]_i_1_n_0\,
      D => p_7_out(1),
      Q => slv_reg6(1),
      R => \p_0_in__0\
    );
\slv_reg6_reg[20]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg6[23]_i_1_n_0\,
      D => p_7_out(20),
      Q => slv_reg6(20),
      R => \p_0_in__0\
    );
\slv_reg6_reg[21]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg6[23]_i_1_n_0\,
      D => p_7_out(21),
      Q => slv_reg6(21),
      R => \p_0_in__0\
    );
\slv_reg6_reg[22]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg6[23]_i_1_n_0\,
      D => p_7_out(22),
      Q => slv_reg6(22),
      R => \p_0_in__0\
    );
\slv_reg6_reg[23]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg6[23]_i_1_n_0\,
      D => p_7_out(23),
      Q => slv_reg6(23),
      R => \p_0_in__0\
    );
\slv_reg6_reg[24]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg6[31]_i_1_n_0\,
      D => p_7_out(24),
      Q => slv_reg6(24),
      R => \p_0_in__0\
    );
\slv_reg6_reg[25]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg6[31]_i_1_n_0\,
      D => p_7_out(25),
      Q => slv_reg6(25),
      R => \p_0_in__0\
    );
\slv_reg6_reg[26]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg6[31]_i_1_n_0\,
      D => p_7_out(26),
      Q => slv_reg6(26),
      R => \p_0_in__0\
    );
\slv_reg6_reg[27]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg6[31]_i_1_n_0\,
      D => p_7_out(27),
      Q => slv_reg6(27),
      R => \p_0_in__0\
    );
\slv_reg6_reg[28]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg6[31]_i_1_n_0\,
      D => p_7_out(28),
      Q => slv_reg6(28),
      R => \p_0_in__0\
    );
\slv_reg6_reg[29]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg6[31]_i_1_n_0\,
      D => p_7_out(29),
      Q => slv_reg6(29),
      R => \p_0_in__0\
    );
\slv_reg6_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg6[7]_i_1_n_0\,
      D => p_7_out(2),
      Q => slv_reg6(2),
      R => \p_0_in__0\
    );
\slv_reg6_reg[30]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg6[31]_i_1_n_0\,
      D => p_7_out(30),
      Q => slv_reg6(30),
      R => \p_0_in__0\
    );
\slv_reg6_reg[31]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg6[31]_i_1_n_0\,
      D => p_7_out(31),
      Q => slv_reg6(31),
      R => \p_0_in__0\
    );
\slv_reg6_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg6[7]_i_1_n_0\,
      D => p_7_out(3),
      Q => slv_reg6(3),
      R => \p_0_in__0\
    );
\slv_reg6_reg[4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg6[7]_i_1_n_0\,
      D => p_7_out(4),
      Q => slv_reg6(4),
      R => \p_0_in__0\
    );
\slv_reg6_reg[5]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg6[7]_i_1_n_0\,
      D => p_7_out(5),
      Q => slv_reg6(5),
      R => \p_0_in__0\
    );
\slv_reg6_reg[6]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg6[7]_i_1_n_0\,
      D => p_7_out(6),
      Q => slv_reg6(6),
      R => \p_0_in__0\
    );
\slv_reg6_reg[7]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg6[7]_i_1_n_0\,
      D => p_7_out(7),
      Q => slv_reg6(7),
      R => \p_0_in__0\
    );
\slv_reg6_reg[8]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg6[15]_i_1_n_0\,
      D => p_7_out(8),
      Q => slv_reg6(8),
      R => \p_0_in__0\
    );
\slv_reg6_reg[9]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg6[15]_i_1_n_0\,
      D => p_7_out(9),
      Q => slv_reg6(9),
      R => \p_0_in__0\
    );
\slv_reg7[15]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"E200000000000000"
    )
        port map (
      I0 => npu_4n_awaddr(1),
      I1 => \^aw_captured_reg_0\,
      I2 => \awaddr_lat_reg_n_0_[3]\,
      I3 => p_0_in(0),
      I4 => \slv_reg4[31]_i_2_n_0\,
      I5 => \p_2_in__0\,
      O => \slv_reg7[15]_i_1_n_0\
    );
\slv_reg7[23]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"E200000000000000"
    )
        port map (
      I0 => npu_4n_awaddr(1),
      I1 => \^aw_captured_reg_0\,
      I2 => \awaddr_lat_reg_n_0_[3]\,
      I3 => p_0_in(0),
      I4 => \slv_reg4[31]_i_2_n_0\,
      I5 => p_4_in,
      O => \slv_reg7[23]_i_1_n_0\
    );
\slv_reg7[31]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"E200000000000000"
    )
        port map (
      I0 => npu_4n_awaddr(1),
      I1 => \^aw_captured_reg_0\,
      I2 => \awaddr_lat_reg_n_0_[3]\,
      I3 => p_0_in(0),
      I4 => \slv_reg4[31]_i_2_n_0\,
      I5 => p_6_in,
      O => \slv_reg7[31]_i_1_n_0\
    );
\slv_reg7[7]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"E200000000000000"
    )
        port map (
      I0 => npu_4n_awaddr(1),
      I1 => \^aw_captured_reg_0\,
      I2 => \awaddr_lat_reg_n_0_[3]\,
      I3 => p_0_in(0),
      I4 => \slv_reg4[31]_i_2_n_0\,
      I5 => \gen_neurons[0].u_neuron_n_13\,
      O => \slv_reg7[7]_i_1_n_0\
    );
\slv_reg7_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg7[7]_i_1_n_0\,
      D => p_7_out(0),
      Q => slv_reg7(0),
      R => \p_0_in__0\
    );
\slv_reg7_reg[10]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg7[15]_i_1_n_0\,
      D => p_7_out(10),
      Q => slv_reg7(10),
      R => \p_0_in__0\
    );
\slv_reg7_reg[11]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg7[15]_i_1_n_0\,
      D => p_7_out(11),
      Q => slv_reg7(11),
      R => \p_0_in__0\
    );
\slv_reg7_reg[12]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg7[15]_i_1_n_0\,
      D => p_7_out(12),
      Q => slv_reg7(12),
      R => \p_0_in__0\
    );
\slv_reg7_reg[13]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg7[15]_i_1_n_0\,
      D => p_7_out(13),
      Q => slv_reg7(13),
      R => \p_0_in__0\
    );
\slv_reg7_reg[14]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg7[15]_i_1_n_0\,
      D => p_7_out(14),
      Q => slv_reg7(14),
      R => \p_0_in__0\
    );
\slv_reg7_reg[15]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg7[15]_i_1_n_0\,
      D => p_7_out(15),
      Q => slv_reg7(15),
      R => \p_0_in__0\
    );
\slv_reg7_reg[16]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg7[23]_i_1_n_0\,
      D => p_7_out(16),
      Q => slv_reg7(16),
      R => \p_0_in__0\
    );
\slv_reg7_reg[17]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg7[23]_i_1_n_0\,
      D => p_7_out(17),
      Q => slv_reg7(17),
      R => \p_0_in__0\
    );
\slv_reg7_reg[18]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg7[23]_i_1_n_0\,
      D => p_7_out(18),
      Q => slv_reg7(18),
      R => \p_0_in__0\
    );
\slv_reg7_reg[19]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg7[23]_i_1_n_0\,
      D => p_7_out(19),
      Q => slv_reg7(19),
      R => \p_0_in__0\
    );
\slv_reg7_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg7[7]_i_1_n_0\,
      D => p_7_out(1),
      Q => slv_reg7(1),
      R => \p_0_in__0\
    );
\slv_reg7_reg[20]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg7[23]_i_1_n_0\,
      D => p_7_out(20),
      Q => slv_reg7(20),
      R => \p_0_in__0\
    );
\slv_reg7_reg[21]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg7[23]_i_1_n_0\,
      D => p_7_out(21),
      Q => slv_reg7(21),
      R => \p_0_in__0\
    );
\slv_reg7_reg[22]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg7[23]_i_1_n_0\,
      D => p_7_out(22),
      Q => slv_reg7(22),
      R => \p_0_in__0\
    );
\slv_reg7_reg[23]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg7[23]_i_1_n_0\,
      D => p_7_out(23),
      Q => slv_reg7(23),
      R => \p_0_in__0\
    );
\slv_reg7_reg[24]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg7[31]_i_1_n_0\,
      D => p_7_out(24),
      Q => slv_reg7(24),
      R => \p_0_in__0\
    );
\slv_reg7_reg[25]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg7[31]_i_1_n_0\,
      D => p_7_out(25),
      Q => slv_reg7(25),
      R => \p_0_in__0\
    );
\slv_reg7_reg[26]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg7[31]_i_1_n_0\,
      D => p_7_out(26),
      Q => slv_reg7(26),
      R => \p_0_in__0\
    );
\slv_reg7_reg[27]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg7[31]_i_1_n_0\,
      D => p_7_out(27),
      Q => slv_reg7(27),
      R => \p_0_in__0\
    );
\slv_reg7_reg[28]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg7[31]_i_1_n_0\,
      D => p_7_out(28),
      Q => slv_reg7(28),
      R => \p_0_in__0\
    );
\slv_reg7_reg[29]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg7[31]_i_1_n_0\,
      D => p_7_out(29),
      Q => slv_reg7(29),
      R => \p_0_in__0\
    );
\slv_reg7_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg7[7]_i_1_n_0\,
      D => p_7_out(2),
      Q => slv_reg7(2),
      R => \p_0_in__0\
    );
\slv_reg7_reg[30]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg7[31]_i_1_n_0\,
      D => p_7_out(30),
      Q => slv_reg7(30),
      R => \p_0_in__0\
    );
\slv_reg7_reg[31]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg7[31]_i_1_n_0\,
      D => p_7_out(31),
      Q => slv_reg7(31),
      R => \p_0_in__0\
    );
\slv_reg7_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg7[7]_i_1_n_0\,
      D => p_7_out(3),
      Q => slv_reg7(3),
      R => \p_0_in__0\
    );
\slv_reg7_reg[4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg7[7]_i_1_n_0\,
      D => p_7_out(4),
      Q => slv_reg7(4),
      R => \p_0_in__0\
    );
\slv_reg7_reg[5]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg7[7]_i_1_n_0\,
      D => p_7_out(5),
      Q => slv_reg7(5),
      R => \p_0_in__0\
    );
\slv_reg7_reg[6]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg7[7]_i_1_n_0\,
      D => p_7_out(6),
      Q => slv_reg7(6),
      R => \p_0_in__0\
    );
\slv_reg7_reg[7]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg7[7]_i_1_n_0\,
      D => p_7_out(7),
      Q => slv_reg7(7),
      R => \p_0_in__0\
    );
\slv_reg7_reg[8]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg7[15]_i_1_n_0\,
      D => p_7_out(8),
      Q => slv_reg7(8),
      R => \p_0_in__0\
    );
\slv_reg7_reg[9]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => \slv_reg7[15]_i_1_n_0\,
      D => p_7_out(9),
      Q => slv_reg7(9),
      R => \p_0_in__0\
    );
w_captured_reg: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => '1',
      D => w_captured_reg_1,
      Q => \^w_captured_reg_0\,
      R => '0'
    );
\wdata_lat_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => wdata_lat(0),
      D => npu_4n_wdata(0),
      Q => \wdata_lat_reg_n_0_[0]\,
      R => \p_0_in__0\
    );
\wdata_lat_reg[10]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => wdata_lat(0),
      D => npu_4n_wdata(10),
      Q => \wdata_lat_reg_n_0_[10]\,
      R => \p_0_in__0\
    );
\wdata_lat_reg[11]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => wdata_lat(0),
      D => npu_4n_wdata(11),
      Q => \wdata_lat_reg_n_0_[11]\,
      R => \p_0_in__0\
    );
\wdata_lat_reg[12]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => wdata_lat(0),
      D => npu_4n_wdata(12),
      Q => \wdata_lat_reg_n_0_[12]\,
      R => \p_0_in__0\
    );
\wdata_lat_reg[13]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => wdata_lat(0),
      D => npu_4n_wdata(13),
      Q => \wdata_lat_reg_n_0_[13]\,
      R => \p_0_in__0\
    );
\wdata_lat_reg[14]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => wdata_lat(0),
      D => npu_4n_wdata(14),
      Q => \wdata_lat_reg_n_0_[14]\,
      R => \p_0_in__0\
    );
\wdata_lat_reg[15]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => wdata_lat(0),
      D => npu_4n_wdata(15),
      Q => \wdata_lat_reg_n_0_[15]\,
      R => \p_0_in__0\
    );
\wdata_lat_reg[16]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => wdata_lat(0),
      D => npu_4n_wdata(16),
      Q => \wdata_lat_reg_n_0_[16]\,
      R => \p_0_in__0\
    );
\wdata_lat_reg[17]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => wdata_lat(0),
      D => npu_4n_wdata(17),
      Q => \wdata_lat_reg_n_0_[17]\,
      R => \p_0_in__0\
    );
\wdata_lat_reg[18]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => wdata_lat(0),
      D => npu_4n_wdata(18),
      Q => \wdata_lat_reg_n_0_[18]\,
      R => \p_0_in__0\
    );
\wdata_lat_reg[19]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => wdata_lat(0),
      D => npu_4n_wdata(19),
      Q => \wdata_lat_reg_n_0_[19]\,
      R => \p_0_in__0\
    );
\wdata_lat_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => wdata_lat(0),
      D => npu_4n_wdata(1),
      Q => \wdata_lat_reg_n_0_[1]\,
      R => \p_0_in__0\
    );
\wdata_lat_reg[20]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => wdata_lat(0),
      D => npu_4n_wdata(20),
      Q => \wdata_lat_reg_n_0_[20]\,
      R => \p_0_in__0\
    );
\wdata_lat_reg[21]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => wdata_lat(0),
      D => npu_4n_wdata(21),
      Q => \wdata_lat_reg_n_0_[21]\,
      R => \p_0_in__0\
    );
\wdata_lat_reg[22]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => wdata_lat(0),
      D => npu_4n_wdata(22),
      Q => \wdata_lat_reg_n_0_[22]\,
      R => \p_0_in__0\
    );
\wdata_lat_reg[23]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => wdata_lat(0),
      D => npu_4n_wdata(23),
      Q => \wdata_lat_reg_n_0_[23]\,
      R => \p_0_in__0\
    );
\wdata_lat_reg[24]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => wdata_lat(0),
      D => npu_4n_wdata(24),
      Q => \wdata_lat_reg_n_0_[24]\,
      R => \p_0_in__0\
    );
\wdata_lat_reg[25]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => wdata_lat(0),
      D => npu_4n_wdata(25),
      Q => \wdata_lat_reg_n_0_[25]\,
      R => \p_0_in__0\
    );
\wdata_lat_reg[26]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => wdata_lat(0),
      D => npu_4n_wdata(26),
      Q => \wdata_lat_reg_n_0_[26]\,
      R => \p_0_in__0\
    );
\wdata_lat_reg[27]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => wdata_lat(0),
      D => npu_4n_wdata(27),
      Q => \wdata_lat_reg_n_0_[27]\,
      R => \p_0_in__0\
    );
\wdata_lat_reg[28]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => wdata_lat(0),
      D => npu_4n_wdata(28),
      Q => \wdata_lat_reg_n_0_[28]\,
      R => \p_0_in__0\
    );
\wdata_lat_reg[29]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => wdata_lat(0),
      D => npu_4n_wdata(29),
      Q => \wdata_lat_reg_n_0_[29]\,
      R => \p_0_in__0\
    );
\wdata_lat_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => wdata_lat(0),
      D => npu_4n_wdata(2),
      Q => \wdata_lat_reg_n_0_[2]\,
      R => \p_0_in__0\
    );
\wdata_lat_reg[30]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => wdata_lat(0),
      D => npu_4n_wdata(30),
      Q => \wdata_lat_reg_n_0_[30]\,
      R => \p_0_in__0\
    );
\wdata_lat_reg[31]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => wdata_lat(0),
      D => npu_4n_wdata(31),
      Q => \wdata_lat_reg_n_0_[31]\,
      R => \p_0_in__0\
    );
\wdata_lat_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => wdata_lat(0),
      D => npu_4n_wdata(3),
      Q => \wdata_lat_reg_n_0_[3]\,
      R => \p_0_in__0\
    );
\wdata_lat_reg[4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => wdata_lat(0),
      D => npu_4n_wdata(4),
      Q => \wdata_lat_reg_n_0_[4]\,
      R => \p_0_in__0\
    );
\wdata_lat_reg[5]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => wdata_lat(0),
      D => npu_4n_wdata(5),
      Q => \wdata_lat_reg_n_0_[5]\,
      R => \p_0_in__0\
    );
\wdata_lat_reg[6]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => wdata_lat(0),
      D => npu_4n_wdata(6),
      Q => \wdata_lat_reg_n_0_[6]\,
      R => \p_0_in__0\
    );
\wdata_lat_reg[7]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => wdata_lat(0),
      D => npu_4n_wdata(7),
      Q => \wdata_lat_reg_n_0_[7]\,
      R => \p_0_in__0\
    );
\wdata_lat_reg[8]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => wdata_lat(0),
      D => npu_4n_wdata(8),
      Q => \wdata_lat_reg_n_0_[8]\,
      R => \p_0_in__0\
    );
\wdata_lat_reg[9]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => wdata_lat(0),
      D => npu_4n_wdata(9),
      Q => \wdata_lat_reg_n_0_[9]\,
      R => \p_0_in__0\
    );
wr_in_prog_reg: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => '1',
      D => wr_in_prog_reg_0,
      Q => \^wr_in_prog\,
      R => '0'
    );
\wr_wait_cnt[0]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"8888808888888888"
    )
        port map (
      I0 => \wr_wait_cnt_reg[0]_2\,
      I1 => npu_4n_aresetn,
      I2 => p_0_in(0),
      I3 => p_0_in(1),
      I4 => loadb214_in,
      I5 => \^aw_captured\,
      O => \wr_wait_cnt[0]_i_1_n_0\
    );
\wr_wait_cnt[0]_i_3\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFFACCFA"
    )
        port map (
      I0 => npu_4n_awaddr(2),
      I1 => \awaddr_lat_reg_n_0_[4]\,
      I2 => npu_4n_awaddr(3),
      I3 => \^aw_captured_reg_0\,
      I4 => \awaddr_lat_reg_n_0_[5]\,
      O => loadb214_in
    );
\wr_wait_cnt[0]_i_4\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0F000FFF01000111"
    )
        port map (
      I0 => p_0_in(1),
      I1 => p_0_in(0),
      I2 => \awaddr_lat_reg_n_0_[5]\,
      I3 => \^aw_captured_reg_0\,
      I4 => npu_4n_awaddr(3),
      I5 => p_0_in(2),
      O => wr_wait_cnt(0)
    );
\wr_wait_cnt[1]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"8888888800000F00"
    )
        port map (
      I0 => \^wr_wait_cnt_reg[0]_0\,
      I1 => \^wr_wait_cnt_reg[1]_0\,
      I2 => p_0_in(0),
      I3 => p_0_in(1),
      I4 => loadb214_in,
      I5 => \^wr_in_prog\,
      O => \wr_wait_cnt_reg[0]_1\
    );
\wr_wait_cnt_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => '1',
      D => \wr_wait_cnt[0]_i_1_n_0\,
      Q => \^wr_wait_cnt_reg[0]_0\,
      R => '0'
    );
\wr_wait_cnt_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => '1',
      D => \wr_wait_cnt_reg[1]_1\,
      Q => \^wr_wait_cnt_reg[1]_0\,
      R => '0'
    );
\wstrb_lat[3]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0040"
    )
        port map (
      I0 => \^wr_in_prog\,
      I1 => npu_4n_wvalid,
      I2 => \^axi_wready_reg_0\,
      I3 => loadb120_out,
      O => wdata_lat(0)
    );
\wstrb_lat_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => wdata_lat(0),
      D => npu_4n_wstrb(0),
      Q => wstrb_lat(0),
      R => \p_0_in__0\
    );
\wstrb_lat_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => wdata_lat(0),
      D => npu_4n_wstrb(1),
      Q => wstrb_lat(1),
      R => \p_0_in__0\
    );
\wstrb_lat_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => wdata_lat(0),
      D => npu_4n_wstrb(2),
      Q => wstrb_lat(2),
      R => \p_0_in__0\
    );
\wstrb_lat_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => npu_4n_aclk,
      CE => wdata_lat(0),
      D => npu_4n_wstrb(3),
      Q => wstrb_lat(3),
      R => \p_0_in__0\
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity NPU_Block_Design_npu_4n_0_0_npu_4n is
  port (
    npu_4n_rdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    axi_bvalid_reg : out STD_LOGIC;
    axi_rvalid_reg : out STD_LOGIC;
    axi_arready_reg : out STD_LOGIC;
    axi_wready_reg : out STD_LOGIC;
    axi_awready_reg : out STD_LOGIC;
    npu_4n_aresetn : in STD_LOGIC;
    npu_4n_aclk : in STD_LOGIC;
    npu_4n_awaddr : in STD_LOGIC_VECTOR ( 3 downto 0 );
    npu_4n_wstrb : in STD_LOGIC_VECTOR ( 3 downto 0 );
    npu_4n_wdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    npu_4n_araddr : in STD_LOGIC_VECTOR ( 3 downto 0 );
    npu_4n_bready : in STD_LOGIC;
    npu_4n_rready : in STD_LOGIC;
    npu_4n_arvalid : in STD_LOGIC;
    npu_4n_wvalid : in STD_LOGIC;
    npu_4n_awvalid : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of NPU_Block_Design_npu_4n_0_0_npu_4n : entity is "npu_4n";
end NPU_Block_Design_npu_4n_0_0_npu_4n;

architecture STRUCTURE of NPU_Block_Design_npu_4n_0_0_npu_4n is
  signal aw_captured : STD_LOGIC;
  signal aw_captured_i_1_n_0 : STD_LOGIC;
  signal \^axi_arready_reg\ : STD_LOGIC;
  signal \^axi_awready_reg\ : STD_LOGIC;
  signal \^axi_bvalid_reg\ : STD_LOGIC;
  signal axi_rvalid_i_1_n_0 : STD_LOGIC;
  signal \^axi_rvalid_reg\ : STD_LOGIC;
  signal \^axi_wready_reg\ : STD_LOGIC;
  signal npu_4n_slave_lite_v1_0_npu_4n_inst_n_1 : STD_LOGIC;
  signal npu_4n_slave_lite_v1_0_npu_4n_inst_n_3 : STD_LOGIC;
  signal npu_4n_slave_lite_v1_0_npu_4n_inst_n_44 : STD_LOGIC;
  signal npu_4n_slave_lite_v1_0_npu_4n_inst_n_5 : STD_LOGIC;
  signal npu_4n_slave_lite_v1_0_npu_4n_inst_n_6 : STD_LOGIC;
  signal w_captured_i_1_n_0 : STD_LOGIC;
  signal wr_in_prog : STD_LOGIC;
  signal wr_in_prog_i_1_n_0 : STD_LOGIC;
  signal wr_wait_cnt : STD_LOGIC_VECTOR ( 0 to 0 );
  signal \wr_wait_cnt[0]_i_2_n_0\ : STD_LOGIC;
  signal \wr_wait_cnt[1]_i_1_n_0\ : STD_LOGIC;
begin
  axi_arready_reg <= \^axi_arready_reg\;
  axi_awready_reg <= \^axi_awready_reg\;
  axi_bvalid_reg <= \^axi_bvalid_reg\;
  axi_rvalid_reg <= \^axi_rvalid_reg\;
  axi_wready_reg <= \^axi_wready_reg\;
aw_captured_i_1: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00000000AAEA0000"
    )
        port map (
      I0 => npu_4n_slave_lite_v1_0_npu_4n_inst_n_3,
      I1 => \^axi_awready_reg\,
      I2 => npu_4n_awvalid,
      I3 => wr_in_prog,
      I4 => npu_4n_aresetn,
      I5 => aw_captured,
      O => aw_captured_i_1_n_0
    );
axi_rvalid_i_1: unisim.vcomponents.LUT5
    generic map(
      INIT => X"08F80000"
    )
        port map (
      I0 => \^axi_arready_reg\,
      I1 => npu_4n_arvalid,
      I2 => \^axi_rvalid_reg\,
      I3 => npu_4n_rready,
      I4 => npu_4n_aresetn,
      O => axi_rvalid_i_1_n_0
    );
npu_4n_slave_lite_v1_0_npu_4n_inst: entity work.NPU_Block_Design_npu_4n_0_0_npu_4n_slave_lite_v1_0_npu_4n
     port map (
      aw_captured => aw_captured,
      aw_captured_reg_0 => npu_4n_slave_lite_v1_0_npu_4n_inst_n_3,
      aw_captured_reg_1 => aw_captured_i_1_n_0,
      axi_arready_reg_0 => \^axi_arready_reg\,
      axi_awready_reg_0 => \^axi_awready_reg\,
      axi_bvalid_reg_0 => \^axi_bvalid_reg\,
      axi_rvalid_reg_0 => \^axi_rvalid_reg\,
      axi_rvalid_reg_1 => axi_rvalid_i_1_n_0,
      axi_wready_reg_0 => \^axi_wready_reg\,
      npu_4n_aclk => npu_4n_aclk,
      npu_4n_araddr(3 downto 0) => npu_4n_araddr(3 downto 0),
      npu_4n_aresetn => npu_4n_aresetn,
      npu_4n_arvalid => npu_4n_arvalid,
      npu_4n_awaddr(3 downto 0) => npu_4n_awaddr(3 downto 0),
      npu_4n_awvalid => npu_4n_awvalid,
      npu_4n_bready => npu_4n_bready,
      npu_4n_rdata(31 downto 0) => npu_4n_rdata(31 downto 0),
      npu_4n_rready => npu_4n_rready,
      npu_4n_wdata(31 downto 0) => npu_4n_wdata(31 downto 0),
      npu_4n_wstrb(3 downto 0) => npu_4n_wstrb(3 downto 0),
      npu_4n_wvalid => npu_4n_wvalid,
      w_captured_reg_0 => npu_4n_slave_lite_v1_0_npu_4n_inst_n_1,
      w_captured_reg_1 => w_captured_i_1_n_0,
      wr_in_prog => wr_in_prog,
      wr_in_prog_reg_0 => wr_in_prog_i_1_n_0,
      wr_wait_cnt(0) => wr_wait_cnt(0),
      \wr_wait_cnt_reg[0]_0\ => npu_4n_slave_lite_v1_0_npu_4n_inst_n_6,
      \wr_wait_cnt_reg[0]_1\ => npu_4n_slave_lite_v1_0_npu_4n_inst_n_44,
      \wr_wait_cnt_reg[0]_2\ => \wr_wait_cnt[0]_i_2_n_0\,
      \wr_wait_cnt_reg[1]_0\ => npu_4n_slave_lite_v1_0_npu_4n_inst_n_5,
      \wr_wait_cnt_reg[1]_1\ => \wr_wait_cnt[1]_i_1_n_0\
    );
w_captured_i_1: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00000000AAEA0000"
    )
        port map (
      I0 => npu_4n_slave_lite_v1_0_npu_4n_inst_n_1,
      I1 => \^axi_wready_reg\,
      I2 => npu_4n_wvalid,
      I3 => wr_in_prog,
      I4 => npu_4n_aresetn,
      I5 => aw_captured,
      O => w_captured_i_1_n_0
    );
wr_in_prog_i_1: unisim.vcomponents.LUT5
    generic map(
      INIT => X"BFAA0000"
    )
        port map (
      I0 => aw_captured,
      I1 => npu_4n_bready,
      I2 => \^axi_bvalid_reg\,
      I3 => wr_in_prog,
      I4 => npu_4n_aresetn,
      O => wr_in_prog_i_1_n_0
    );
\wr_wait_cnt[0]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00CCF0FFAACC0A00"
    )
        port map (
      I0 => npu_4n_slave_lite_v1_0_npu_4n_inst_n_5,
      I1 => wr_wait_cnt(0),
      I2 => \^axi_bvalid_reg\,
      I3 => wr_in_prog,
      I4 => aw_captured,
      I5 => npu_4n_slave_lite_v1_0_npu_4n_inst_n_6,
      O => \wr_wait_cnt[0]_i_2_n_0\
    );
\wr_wait_cnt[1]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"EEFE220200000000"
    )
        port map (
      I0 => npu_4n_slave_lite_v1_0_npu_4n_inst_n_5,
      I1 => aw_captured,
      I2 => wr_in_prog,
      I3 => \^axi_bvalid_reg\,
      I4 => npu_4n_slave_lite_v1_0_npu_4n_inst_n_44,
      I5 => npu_4n_aresetn,
      O => \wr_wait_cnt[1]_i_1_n_0\
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity NPU_Block_Design_npu_4n_0_0 is
  port (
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
  attribute NotValidForBitStream : boolean;
  attribute NotValidForBitStream of NPU_Block_Design_npu_4n_0_0 : entity is true;
  attribute CHECK_LICENSE_TYPE : string;
  attribute CHECK_LICENSE_TYPE of NPU_Block_Design_npu_4n_0_0 : entity is "NPU_Block_Design_npu_4n_0_0,npu_4n,{}";
  attribute downgradeipidentifiedwarnings : string;
  attribute downgradeipidentifiedwarnings of NPU_Block_Design_npu_4n_0_0 : entity is "yes";
  attribute x_core_info : string;
  attribute x_core_info of NPU_Block_Design_npu_4n_0_0 : entity is "npu_4n,Vivado 2025.2";
end NPU_Block_Design_npu_4n_0_0;

architecture STRUCTURE of NPU_Block_Design_npu_4n_0_0 is
  signal \<const0>\ : STD_LOGIC;
  attribute x_interface_info : string;
  attribute x_interface_info of npu_4n_aclk : signal is "xilinx.com:signal:clock:1.0 npu_4n_CLK CLK";
  attribute x_interface_mode : string;
  attribute x_interface_mode of npu_4n_aclk : signal is "slave npu_4n_CLK";
  attribute x_interface_parameter : string;
  attribute x_interface_parameter of npu_4n_aclk : signal is "XIL_INTERFACENAME npu_4n_CLK, ASSOCIATED_BUSIF npu_4n, ASSOCIATED_RESET npu_4n_aresetn, FREQ_HZ 1e+08, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN NPU_Block_Design_processing_system7_0_0_FCLK_CLK0, INSERT_VIP 0";
  attribute x_interface_info of npu_4n_aresetn : signal is "xilinx.com:signal:reset:1.0 npu_4n_RST RST";
  attribute x_interface_mode of npu_4n_aresetn : signal is "slave npu_4n_RST";
  attribute x_interface_parameter of npu_4n_aresetn : signal is "XIL_INTERFACENAME npu_4n_RST, POLARITY ACTIVE_LOW, INSERT_VIP 0";
  attribute x_interface_info of npu_4n_arready : signal is "xilinx.com:interface:aximm:1.0 npu_4n ARREADY";
  attribute x_interface_info of npu_4n_arvalid : signal is "xilinx.com:interface:aximm:1.0 npu_4n ARVALID";
  attribute x_interface_info of npu_4n_awready : signal is "xilinx.com:interface:aximm:1.0 npu_4n AWREADY";
  attribute x_interface_info of npu_4n_awvalid : signal is "xilinx.com:interface:aximm:1.0 npu_4n AWVALID";
  attribute x_interface_info of npu_4n_bready : signal is "xilinx.com:interface:aximm:1.0 npu_4n BREADY";
  attribute x_interface_info of npu_4n_bvalid : signal is "xilinx.com:interface:aximm:1.0 npu_4n BVALID";
  attribute x_interface_info of npu_4n_rready : signal is "xilinx.com:interface:aximm:1.0 npu_4n RREADY";
  attribute x_interface_info of npu_4n_rvalid : signal is "xilinx.com:interface:aximm:1.0 npu_4n RVALID";
  attribute x_interface_info of npu_4n_wready : signal is "xilinx.com:interface:aximm:1.0 npu_4n WREADY";
  attribute x_interface_info of npu_4n_wvalid : signal is "xilinx.com:interface:aximm:1.0 npu_4n WVALID";
  attribute x_interface_info of npu_4n_araddr : signal is "xilinx.com:interface:aximm:1.0 npu_4n ARADDR";
  attribute x_interface_info of npu_4n_arprot : signal is "xilinx.com:interface:aximm:1.0 npu_4n ARPROT";
  attribute x_interface_info of npu_4n_awaddr : signal is "xilinx.com:interface:aximm:1.0 npu_4n AWADDR";
  attribute x_interface_mode of npu_4n_awaddr : signal is "slave npu_4n";
  attribute x_interface_parameter of npu_4n_awaddr : signal is "XIL_INTERFACENAME npu_4n, WIZ_DATA_WIDTH 32, WIZ_NUM_REG 12, SUPPORTS_NARROW_BURST 0, DATA_WIDTH 32, PROTOCOL AXI4LITE, FREQ_HZ 1e+08, ID_WIDTH 0, ADDR_WIDTH 6, AWUSER_WIDTH 0, ARUSER_WIDTH 0, WUSER_WIDTH 0, RUSER_WIDTH 0, BUSER_WIDTH 0, READ_WRITE_MODE READ_WRITE, HAS_BURST 0, HAS_LOCK 0, HAS_PROT 1, HAS_CACHE 0, HAS_QOS 0, HAS_REGION 0, HAS_WSTRB 1, HAS_BRESP 1, HAS_RRESP 1, NUM_READ_OUTSTANDING 8, NUM_WRITE_OUTSTANDING 8, MAX_BURST_LENGTH 1, PHASE 0.0, CLK_DOMAIN NPU_Block_Design_processing_system7_0_0_FCLK_CLK0, NUM_READ_THREADS 1, NUM_WRITE_THREADS 1, RUSER_BITS_PER_BYTE 0, WUSER_BITS_PER_BYTE 0, INSERT_VIP 0";
  attribute x_interface_info of npu_4n_awprot : signal is "xilinx.com:interface:aximm:1.0 npu_4n AWPROT";
  attribute x_interface_info of npu_4n_bresp : signal is "xilinx.com:interface:aximm:1.0 npu_4n BRESP";
  attribute x_interface_info of npu_4n_rdata : signal is "xilinx.com:interface:aximm:1.0 npu_4n RDATA";
  attribute x_interface_info of npu_4n_rresp : signal is "xilinx.com:interface:aximm:1.0 npu_4n RRESP";
  attribute x_interface_info of npu_4n_wdata : signal is "xilinx.com:interface:aximm:1.0 npu_4n WDATA";
  attribute x_interface_info of npu_4n_wstrb : signal is "xilinx.com:interface:aximm:1.0 npu_4n WSTRB";
begin
  npu_4n_bresp(1) <= \<const0>\;
  npu_4n_bresp(0) <= \<const0>\;
  npu_4n_rresp(1) <= \<const0>\;
  npu_4n_rresp(0) <= \<const0>\;
GND: unisim.vcomponents.GND
     port map (
      G => \<const0>\
    );
U0: entity work.NPU_Block_Design_npu_4n_0_0_npu_4n
     port map (
      axi_arready_reg => npu_4n_arready,
      axi_awready_reg => npu_4n_awready,
      axi_bvalid_reg => npu_4n_bvalid,
      axi_rvalid_reg => npu_4n_rvalid,
      axi_wready_reg => npu_4n_wready,
      npu_4n_aclk => npu_4n_aclk,
      npu_4n_araddr(3 downto 0) => npu_4n_araddr(5 downto 2),
      npu_4n_aresetn => npu_4n_aresetn,
      npu_4n_arvalid => npu_4n_arvalid,
      npu_4n_awaddr(3 downto 0) => npu_4n_awaddr(5 downto 2),
      npu_4n_awvalid => npu_4n_awvalid,
      npu_4n_bready => npu_4n_bready,
      npu_4n_rdata(31 downto 0) => npu_4n_rdata(31 downto 0),
      npu_4n_rready => npu_4n_rready,
      npu_4n_wdata(31 downto 0) => npu_4n_wdata(31 downto 0),
      npu_4n_wstrb(3 downto 0) => npu_4n_wstrb(3 downto 0),
      npu_4n_wvalid => npu_4n_wvalid
    );
end STRUCTURE;
