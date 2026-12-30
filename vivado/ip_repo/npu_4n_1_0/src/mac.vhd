library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity mac is
    generic(
        N: natural := 8;
        M: natural := 32
    );
    port(
        CLK:    in std_logic;
        N_RST:  in std_logic;
        LOAD_B: in std_logic;

        W:      in std_logic_vector(N - 1 downto 0);
        X:      in std_logic_vector(N - 1 downto 0);
        B:      in std_logic_vector(M - 1 downto 0);

        O:      out std_logic_vector(M - 1 downto 0)
    );
end entity;

architecture rtl of mac is

    signal mult_result : signed(2*N - 1 downto 0) := (others => '0');
    signal acc         : signed(M - 1 downto 0)   := (others => '0');

    -- Hint Vivado to map this multiply onto a DSP48 slice
    attribute use_dsp : string;
    attribute use_dsp of mult_result : signal is "yes";

begin

    process(CLK)
    begin
        if rising_edge(CLK) then
            if N_RST = '0' then
                acc         <= (others => '0');
                mult_result <= (others => '0');
            else
                mult_result <= signed(W) * signed(X);
                if LOAD_B = '1' then
                    acc <= resize(signed(B), M);
                else
                    acc <= acc + resize(mult_result, M);
                end if;
            end if;
        end if;
    end process;

    O <= std_logic_vector(acc);

end architecture;
