library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity npu_4n_slave_lite_v1_0_npu_4n is
	generic (
		-- Users to add parameters here

		-- User parameters ends
		-- Do not modify the parameters beyond this line

		-- Width of S_AXI data bus
		C_S_AXI_DATA_WIDTH	: integer	:= 32;
		-- Width of S_AXI address bus
		C_S_AXI_ADDR_WIDTH	: integer	:= 6
	);
	port (
		-- Users to add ports here

		-- User ports ends
		-- Do not modify the ports beyond this line

		-- Global Clock Signal
		S_AXI_ACLK	: in std_logic;
		-- Global Reset Signal. This Signal is Active LOW
		S_AXI_ARESETN	: in std_logic;
		-- Write address (issued by master, accepted by Slave)
		S_AXI_AWADDR	: in std_logic_vector(C_S_AXI_ADDR_WIDTH-1 downto 0);
		-- Write channel Protection type.
		S_AXI_AWPROT	: in std_logic_vector(2 downto 0);
		-- Write address valid.
		S_AXI_AWVALID	: in std_logic;
		-- Write address ready.
		S_AXI_AWREADY	: out std_logic;
		-- Write data (issued by master, accepted by Slave)
		S_AXI_WDATA	: in std_logic_vector(C_S_AXI_DATA_WIDTH-1 downto 0);
		-- Write strobes.
		S_AXI_WSTRB	: in std_logic_vector((C_S_AXI_DATA_WIDTH/8)-1 downto 0);
		-- Write valid.
		S_AXI_WVALID	: in std_logic;
		-- Write ready.
		S_AXI_WREADY	: out std_logic;
		-- Write response.
		S_AXI_BRESP	: out std_logic_vector(1 downto 0);
		-- Write response valid.
		S_AXI_BVALID	: out std_logic;
		-- Response ready.
		S_AXI_BREADY	: in std_logic;
		-- Read address (issued by master, accepted by Slave)
		S_AXI_ARADDR	: in std_logic_vector(C_S_AXI_ADDR_WIDTH-1 downto 0);
		-- Protection type.
		S_AXI_ARPROT	: in std_logic_vector(2 downto 0);
		-- Read address valid.
		S_AXI_ARVALID	: in std_logic;
		-- Read address ready.
		S_AXI_ARREADY	: out std_logic;
		-- Read data (issued by slave)
		S_AXI_RDATA	: out std_logic_vector(C_S_AXI_DATA_WIDTH-1 downto 0);
		-- Read response.
		S_AXI_RRESP	: out std_logic_vector(1 downto 0);
		-- Read valid.
		S_AXI_RVALID	: out std_logic;
		-- Read ready.
		S_AXI_RREADY	: in std_logic
	);
end npu_4n_slave_lite_v1_0_npu_4n;

