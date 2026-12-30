library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity neuron is
    generic(
        N: natural := 8;
        M: natural := 32
    );
    port(
        CLK:    in  std_logic;
        N_RST:  in  std_logic;
        LOAD_B: in  std_logic;
        W:      in  std_logic_vector(N - 1 downto 0);
        X:      in  std_logic_vector(N - 1 downto 0);
        B:      in  std_logic_vector(M - 1 downto 0);
        O:      out std_logic_vector(M - 1 downto 0)
    );
end entity;

architecture rtl of neuron is
    signal pre_act: std_logic_vector(M - 1 downto 0);

    component mac is
        generic(
            N: natural := 8;
            M: natural := 32
        );
        port(
            CLK:    in  std_logic;
            N_RST:  in  std_logic;
            LOAD_B: in  std_logic;
            W:      in  std_logic_vector(N - 1 downto 0);
            X:      in  std_logic_vector(N - 1 downto 0);
            B:      in  std_logic_vector(M - 1 downto 0);
            O:      out std_logic_vector(M - 1 downto 0)
        );
    end component;

    component relu is
        generic(
            N: natural := 32
        );
        port(
            PRE_ACT:  in  std_logic_vector(N - 1 downto 0);
            POST_ACT: out std_logic_vector(N - 1 downto 0)
        );
    end component;

begin
    mac0: mac
        generic map(
            N => N,
            M => M
        )
        port map(
            CLK    => CLK,
            N_RST  => N_RST,
            LOAD_B => LOAD_B,
            W      => W,
            X      => X,
            B      => B,
            O      => pre_act
        );

    relu0: relu
        generic map(
            N => M
        )
        port map(
            PRE_ACT  => pre_act,
            POST_ACT => O
        );
end architecture;
