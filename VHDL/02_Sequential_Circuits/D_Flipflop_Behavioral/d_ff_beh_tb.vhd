library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;

entity d_ff_beh_tb is
end entity d_ff_beh_tb;

architecture sim of d_ff_beh_tb is 

    signal d: std_logic := '0';
    signal clk: std_logic := '0';
    signal q: std_logic;
    signal q_bar: std_logic;

    begin
        DUT : entity work.d_ff_beh
        port map(
            d=>d,
            clk=>clk,
            q=>q,
            q_bar=>q_bar
        );

        process
        begin

            d <= '0'; clk <= '0';
            wait for 10 ns;

            d <= '1';
            wait for 10 ns;

            clk <= '1';
            wait for 10 ns;

            d <= '0';
            wait for 10 ns;

            clk <= '0';
            wait for 10 ns;

            clk <= '1';
            wait for 10 ns;

            d <= '1';
            wait for 10 ns;

            clk <= '0';
            wait for 10 ns;

            clk <= '1';
            wait for 10 ns;

            wait;

        end process;
        end architecture sim;


