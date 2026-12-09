library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;

entity sr_latch_tb is
end entity sr_latch_tb;

architecture sim of sr_latch_tb is

    signal s : std_logic := '0';
    signal r : std_logic := '0';
    signal q : std_logic;
    signal q_bar : std_logic;
    begin
        DUT : entity work.sr_latch
        port map(
            s => s,
            r => r,
            q => q,
            q_bar => q_bar
        );
       stimulus : process
        begin

            -- Test case 1: Reset
            s <= '0';
            r <= '1';
            wait for 10 ns;

            -- Test case 2: Hold reset
            s <= '0';
            r <= '0';
            wait for 10 ns;

            -- Test case 3: Set
            s <= '1';
            r <= '0';
            wait for 10 ns;

            -- Test case 4: Hold set
            s <= '0';
            r <= '0';
            wait for 10 ns;

            -- Test case 5: Reset
            s <= '0';
            r <= '1';
            wait for 10 ns;

            -- Test case 6: Forbidden state
            s <= '1';
            r <= '1';
            wait for 10 ns;

            -- Test case 7: Recover to reset
            s <= '0';
            r <= '1';
            wait for 10 ns;

            -- Test case 8: Hold reset
            s <= '0';
            r <= '0';
            wait for 10 ns;

            wait;

        end process stimulus;
end architecture sim;
