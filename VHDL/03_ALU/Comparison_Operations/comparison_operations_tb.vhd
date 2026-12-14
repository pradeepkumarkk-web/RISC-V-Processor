library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;

entity comparison_operations_tb is
    end entity comparison_operations_tb ;

architecture sim of comparison_operations_tb is
    constant WIDTH : positive := 32;
    signal a: std_logic_vector(WIDTH-1 downto 0):=(others=>'0');
    signal b: std_logic_vector(WIDTH-1 downto 0):=(others=>'0');
    signal slt_out: std_logic_vector(WIDTH-1 downto 0);
    signal sltu_out: std_logic_vector(WIDTH-1 downto 0);
    begin
            DUT : entity work.comparison_operations
            port map(
                a => a,
                b =>b,
                slt_out => slt_out,
                sltu_out => sltu_out
            );
        stimulus : process
            begin
            -- Test case 1: Both inputs zero
            a <= x"00000000";
            b <= x"00000000";

            wait for 10 ns;

            assert (slt_out = x"00000000" and
                    sltu_out = x"00000000")
                report "Test case 1 failed"
                severity error;


            -- Test case 2: A less than B
            a <= x"00000003";
            b <= x"00000005";

            wait for 10 ns;

            assert (slt_out = x"00000001" and
                    sltu_out = x"00000001")
                report "Test case 2 failed"
                severity error;


            -- Test case 3: A greater than B
            a <= x"00000005";
            b <= x"00000003";

            wait for 10 ns;

            assert (slt_out = x"00000000" and
                    sltu_out = x"00000000")
                report "Test case 3 failed"
                severity error;


            -- Test case 4: Equal positive numbers
            a <= x"00000005";
            b <= x"00000005";

            wait for 10 ns;

            assert (slt_out = x"00000000" and
                    sltu_out = x"00000000")
                report "Test case 4 failed"
                severity error;


            -- Test case 5: Negative A, positive B
            a <= x"FFFFFFFF";
            b <= x"00000001";

            wait for 10 ns;

            assert (slt_out = x"00000001" and
                    sltu_out = x"00000000")
                report "Test case 5 failed"
                severity error;


            -- Test case 6: Positive A, negative B
            a <= x"00000001";
            b <= x"FFFFFFFF";

            wait for 10 ns;

            assert (slt_out = x"00000000" and
                    sltu_out = x"00000001")
                report "Test case 6 failed"
                severity error;


            -- Test case 7: -2 < -1
            a <= x"FFFFFFFE";
            b <= x"FFFFFFFF";

            wait for 10 ns;

            assert (slt_out = x"00000001" and
                    sltu_out = x"00000001")
                report "Test case 7 failed"
                severity error;


            -- Test case 8: -1 > -2
            a <= x"FFFFFFFF";
            b <= x"FFFFFFFE";

            wait for 10 ns;

            assert (slt_out = x"00000000" and
                    sltu_out = x"00000000")
                report "Test case 8 failed"
                severity error;


            -- Test case 9: Minimum signed vs maximum signed
            a <= x"80000000";
            b <= x"7FFFFFFF";

            wait for 10 ns;

            assert (slt_out = x"00000001" and
                    sltu_out = x"00000000")
                report "Test case 9 failed"
                severity error;


            -- Test case 10: Maximum signed vs minimum signed
            a <= x"7FFFFFFF";
            b <= x"80000000";

            wait for 10 ns;

            assert (slt_out = x"00000000" and
                    sltu_out = x"00000001")
                report "Test case 10 failed"
                severity error;


            -- Test case 11: Equal negative numbers
            a <= x"FFFFFFFF";
            b <= x"FFFFFFFF";

            wait for 10 ns;

            assert (slt_out = x"00000000" and
                    sltu_out = x"00000000")
                report "Test case 11 failed"
                severity error;


            -- Test case 12: Minimum signed value vs zero
            a <= x"80000000";
            b <= x"00000000";

            wait for 10 ns;

            assert (slt_out = x"00000001" and
                    sltu_out = x"00000000")
                report "Test case 12 failed"
                severity error;


            report "All 12 test cases passed!"
                severity note;

            wait;
        end process stimulus;
        end architecture sim;