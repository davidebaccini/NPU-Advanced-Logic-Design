library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity npu_4n is
	generic (
		-- Users to add parameters here

		-- User parameters ends
		-- Do not modify the parameters beyond this line


		-- Parameters of Axi Slave Bus Interface npu_4n
		C_npu_4n_DATA_WIDTH	: integer	:= 32;
		C_npu_4n_ADDR_WIDTH	: integer	:= 6
	);
	port (
		-- Users to add ports here

		-- User ports ends
		-- Do not modify the ports beyond this line


		-- Ports of Axi Slave Bus Interface npu_4n
		npu_4n_aclk	: in std_logic;
		npu_4n_aresetn	: in std_logic;
		npu_4n_awaddr	: in std_logic_vector(C_npu_4n_ADDR_WIDTH-1 downto 0);
		npu_4n_awprot	: in std_logic_vector(2 downto 0);
		npu_4n_awvalid	: in std_logic;
		npu_4n_awready	: out std_logic;
		npu_4n_wdata	: in std_logic_vector(C_npu_4n_DATA_WIDTH-1 downto 0);
		npu_4n_wstrb	: in std_logic_vector((C_npu_4n_DATA_WIDTH/8)-1 downto 0);
		npu_4n_wvalid	: in std_logic;
		npu_4n_wready	: out std_logic;
		npu_4n_bresp	: out std_logic_vector(1 downto 0);
		npu_4n_bvalid	: out std_logic;
		npu_4n_bready	: in std_logic;
		npu_4n_araddr	: in std_logic_vector(C_npu_4n_ADDR_WIDTH-1 downto 0);
		npu_4n_arprot	: in std_logic_vector(2 downto 0);
		npu_4n_arvalid	: in std_logic;
		npu_4n_arready	: out std_logic;
		npu_4n_rdata	: out std_logic_vector(C_npu_4n_DATA_WIDTH-1 downto 0);
		npu_4n_rresp	: out std_logic_vector(1 downto 0);
		npu_4n_rvalid	: out std_logic;
		npu_4n_rready	: in std_logic
	);
end npu_4n;

architecture arch_imp of npu_4n is

	-- component declaration
	component npu_4n_slave_lite_v1_0_npu_4n is
		generic (
		C_S_AXI_DATA_WIDTH	: integer	:= 32;
		C_S_AXI_ADDR_WIDTH	: integer	:= 6
		);
		port (
		S_AXI_ACLK	: in std_logic;
		S_AXI_ARESETN	: in std_logic;
		S_AXI_AWADDR	: in std_logic_vector(C_S_AXI_ADDR_WIDTH-1 downto 0);
		S_AXI_AWPROT	: in std_logic_vector(2 downto 0);
		S_AXI_AWVALID	: in std_logic;
		S_AXI_AWREADY	: out std_logic;
		S_AXI_WDATA	: in std_logic_vector(C_S_AXI_DATA_WIDTH-1 downto 0);
		S_AXI_WSTRB	: in std_logic_vector((C_S_AXI_DATA_WIDTH/8)-1 downto 0);
		S_AXI_WVALID	: in std_logic;
		S_AXI_WREADY	: out std_logic;
		S_AXI_BRESP	: out std_logic_vector(1 downto 0);
		S_AXI_BVALID	: out std_logic;
		S_AXI_BREADY	: in std_logic;
		S_AXI_ARADDR	: in std_logic_vector(C_S_AXI_ADDR_WIDTH-1 downto 0);
		S_AXI_ARPROT	: in std_logic_vector(2 downto 0);
		S_AXI_ARVALID	: in std_logic;
		S_AXI_ARREADY	: out std_logic;
		S_AXI_RDATA	: out std_logic_vector(C_S_AXI_DATA_WIDTH-1 downto 0);
		S_AXI_RRESP	: out std_logic_vector(1 downto 0);
		S_AXI_RVALID	: out std_logic;
		S_AXI_RREADY	: in std_logic
		);
	end component npu_4n_slave_lite_v1_0_npu_4n;

begin

-- Instantiation of Axi Bus Interface npu_4n
npu_4n_slave_lite_v1_0_npu_4n_inst : npu_4n_slave_lite_v1_0_npu_4n
	generic map (
		C_S_AXI_DATA_WIDTH	=> C_npu_4n_DATA_WIDTH,
		C_S_AXI_ADDR_WIDTH	=> C_npu_4n_ADDR_WIDTH
	)
	port map (
		S_AXI_ACLK	=> npu_4n_aclk,
		S_AXI_ARESETN	=> npu_4n_aresetn,
		S_AXI_AWADDR	=> npu_4n_awaddr,
		S_AXI_AWPROT	=> npu_4n_awprot,
		S_AXI_AWVALID	=> npu_4n_awvalid,
		S_AXI_AWREADY	=> npu_4n_awready,
		S_AXI_WDATA	=> npu_4n_wdata,
		S_AXI_WSTRB	=> npu_4n_wstrb,
		S_AXI_WVALID	=> npu_4n_wvalid,
		S_AXI_WREADY	=> npu_4n_wready,
		S_AXI_BRESP	=> npu_4n_bresp,
		S_AXI_BVALID	=> npu_4n_bvalid,
		S_AXI_BREADY	=> npu_4n_bready,
		S_AXI_ARADDR	=> npu_4n_araddr,
		S_AXI_ARPROT	=> npu_4n_arprot,
		S_AXI_ARVALID	=> npu_4n_arvalid,
		S_AXI_ARREADY	=> npu_4n_arready,
		S_AXI_RDATA	=> npu_4n_rdata,
		S_AXI_RRESP	=> npu_4n_rresp,
		S_AXI_RVALID	=> npu_4n_rvalid,
		S_AXI_RREADY	=> npu_4n_rready
	);

	-- Add user logic here

	-- User logic ends

end arch_imp;
