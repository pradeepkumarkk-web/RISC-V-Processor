library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;

entity generic_adder_tb is
end entity generic_adder_tb;

architecture sim of generic_adder_tb is
    constant WIDTH : positive := 32;
    signal a: std_logic_vector(WIDTH-1 downto 0) := (others=>'0');
    signal b: std_logic_vector(WIDTH-1 downto 0) := (others=>'0');
    signal sum: std_logic_vector(WIDTH-1 downto 0);
    signal carry: std_logic;
    signal cin : std_logic :='0';
    
    begin
        DUT : entity work.generic_adder
        port map(
            a=>a,
            b=>b,
            cin=>cin,
            sum=>sum,
            carry=>carry
        );
        stimulus : process
        begin

            
            a   <= x"00000000";
            b   <= x"00000000";
            cin <= '0';
            wait for 10 ns;

            assert (sum = x"00000000" and carry = '0')
                report "Test case 1 failed"
                severity error;

            
            a   <= x"00000005";
            b   <= x"00000003";
            cin <= '0';
            wait for 10 ns;

            assert (sum = x"00000008" and carry = '0')
                report "Test case 2 failed"
                severity error;

            -- Test case 3: Addition with carry input
            a   <= x"00000005";
            b   <= x"00000003";
            cin <= '1';
            wait for 10 ns;

            assert (sum = x"00000009" and carry = '0')
                report "Test case 3 failed"
                severity error;

            -- Test case 4: Only carry input
            a   <= x"00000000";
            b   <= x"00000000";
            cin <= '1';
            wait for 10 ns;

            assert (sum = x"00000001" and carry = '0')
                report "Test case 4 failed"
                severity error;

            -- Test case 5: Carry output
            a   <= x"FFFFFFFF";
            b   <= x"00000001";
            cin <= '0';
            wait for 10 ns;

            assert (sum = x"00000000" and carry = '1')
                report "Test case 5 failed"
                severity error;

            -- Test case 6: Overflow due to carry input
            a   <= x"FFFFFFFF";
            b   <= x"00000000";
            cin <= '1';
            wait for 10 ns;

            assert (sum = x"00000000" and carry = '1')
                report "Test case 6 failed"
                severity error;

            -- Test case 7: Maximum operands
            a   <= x"FFFFFFFF";
            b   <= x"FFFFFFFF";
            cin <= '0';
            wait for 10 ns;

            assert (sum = x"FFFFFFFE" and carry = '1')
                report "Test case 7 failed"
                severity error;

            -- Test case 8: Maximum operands with carry input
            a   <= x"FFFFFFFF";
            b   <= x"FFFFFFFF";
            cin <= '1';
            wait for 10 ns;

            assert (sum = x"FFFFFFFF" and carry = '1')
                report "Test case 8 failed"
                severity error;

            -- Test case 9: Alternating bit patterns
            a   <= x"AAAAAAAA";
            b   <= x"55555555";
            cin <= '0';
            wait for 10 ns;

            assert (sum = x"FFFFFFFF" and carry = '0')
                report "Test case 9 failed"
                severity error;

            -- Test case 10: Full carry propagation
            a   <= x"AAAAAAAA";
            b   <= x"55555555";
            cin <= '1';
            wait for 10 ns;

            assert (sum = x"00000000" and carry = '1')
                report "Test case 10 failed"
                severity error;

            -- Test case 11: Signed overflow without unsigned carry
            a   <= x"7FFFFFFF";
            b   <= x"00000001";
            cin <= '0';
            wait for 10 ns;

            assert (sum = x"80000000" and carry = '0')
                report "Test case 11 failed"
                severity error;

            -- Test case 12: Addition of MSB-set operands
            a   <= x"80000000";
            b   <= x"80000000";
            cin <= '0';
            wait for 10 ns;

            assert (sum = x"00000000" and carry = '1')
                report "Test case 12 failed"
                severity error;

            report "All 12 test cases passed!"
                severity note;

            wait;

        end process stimulus;
        end architecture sim;
