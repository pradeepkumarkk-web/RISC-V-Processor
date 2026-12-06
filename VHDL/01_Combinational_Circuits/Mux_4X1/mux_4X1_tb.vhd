library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;

entity mux_4X1_tb is
end entity mux_4X1_tb;

architecture sim of mux_4X1_tb is

    signal a : std_logic := '0';
    signal b : std_logic := '0';
    signal c : std_logic := '0';
    signal d : std_logic := '0';
    signal s1 : std_logic := '0';
    signal s2 : std_logic := '0';
    signal y : std_logic;

begin

    DUT : entity work.mux_4X1
    port map(
         a => a,
         b => b,
         c => c,
         d => d,
         s1 => s1,
         s2 => s2,
         y => y
    );

    stimulus : process
    begin

        a <= '1'; b <= '0'; c <= '0'; d <= '0';
        s1 <= '0'; s2 <= '0';
        wait for 10 ns;
        assert y = '1' report "Test 1 Failed" severity error;

        a <= '0'; b <= '1'; c <= '0'; d <= '0';
        s1 <= '0'; s2 <= '1';
        wait for 10 ns;
        assert y = '1' report "Test 2 Failed" severity error;

        a <= '0'; b <= '0'; c <= '1'; d <= '0';
        s1 <= '1'; s2 <= '0';
        wait for 10 ns;
        assert y = '1' report "Test 3 Failed" severity error;

        a <= '0'; b <= '0'; c <= '0'; d <= '1';
        s1 <= '1'; s2 <= '1';
        wait for 10 ns;
        assert y = '1' report "Test 4 Failed" severity error;

        a <= '0'; b <= '1'; c <= '1'; d <= '1';
        s1 <= '0'; s2 <= '0';
        wait for 10 ns;
        assert y = '0' report "Test 5 Failed" severity error;

        a <= '1'; b <= '0'; c <= '1'; d <= '1';
        s1 <= '0'; s2 <= '1';
        wait for 10 ns;
        assert y = '0' report "Test 6 Failed" severity error;

        a <= '1'; b <= '1'; c <= '0'; d <= '1';
        s1 <= '1'; s2 <= '0';
        wait for 10 ns;
        assert y = '0' report "Test 7 Failed" severity error;

        a <= '1'; b <= '1'; c <= '1'; d <= '0';
        s1 <= '1'; s2 <= '1';
        wait for 10 ns;
        assert y = '0' report "Test 8 Failed" severity error;

        report "Simulation completed";

        wait;

    end process stimulus;

end architecture sim;
