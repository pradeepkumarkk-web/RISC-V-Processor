library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;

entity mux_2X1_tb is
end entity mux_2X1_tb;
 
architecture sim of mux_2X1_tb is

    signal a : std_logic := '0';
    signal b : std_logic := '0';
    signal s : std_logic := '0';
    signal y : std_logic;

    begin

        DUT : entity work.mux_2X1
            port map (
                a => a,
                b => b,
                s => s,
                y => y
            );

            stimulus : process
            begin
                
                a <= '0'; b <= '0'; s<= '0';
                wait for 10 ns;
                assert y<='0' report "Test 1 Failed" severity error;

                a<= '0'; b<= '0'; s<='1';
                wait for 10 ns;
                assert y='0' report "Test 2 Failed" severity error;

                a<='0'; b<='1'; s<='0';
                wait for 10 ns;
                assert y='1' report "Test 3 Failed" severity error;

                a<='0'; b<='1'; s<='1';
                wait for 10 ns;
                assert y='0' report "Test 4 Failed" severity error;

                a<='1'; b<='0'; s<='0';
                wait for 10 ns;
                assert y='0' report "Test 5 Failed" severity error;

                a<='1'; b<='0'; s<='1';
                wait for 10 ns;
                assert y='1' report "Test 6 Failed" severity error;

                a<='1'; b<='1'; s<='0';
                wait for 10 ns;
                assert y='1' report "Test 7 Failed" severity error;

                a<='1'; b<='1'; s<='1';
                wait for 10 ns;
                assert y='1' report "Test 8 Failed" severity error;

                report "Simulation completed";

                wait;

            end process stimulus;

end architecture sim;