architecture arch_imp of npu_4n_slave_lite_v1_0_npu_4n is

	-- AXI4-Lite registered handshake signals
	signal axi_awready : std_logic := '0';
	signal axi_wready  : std_logic := '0';
	signal axi_bresp   : std_logic_vector(1 downto 0) := (others => '0');
	signal axi_bvalid  : std_logic := '0';
	signal axi_arready : std_logic := '0';
	signal axi_rdata   : std_logic_vector(C_S_AXI_DATA_WIDTH-1 downto 0) := (others => '0');
	signal axi_rresp   : std_logic_vector(1 downto 0) := (others => '0');
	signal axi_rvalid  : std_logic := '0';

	-- Independent AW/W capture registers for deadlock-free AXI4-Lite compliance
	signal aw_captured : std_logic := '0';
	signal w_captured  : std_logic := '0';
	signal awaddr_lat  : std_logic_vector(C_S_AXI_ADDR_WIDTH-1 downto 0) := (others => '0');
	signal wdata_lat   : std_logic_vector(C_S_AXI_DATA_WIDTH-1 downto 0) := (others => '0');
	signal wstrb_lat   : std_logic_vector((C_S_AXI_DATA_WIDTH/8)-1 downto 0) := (others => '0');
	signal wr_in_prog  : std_logic := '0';
	signal wr_wait_cnt : unsigned(1 downto 0) := (others => '0');

	-- Local parameter for addressing 32 bit / 64 bit C_S_AXI_DATA_WIDTH
	constant ADDR_LSB          : integer := (C_S_AXI_DATA_WIDTH/32) + 1;
	constant OPT_MEM_ADDR_BITS : integer := 3;

	-- Writable Slave Registers 0..7 (8..11 are read-only result registers res(0..3))
	signal slv_reg0 : std_logic_vector(C_S_AXI_DATA_WIDTH-1 downto 0) := (others => '0');
	signal slv_reg1 : std_logic_vector(C_S_AXI_DATA_WIDTH-1 downto 0) := (others => '0');
	signal slv_reg2 : std_logic_vector(C_S_AXI_DATA_WIDTH-1 downto 0) := (others => '0');
	signal slv_reg3 : std_logic_vector(C_S_AXI_DATA_WIDTH-1 downto 0) := (others => '0');
	signal slv_reg4 : std_logic_vector(C_S_AXI_DATA_WIDTH-1 downto 0) := (others => '0');
	signal slv_reg5 : std_logic_vector(C_S_AXI_DATA_WIDTH-1 downto 0) := (others => '0');
	signal slv_reg6 : std_logic_vector(C_S_AXI_DATA_WIDTH-1 downto 0) := (others => '0');
	signal slv_reg7 : std_logic_vector(C_S_AXI_DATA_WIDTH-1 downto 0) := (others => '0');

	signal loadb : std_logic_vector(3 downto 0) := (others => '0');
	signal w_eff : std_logic_vector(31 downto 0) := (others => '0');
	type res_arr_t is array (0 to 3) of std_logic_vector(31 downto 0);
	signal res   : res_arr_t;
	type bias_arr_t is array (0 to 3) of std_logic_vector(31 downto 0);
	signal bias  : bias_arr_t;

