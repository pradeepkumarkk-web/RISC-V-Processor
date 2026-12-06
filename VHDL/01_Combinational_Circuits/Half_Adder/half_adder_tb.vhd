library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;

entity half_adder_tb is
end entity half_adder_tb;

architecture sim of half_adder_tb is
    
        signal a: std_logic := '0';
        signal b: std_logic := '0';
        signal sum: std_logic;
        signal carry: std_logic;

    begin
        DUT : entity work.half_adder
        port map(
            a => a,
            b => b,
            sum => sum,
            carry => carry
        );

        stimulus : process
        begin

            a<='0'; b<='0';
            wait for 10 ns;
            assert (sum = '0'and carry = '0')
            report "Testcase 1 is failed" severity error;

            a<='0'; b<='1';
            wait for 10 ns;
            assert ( sum ='1' and carry='0') 
            report "Testcase 2 is failed" severity error;

            a<='1'; b<='0';
            wait for 10 ns;
            assert ( sum ='1' and carry='0' )
            report "Testcase 3 is failed" severity error;

            a<='1'; b<='1';
            wait for 10 ns;
            assert ( sum='0' and carry='1')
            report "Testcase 4 is failed" severity error;

        end process stimulus;

    end architecture sim;






    
