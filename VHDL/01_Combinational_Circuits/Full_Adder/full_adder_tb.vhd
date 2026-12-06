library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;

entity full_adder_tb is
end entity full_adder_tb;

architecture sim of full_adder_tb is

    signal a : std_logic := '0';
    signal b : std_logic := '0';
    signal cin : std_logic := '0';
    signal sum : std_logic;
    signal cout : std_logic;

    begin

        DUT : entity work.full_adder

        port map(
            a=>a,
            b=>b,
            cin=>cin,
            sum => sum,
            cout => cout
        );

        stimulus : process
        begin

            a <= '0'; b <= '0'; cin <= '0';
            wait for 10 ns;
            assert (sum = '0' and cout = '0')
                report "Testcase 1 Failed" severity error;

            a <= '0'; b <= '0'; cin <= '1';
            wait for 10 ns;
            assert (sum = '1' and cout = '0')
                report "Testcase 2 Failed" severity error;

            a <= '0'; b <= '1'; cin <= '0';
            wait for 10 ns;
            assert (sum = '1' and cout = '0')
                report "Testcase 3 Failed" severity error;

            a <= '0'; b <= '1'; cin <= '1';
            wait for 10 ns;
            assert (sum = '0' and cout = '1')
                report "Testcase 4 Failed" severity error;

            a <= '1'; b <= '0'; cin <= '0';
            wait for 10 ns;
            assert (sum = '1' and cout = '0')
                report "Testcase 5 Failed" severity error;

            a <= '1'; b <= '0'; cin <= '1';
            wait for 10 ns;
            assert (sum = '0' and cout = '1')
                report "Testcase 6 Failed" severity error;

            a <= '1'; b <= '1'; cin <= '0';
            wait for 10 ns;
            assert (sum = '0' and cout = '1')
                report "Testcase 7 Failed" severity error;

            a <= '1'; b <= '1'; cin <= '1';
            wait for 10 ns;
            assert (sum = '1' and cout = '1')
                report "Testcase 8 Failed" severity error;

            report "Simulation completed";

            wait;

        end process stimulus;
    end architecture sim;