begin
	-- I/O Connections assignments
	S_AXI_AWREADY <= axi_awready;
	S_AXI_WREADY  <= axi_wready;
	S_AXI_BRESP   <= axi_bresp;
	S_AXI_BVALID  <= axi_bvalid;
	S_AXI_ARREADY <= axi_arready;
	S_AXI_RDATA   <= axi_rdata;
	S_AXI_RRESP   <= axi_rresp;
	S_AXI_RVALID  <= axi_rvalid;

	-- AXI4-Lite Write Channel (ARM IHI 0022E compliant):
	-- 1. Independently accepts AW and W in any order (AW-first, W-first, or simultaneous)
	--    with zero wait states when both are presented together.
	-- 2. Commits the register write and 1-cycle MAC/bias strobes on the exact edge
	--    where both AW and W handshakes have completed.
	-- 3. Asserts BVALID strictly AFTER both AW and W handshakes complete (and after
	--    the DSP MAC pipeline settles on WPACK/BIAS/CTRL writes so subsequent reads
	--    of RES0..3 never observe stale data).
	process (S_AXI_ACLK)
		variable v_aw_hs   : boolean;
		variable v_w_hs    : boolean;
		variable v_awaddr  : std_logic_vector(C_S_AXI_ADDR_WIDTH-1 downto 0);
		variable v_wdata   : std_logic_vector(C_S_AXI_DATA_WIDTH-1 downto 0);
		variable v_wstrb   : std_logic_vector((C_S_AXI_DATA_WIDTH/8)-1 downto 0);
		variable v_reg_sel : std_logic_vector(OPT_MEM_ADDR_BITS downto 0);
		variable v_idx     : integer range 0 to 15;
	begin
		if rising_edge(S_AXI_ACLK) then
			-- Default one-cycle pulses deasserted every clock
			loadb <= (others => '0');
			w_eff <= (others => '0');

			if S_AXI_ARESETN = '0' then
				axi_awready <= '0';
				axi_wready  <= '0';
				aw_captured <= '0';
				w_captured  <= '0';
				awaddr_lat  <= (others => '0');
				wdata_lat   <= (others => '0');
				wstrb_lat   <= (others => '0');
				wr_in_prog  <= '0';
				wr_wait_cnt <= (others => '0');
				axi_bvalid  <= '0';
				axi_bresp   <= (others => '0');
				slv_reg0    <= (others => '0');
				slv_reg1    <= (others => '0');
				slv_reg2    <= (others => '0');
				slv_reg3    <= (others => '0');
				slv_reg4    <= (others => '0');
				slv_reg5    <= (others => '0');
				slv_reg6    <= (others => '0');
				slv_reg7    <= (others => '0');
			else
				v_aw_hs := (S_AXI_AWVALID = '1' and axi_awready = '1');
				v_w_hs  := (S_AXI_WVALID  = '1' and axi_wready  = '1');

				if wr_in_prog = '0' then
					if (aw_captured = '1' or v_aw_hs) and (w_captured = '1' or v_w_hs) then
						-- Both AW and W handshakes are now complete: commit write
						if aw_captured = '1' then
							v_awaddr := awaddr_lat;
						else
							v_awaddr := S_AXI_AWADDR;
						end if;

						if w_captured = '1' then
							v_wdata := wdata_lat;
							v_wstrb := wstrb_lat;
						else
							v_wdata := S_AXI_WDATA;
							v_wstrb := S_AXI_WSTRB;
						end if;

						v_reg_sel := v_awaddr(ADDR_LSB + OPT_MEM_ADDR_BITS downto ADDR_LSB);
						v_idx     := to_integer(unsigned(v_reg_sel));

						case v_reg_sel is
							when b"0000" =>
								for byte_index in 0 to (C_S_AXI_DATA_WIDTH/8-1) loop
									if v_wstrb(byte_index) = '1' then
										slv_reg0(byte_index*8+7 downto byte_index*8) <= v_wdata(byte_index*8+7 downto byte_index*8);
									end if;
								end loop;
							when b"0001" =>
								for byte_index in 0 to (C_S_AXI_DATA_WIDTH/8-1) loop
									if v_wstrb(byte_index) = '1' then
										slv_reg1(byte_index*8+7 downto byte_index*8) <= v_wdata(byte_index*8+7 downto byte_index*8);
									end if;
								end loop;
							when b"0010" =>
								for byte_index in 0 to (C_S_AXI_DATA_WIDTH/8-1) loop
									if v_wstrb(byte_index) = '1' then
										slv_reg2(byte_index*8+7 downto byte_index*8) <= v_wdata(byte_index*8+7 downto byte_index*8);
									end if;
								end loop;
							when b"0011" =>
								for byte_index in 0 to (C_S_AXI_DATA_WIDTH/8-1) loop
									if v_wstrb(byte_index) = '1' then
										slv_reg3(byte_index*8+7 downto byte_index*8) <= v_wdata(byte_index*8+7 downto byte_index*8);
									end if;
								end loop;
							when b"0100" =>
								for byte_index in 0 to (C_S_AXI_DATA_WIDTH/8-1) loop
									if v_wstrb(byte_index) = '1' then
										slv_reg4(byte_index*8+7 downto byte_index*8) <= v_wdata(byte_index*8+7 downto byte_index*8);
									end if;
								end loop;
							when b"0101" =>
								for byte_index in 0 to (C_S_AXI_DATA_WIDTH/8-1) loop
									if v_wstrb(byte_index) = '1' then
										slv_reg5(byte_index*8+7 downto byte_index*8) <= v_wdata(byte_index*8+7 downto byte_index*8);
									end if;
								end loop;
							when b"0110" =>
								for byte_index in 0 to (C_S_AXI_DATA_WIDTH/8-1) loop
									if v_wstrb(byte_index) = '1' then
										slv_reg6(byte_index*8+7 downto byte_index*8) <= v_wdata(byte_index*8+7 downto byte_index*8);
									end if;
								end loop;
							when b"0111" =>
								for byte_index in 0 to (C_S_AXI_DATA_WIDTH/8-1) loop
									if v_wstrb(byte_index) = '1' then
										slv_reg7(byte_index*8+7 downto byte_index*8) <= v_wdata(byte_index*8+7 downto byte_index*8);
									end if;
								end loop;
							when others =>
								null;
						end case;

						-- Trigger MAC/bias pulses and align BVALID with pipeline settlement
						if v_idx = 2 then
							for byte_index in 0 to (C_S_AXI_DATA_WIDTH/8-1) loop
								if v_wstrb(byte_index) = '1' then
									w_eff(byte_index*8+7 downto byte_index*8) <= v_wdata(byte_index*8+7 downto byte_index*8);
								end if;
							end loop;
							-- 2 cycles: mult_result <= W*X, then acc <= acc + mult_result
							wr_wait_cnt <= "10";
							axi_bvalid  <= '0';
						elsif v_idx >= 4 and v_idx <= 7 then
							loadb(v_idx - 4) <= '1';
							-- 1 cycle: acc <= B
							wr_wait_cnt <= "01";
							axi_bvalid  <= '0';
						elsif v_idx = 0 then
							-- 1 cycle: synchronous N_RST takes effect on acc/mult_result
							wr_wait_cnt <= "01";
							axi_bvalid  <= '0';
						else
							wr_wait_cnt <= "00";
							axi_bvalid  <= '1';
						end if;

						axi_bresp   <= "00";
						wr_in_prog  <= '1';
						aw_captured <= '0';
						w_captured  <= '0';
						axi_awready <= '0';
						axi_wready  <= '0';
					else
						-- Capture AW and W independently
						if v_aw_hs then
							aw_captured <= '1';
							awaddr_lat  <= S_AXI_AWADDR;
							axi_awready <= '0';
						elsif aw_captured = '0' then
							axi_awready <= '1';
						end if;

						if v_w_hs then
							w_captured <= '1';
							wdata_lat  <= S_AXI_WDATA;
							wstrb_lat  <= S_AXI_WSTRB;
							axi_wready <= '0';
						elsif w_captured = '0' then
							axi_wready <= '1';
						end if;
					end if;
				else
					-- Wait for pipeline settle (if any), then complete B handshake
					if axi_bvalid = '0' then
						if wr_wait_cnt > 1 then
							wr_wait_cnt <= wr_wait_cnt - 1;
						else
							wr_wait_cnt <= "00";
							axi_bvalid  <= '1';
							axi_bresp   <= "00";
						end if;
					elsif S_AXI_BREADY = '1' then
						axi_bvalid  <= '0';
						wr_in_prog  <= '0';
						axi_awready <= '1';
						axi_wready  <= '1';
					end if;
				end if;
			end if;
		end if;
	end process;

	-- AXI4-Lite Read Channel (ARM IHI 0022E compliant):
	-- Registers RDATA on the AR handshake edge so RDATA remains strictly stable
	-- while RVALID = '1' and RREADY = '0'.
	process (S_AXI_ACLK)
	begin
		if rising_edge(S_AXI_ACLK) then
			if S_AXI_ARESETN = '0' then
				axi_arready <= '0';
				axi_rvalid  <= '0';
				axi_rresp   <= (others => '0');
				axi_rdata   <= (others => '0');
			else
				if axi_rvalid = '0' then
					if S_AXI_ARVALID = '1' and axi_arready = '1' then
						axi_arready <= '0';
						axi_rvalid  <= '1';
						axi_rresp   <= "00";
						case S_AXI_ARADDR(ADDR_LSB + OPT_MEM_ADDR_BITS downto ADDR_LSB) is
							when b"0000" => axi_rdata <= slv_reg0;
							when b"0001" => axi_rdata <= slv_reg1;
							when b"0010" => axi_rdata <= slv_reg2;
							when b"0011" => axi_rdata <= slv_reg3;
							when b"0100" => axi_rdata <= slv_reg4;
							when b"0101" => axi_rdata <= slv_reg5;
							when b"0110" => axi_rdata <= slv_reg6;
							when b"0111" => axi_rdata <= slv_reg7;
							when b"1000" => axi_rdata <= res(0);
							when b"1001" => axi_rdata <= res(1);
							when b"1010" => axi_rdata <= res(2);
							when b"1011" => axi_rdata <= res(3);
							when others  => axi_rdata <= (others => '0');
						end case;
					else
						axi_arready <= '1';
					end if;
				elsif S_AXI_RREADY = '1' then
					axi_rvalid  <= '0';
					axi_arready <= '1';
				end if;
			end if;
		end if;
	end process;

	-- Add user logic here
	bias(0) <= slv_reg4;  bias(1) <= slv_reg5;
	bias(2) <= slv_reg6;  bias(3) <= slv_reg7;

	gen_neurons : for i in 0 to 3 generate
		u_neuron : entity work.neuron
			generic map (N => 8, M => 32)
			port map (
				CLK    => S_AXI_ACLK,
				N_RST  => slv_reg0(0),
				LOAD_B => loadb(i),
				W      => w_eff(8*i+7 downto 8*i),
				X      => slv_reg1(7 downto 0),
				B      => bias(i),
				O      => res(i)
			);
	end generate;
	-- User logic ends

end arch_imp;
