library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity tb_npu is
end entity;

architecture sim of tb_npu is
    constant CLK_PERIOD : time := 10 ns;

    -- Register Offsets (matching README.md)
    constant REG_CTRL    : natural := 16#00#;
    constant REG_X_INPUT : natural := 16#04#;
    constant REG_WPACK   : natural := 16#08#;
    constant REG_SCRATCH : natural := 16#0C#;
    constant REG_BIAS0   : natural := 16#10#;
    constant REG_BIAS1   : natural := 16#14#;
    constant REG_BIAS2   : natural := 16#18#;
    constant REG_BIAS3   : natural := 16#1C#;
    constant REG_RES0    : natural := 16#20#;
    constant REG_RES1    : natural := 16#24#;
    constant REG_RES2    : natural := 16#28#;
    constant REG_RES3    : natural := 16#2C#;

    signal aclk    : std_logic := '0';
    signal aresetn : std_logic := '0';
    signal awaddr  : std_logic_vector(5 downto 0) := (others => '0');
    signal awprot  : std_logic_vector(2 downto 0) := (others => '0');
    signal awvalid : std_logic := '0';
    signal awready : std_logic;
    signal wdata   : std_logic_vector(31 downto 0) := (others => '0');
    signal wstrb   : std_logic_vector(3 downto 0) := (others => '1');
    signal wvalid  : std_logic := '0';
    signal wready  : std_logic;
    signal bresp   : std_logic_vector(1 downto 0);
    signal bvalid  : std_logic;
    signal bready  : std_logic := '0';
    signal araddr  : std_logic_vector(5 downto 0) := (others => '0');
    signal arprot  : std_logic_vector(2 downto 0) := (others => '0');
    signal arvalid : std_logic := '0';
    signal arready : std_logic;
    signal rdata   : std_logic_vector(31 downto 0);
    signal rresp   : std_logic_vector(1 downto 0);
    signal rvalid  : std_logic;
    signal rready  : std_logic := '0';

    -- Secondary outputs for standalone npu_axi_top co-verification
    signal top_awready : std_logic;
    signal top_wready  : std_logic;
    signal top_bresp   : std_logic_vector(1 downto 0);
    signal top_bvalid  : std_logic;
    signal top_arready : std_logic;
    signal top_rdata   : std_logic_vector(31 downto 0);
    signal top_rresp   : std_logic_vector(1 downto 0);
    signal top_rvalid  : std_logic;

    signal done : boolean := false;

    -- Protocol monitor state
    signal outstanding_aw : integer := 0;
    signal outstanding_w  : integer := 0;
    signal outstanding_ar : integer := 0;
    signal prev_bvalid    : std_logic := '0';
    signal prev_bresp     : std_logic_vector(1 downto 0) := "00";
    signal prev_bready    : std_logic := '0';
    signal prev_rvalid    : std_logic := '0';
    signal prev_rdata     : std_logic_vector(31 downto 0) := (others => '0');
    signal prev_rresp     : std_logic_vector(1 downto 0) := "00";
    signal prev_rready    : std_logic := '0';

    function pack_weights(w0, w1, w2, w3 : integer) return std_logic_vector is
    begin
        return std_logic_vector(to_signed(w3, 8)) &
               std_logic_vector(to_signed(w2, 8)) &
               std_logic_vector(to_signed(w1, 8)) &
               std_logic_vector(to_signed(w0, 8));
    end function;

