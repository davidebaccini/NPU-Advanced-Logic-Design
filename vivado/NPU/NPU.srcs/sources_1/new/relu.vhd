library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity relu is
    generic(
        N: natural := 32
    );
    port(
        PRE_ACT:  in  std_logic_vector(N - 1 downto 0);
        POST_ACT: out std_logic_vector(N - 1 downto 0)
    );
end entity;

architecture rtl of relu is
begin

    process(PRE_ACT)
        variable pre_signed : signed(N - 1 downto 0);
    begin
        pre_signed := signed(PRE_ACT);
        if pre_signed(N - 1) = '1' then
            -- MSB set => negative value => clamp to zero
            POST_ACT <= (others => '0');
        else
            POST_ACT <= PRE_ACT;
        end if;
    end process;

end architecture;
