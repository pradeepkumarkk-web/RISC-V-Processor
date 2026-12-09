library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;

entity d_latch_tb is
end entity d_latch_tb;

architecture sim of d_latch_tb is

            signal d: std_logic := '0';
            signal en: std_logic :='0';
            signal q: std_logic;
            signal q_bar: std_logic; 
    begin

        DUT : entity work.d_latch
        port map(
                d =>d,
                en =>en,
                q =>q,
                q_bar =>q_bar

        );

        process
        begin

            d<='1'; en<='1';
            wait for 10 ns;

            d<='0'; en<='0';
            wait for 10 ns;

            d<='0'; en<='1';
            wait for 10 ns;

            d<='1'; en<='0';
            wait for 10 ns;

            d<='1'; en<='1';
            wait for 10 ns;
            
            d <= '1'; en <= '1';
            wait for 10 ns;

            d <= '0'; en <= '1';
            wait for 10 ns;

            d <= '1'; en <= '1';
            wait for 10 ns;

            wait;
        end process;
        end architecture sim;

