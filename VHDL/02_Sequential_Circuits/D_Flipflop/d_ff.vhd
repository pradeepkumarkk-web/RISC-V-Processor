library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;

entity d_ff is
    port(
        d: in std_logic;
        clk: in std_logic;
        q: out std_logic;
        q_bar: out std_logic
    );
end entity d_ff;

architecture sim of d_ff is
     
    signal q_int, not_clk: std_logic;
    begin
    not_clk <= not clk;
    D_Master : entity work.d_latch
    port map(
        d=>d,
        en=>not_clk,
        q=>q_int,
        q_bar=>open

    );

    D_Slave : entity work.d_latch
    port map(
        d=>q_int,
        en => clk,
        q =>q,
        q_bar=>q_bar
    );
end architecture sim;