begin

    aclk <= not aclk after CLK_PERIOD / 2 when not done else '0';

    -- Primary DUT: Packaged AXI4-Lite IP core (npu_4n)
    dut_ip : entity work.npu_4n
        generic map (
            C_npu_4n_DATA_WIDTH => 32,
            C_npu_4n_ADDR_WIDTH => 6
        )
        port map (
            npu_4n_aclk    => aclk,
            npu_4n_aresetn => aresetn,
            npu_4n_awaddr  => awaddr,
            npu_4n_awprot  => awprot,
            npu_4n_awvalid => awvalid,
            npu_4n_awready => awready,
            npu_4n_wdata   => wdata,
            npu_4n_wstrb   => wstrb,
            npu_4n_wvalid  => wvalid,
            npu_4n_wready  => wready,
            npu_4n_bresp   => bresp,
            npu_4n_bvalid  => bvalid,
            npu_4n_bready  => bready,
            npu_4n_araddr  => araddr,
            npu_4n_arprot  => arprot,
            npu_4n_arvalid => arvalid,
            npu_4n_arready => arready,
            npu_4n_rdata   => rdata,
            npu_4n_rresp   => rresp,
            npu_4n_rvalid  => rvalid,
            npu_4n_rready  => rready
        );

    -- Secondary DUT: Standalone AXI4-Lite wrapper (npu_axi_top in npu_top.vhd)
    dut_top : entity work.npu_axi_top
        generic map (
            N                  => 8,
            M                  => 32,
            NUM_NEURONS        => 4,
            C_S_AXI_DATA_WIDTH => 32,
            C_S_AXI_ADDR_WIDTH => 6
        )
        port map (
            S_AXI_ACLK    => aclk,
            S_AXI_ARESETN => aresetn,
            S_AXI_AWADDR  => awaddr,
            S_AXI_AWPROT  => awprot,
            S_AXI_AWVALID => awvalid,
            S_AXI_AWREADY => top_awready,
            S_AXI_WDATA   => wdata,
            S_AXI_WSTRB   => wstrb,
            S_AXI_WVALID  => wvalid,
            S_AXI_WREADY  => top_wready,
            S_AXI_BRESP   => top_bresp,
            S_AXI_BVALID  => top_bvalid,
            S_AXI_BREADY  => bready,
            S_AXI_ARADDR  => araddr,
            S_AXI_ARPROT  => arprot,
            S_AXI_ARVALID => arvalid,
            S_AXI_ARREADY => top_arready,
            S_AXI_RDATA   => top_rdata,
            S_AXI_RRESP   => top_rresp,
            S_AXI_RVALID  => top_rvalid,
            S_AXI_RREADY  => rready
        );

    -- Strict ARM IHI 0022E AXI4-Lite Protocol Checker + Dual-DUT Parity Monitor
    axi_protocol_monitor : process(aclk)
        variable aw_hs, w_hs, b_hs, ar_hs, r_hs : boolean;
        variable next_aw, next_w, next_ar : integer;
    begin
        if rising_edge(aclk) then
            if aresetn = '0' then
                outstanding_aw <= 0;
                outstanding_w  <= 0;
                outstanding_ar <= 0;
                prev_bvalid    <= '0';
                prev_rvalid    <= '0';
            else
                -- Verify npu_axi_top matches packaged npu_4n cycle-for-cycle
                assert top_awready = awready and top_wready = wready and
                       top_bvalid = bvalid and top_bresp = bresp and
                       top_arready = arready and top_rvalid = rvalid and
                       top_rresp = rresp and top_rdata = rdata
                    report "Parity mismatch between npu_4n and npu_axi_top!"
                    severity failure;

                aw_hs := (awvalid = '1' and awready = '1');
                w_hs  := (wvalid  = '1' and wready  = '1');
                b_hs  := (bvalid  = '1' and bready  = '1');
                ar_hs := (arvalid = '1' and arready = '1');
                r_hs  := (rvalid  = '1' and rready  = '1');

                -- ARM IHI 0022E A3.3.1: BVALID must only assert strictly AFTER AW and W handshakes
                assert not (bvalid = '1' and (outstanding_aw <= 0 or outstanding_w <= 0))
                    report "AXI4-Lite A3.3.1 violation: BVALID asserted before AW & W handshakes completed!"
                    severity failure;

                -- ARM IHI 0022E A3.3.1: RVALID must only assert strictly AFTER AR handshake
                assert not (rvalid = '1' and outstanding_ar <= 0)
                    report "AXI4-Lite A3.3.1 violation: RVALID asserted before AR handshake completed!"
                    severity failure;

                -- ARM IHI 0022E A3.2.1: BVALID & BRESP stability under BREADY=0 backpressure
                if prev_bvalid = '1' and prev_bready = '0' then
                    assert bvalid = '1' and bresp = prev_bresp
                        report "AXI4-Lite A3.2.1 violation: BVALID/BRESP changed while stalled!"
                        severity failure;
                end if;

                -- ARM IHI 0022E A3.2.1: RVALID, RDATA, RRESP stability under RREADY=0 backpressure
                if prev_rvalid = '1' and prev_rready = '0' then
                    assert rvalid = '1' and rdata = prev_rdata and rresp = prev_rresp
                        report "AXI4-Lite A3.2.1 violation: RVALID/RDATA/RRESP changed while stalled!"
                        severity failure;
                end if;

                next_aw := outstanding_aw;
                next_w  := outstanding_w;
                next_ar := outstanding_ar;
                if aw_hs then next_aw := next_aw + 1; end if;
                if w_hs  then next_w  := next_w  + 1; end if;
                if b_hs  then next_aw := next_aw - 1; next_w := next_w - 1; end if;
                if ar_hs then next_ar := next_ar + 1; end if;
                if r_hs  then next_ar := next_ar - 1; end if;

                outstanding_aw <= next_aw;
                outstanding_w  <= next_w;
                outstanding_ar <= next_ar;

                prev_bvalid <= bvalid;
                prev_bresp  <= bresp;
                prev_bready <= bready;
                prev_rvalid <= rvalid;
                prev_rdata  <= rdata;
                prev_rresp  <= rresp;
                prev_rready <= rready;
            end if;
        end if;
    end process;

    stim : process
        procedure axi_write(
            addr         : in natural;
            data         : in std_logic_vector(31 downto 0);
            strb         : in std_logic_vector(3 downto 0) := "1111";
            aw_delay     : in natural := 0;
            w_delay      : in natural := 0;
            bready_delay : in natural := 0
        ) is
            variable aw_sent, w_sent : boolean := false;
            variable aw_done, w_done : boolean := false;
            variable cyc             : natural := 0;
        begin
            wait until rising_edge(aclk);
            bready <= '0';
            while not (aw_done and w_done) loop
                if (not aw_sent) and cyc >= aw_delay then
                    awaddr  <= std_logic_vector(to_unsigned(addr, 6));
                    awvalid <= '1';
                    aw_sent := true;
                end if;
                if (not w_sent) and cyc >= w_delay then
                    wdata  <= data;
                    wstrb  <= strb;
                    wvalid <= '1';
                    w_sent := true;
                end if;
                if bready_delay = 0 then
                    bready <= '1';
                end if;

                wait until rising_edge(aclk);
                if awvalid = '1' and awready = '1' then
                    aw_done := true;
                    awvalid <= '0';
                end if;
                if wvalid = '1' and wready = '1' then
                    w_done := true;
                    wvalid <= '0';
                end if;
                cyc := cyc + 1;
                assert cyc < 50 report "Timeout waiting for AW/W handshake" severity failure;
            end loop;

            for d in 1 to bready_delay loop
                wait until rising_edge(aclk);
            end loop;
            bready <= '1';

            cyc := 0;
            loop
                wait until rising_edge(aclk);
                exit when bvalid = '1';
                cyc := cyc + 1;
                assert cyc < 50 report "Timeout waiting for BVALID" severity failure;
            end loop;
            assert bresp = "00" report "Unexpected BRESP" severity failure;
            bready <= '0';
        end procedure;

        procedure axi_read(
            addr         : in natural;
            data_out     : out signed(31 downto 0);
            rready_delay : in natural := 0
        ) is
            variable cyc : natural := 0;
        begin
            wait until rising_edge(aclk);
            araddr  <= std_logic_vector(to_unsigned(addr, 6));
            arvalid <= '1';
            if rready_delay = 0 then
                rready <= '1';
            else
                rready <= '0';
            end if;
            loop
                wait until rising_edge(aclk);
                exit when arready = '1';
                cyc := cyc + 1;
                assert cyc < 50 report "Timeout waiting for ARREADY" severity failure;
            end loop;
            arvalid <= '0';

            for d in 1 to rready_delay loop
                wait until rising_edge(aclk);
            end loop;
            rready <= '1';

            cyc := 0;
            loop
                wait until rising_edge(aclk);
                if rvalid = '1' then
                    data_out := signed(rdata);
                    assert rresp = "00" report "Unexpected RRESP" severity failure;
                    exit;
                end if;
                cyc := cyc + 1;
                assert cyc < 50 report "Timeout waiting for RVALID" severity failure;
            end loop;
            rready <= '0';
        end procedure;

        variable r0, r1, r2, r3, r_scratch : signed(31 downto 0);
    begin
        aresetn <= '0';
        wait for 5 * CLK_PERIOD;
        wait until rising_edge(aclk);
        aresetn <= '1';
        wait for 2 * CLK_PERIOD;

        -- 1. Test SCRATCH register across all AXI4-Lite ordering & backpressure scenarios
        axi_write(REG_SCRATCH, x"CAFEBABE");
        axi_read(REG_SCRATCH, r_scratch);
        assert std_logic_vector(r_scratch) = x"CAFEBABE"
            report "SCRATCH register mismatch (simultaneous AW+W)" severity failure;

        -- AW arrives 3 cycles before W + BREADY delayed 2 cycles + RREADY delayed 2 cycles
        axi_write(REG_SCRATCH, x"12345678", "1111", 0, 3, 2);
        axi_read(REG_SCRATCH, r_scratch, 2);
        assert std_logic_vector(r_scratch) = x"12345678"
            report "SCRATCH register mismatch (AW-before-W)" severity failure;

        -- W arrives 3 cycles before AW + partial byte strobe update on byte 0
        axi_write(REG_SCRATCH, x"000000AA", "0001", 3, 0, 0);
        axi_read(REG_SCRATCH, r_scratch);
        assert std_logic_vector(r_scratch) = x"123456AA"
            report "SCRATCH register mismatch (W-before-AW + byte strobe)" severity failure;

        -- 2. Verify RDATA stays stable while RVALID=1, RREADY=0 during a concurrent write
        wait until rising_edge(aclk);
        araddr  <= std_logic_vector(to_unsigned(REG_SCRATCH, 6));
        arvalid <= '1';
        rready  <= '0';
        loop
            wait until rising_edge(aclk);
            exit when arready = '1';
        end loop;
        arvalid <= '0';
        -- Concurrent write to SCRATCH while read channel is stalled
        axi_write(REG_SCRATCH, x"55AA55AA");
        wait until rising_edge(aclk);
        rready <= '1';
        wait until rising_edge(aclk);
        assert rdata = x"123456AA"
            report "Stalled read RDATA was corrupted by concurrent write!" severity failure;
        rready <= '0';

        -- 3. Reset and Enable all 4 neurons (CTRL = 0x00 -> 0x01 at offset 0x00)
        axi_write(REG_CTRL, x"00000000");
        axi_write(REG_CTRL, x"00000001");

        -- 4. Load Biases: B0 = 10, B1 = -20, B2 = 0, B3 = 5
        axi_write(REG_BIAS0, std_logic_vector(to_signed(10, 32)));
        axi_write(REG_BIAS1, std_logic_vector(to_signed(-20, 32)));
        axi_write(REG_BIAS2, std_logic_vector(to_signed(0, 32)));
        axi_write(REG_BIAS3, std_logic_vector(to_signed(5, 32)));

        -- 5. Step 1: X = 4, W = [3, 2, -5, -1]
        --    acc = [10 + 12 = 22, -20 + 8 = -12, 0 - 20 = -20, 5 - 4 = 1]
        --    ReLU(acc) = [22, 0, 0, 1]
        axi_write(REG_X_INPUT, std_logic_vector(resize(to_signed(4, 8), 32)));
        axi_write(REG_WPACK, pack_weights(3, 2, -5, -1));

        axi_read(REG_RES0, r0);
        axi_read(REG_RES1, r1);
        axi_read(REG_RES2, r2);
        axi_read(REG_RES3, r3);

        assert r0 = 22 report "Step 1 Neuron 0 mismatch: got " & integer'image(to_integer(r0)) severity failure;
        assert r1 = 0  report "Step 1 Neuron 1 mismatch: got " & integer'image(to_integer(r1)) severity failure;
        assert r2 = 0  report "Step 1 Neuron 2 mismatch: got " & integer'image(to_integer(r2)) severity failure;
        assert r3 = 1  report "Step 1 Neuron 3 mismatch: got " & integer'image(to_integer(r3)) severity failure;

        -- 6. Step 2 (Multi-cycle accumulation): X = -3, W = [-2, -10, -8, 4]
        --    acc = [22 + 6 = 28, -12 + 30 = 18, -20 + 24 = 4, 1 - 12 = -11]
        --    ReLU(acc) = [28, 18, 4, 0]
        axi_write(REG_X_INPUT, std_logic_vector(resize(to_signed(-3, 8), 32)));
        axi_write(REG_WPACK, pack_weights(-2, -10, -8, 4));

        axi_read(REG_RES0, r0);
        axi_read(REG_RES1, r1);
        axi_read(REG_RES2, r2);
        axi_read(REG_RES3, r3);

        assert r0 = 28 report "Step 2 Neuron 0 mismatch: got " & integer'image(to_integer(r0)) severity failure;
        assert r1 = 18 report "Step 2 Neuron 1 mismatch: got " & integer'image(to_integer(r1)) severity failure;
        assert r2 = 4  report "Step 2 Neuron 2 mismatch: got " & integer'image(to_integer(r2)) severity failure;
        assert r3 = 0  report "Step 2 Neuron 3 mismatch: got " & integer'image(to_integer(r3)) severity failure;

        -- 7. Synchronous reset check (CTRL = 0x00)
        axi_write(REG_CTRL, x"00000000");
        axi_read(REG_RES0, r0);
        axi_read(REG_RES1, r1);
        axi_read(REG_RES2, r2);
        axi_read(REG_RES3, r3);

        assert r0 = 0 and r1 = 0 and r2 = 0 and r3 = 0
            report "Synchronous reset failed to clear outputs" severity failure;

        report "ALL NPU AND AXI4-LITE PROTOCOL TESTS PASSED!" severity note;
        done <= true;
        wait;
    end process;

end architecture;
