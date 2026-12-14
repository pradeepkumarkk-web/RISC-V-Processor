library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;

entity logical_operations_tb is
    end entity logical_operations_tb;

architecture sim of logical_operations_tb is
    constant WIDTH : positive := 32;
    signal a : std_logic_vector(WIDTH-1 downto 0) := (others=>'0');
    signal b : std_logic_vector(WIDTH-1 downto 0) := (others=>'0');
    signal and_out : std_logic_vector(WIDTH-1 downto 0);
    signal or_out : std_logic_vector(WIDTH-1 downto 0);
    signal xor_out : std_logic_vector(WIDTH-1 downto 0);
    begin
        DUT : entity work.logical_operations
        port map(
            a=>a,
            b=>b,
            and_out=>and_out,
            or_out=>or_out,
            xor_out=>xor_out
        );
        stimulus : process 
        begin
            -- Test case 1: All zeros
            a <= x"00000000";
            b <= x"00000000";

            wait for 10 ns;

            assert (and_out = x"00000000" and
                    or_out  = x"00000000" and
                    xor_out = x"00000000")
                report "Test case 1 failed"
                severity error;


            -- Test case 2: All ones
            a <= x"FFFFFFFF";
            b <= x"FFFFFFFF";

            wait for 10 ns;

            assert (and_out = x"FFFFFFFF" and
                    or_out  = x"FFFFFFFF" and
                    xor_out = x"00000000")
                report "Test case 2 failed"
                severity error;


            -- Test case 3: Zero and all ones
            a <= x"00000000";
            b <= x"FFFFFFFF";

            wait for 10 ns;

            assert (and_out = x"00000000" and
                    or_out  = x"FFFFFFFF" and
                    xor_out = x"FFFFFFFF")
                report "Test case 3 failed"
                severity error;


            -- Test case 4: All ones and zero
            a <= x"FFFFFFFF";
            b <= x"00000000";

            wait for 10 ns;

            assert (and_out = x"00000000" and
                    or_out  = x"FFFFFFFF" and
                    xor_out = x"FFFFFFFF")
                report "Test case 4 failed"
                severity error;


            -- Test case 5: Complementary bit patterns
            a <= x"AAAAAAAA";
            b <= x"55555555";

            wait for 10 ns;

            assert (and_out = x"00000000" and
                    or_out  = x"FFFFFFFF" and
                    xor_out = x"FFFFFFFF")
                report "Test case 5 failed"
                severity error;


            -- Test case 6: Identical bit patterns
            a <= x"AAAAAAAA";
            b <= x"AAAAAAAA";

            wait for 10 ns;

            assert (and_out = x"AAAAAAAA" and
                    or_out  = x"AAAAAAAA" and
                    xor_out = x"00000000")
                report "Test case 6 failed"
                severity error;


            -- Test case 7: Overlapping bit patterns
            a <= x"0000000A";
            b <= x"0000000C";

            wait for 10 ns;

            assert (and_out = x"00000008" and
                    or_out  = x"0000000E" and
                    xor_out = x"00000006")
                report "Test case 7 failed"
                severity error;


            -- Test case 8: MSB and LSB
            a <= x"80000000";
            b <= x"00000001";

            wait for 10 ns;

            assert (and_out = x"00000000" and
                    or_out  = x"80000001" and
                    xor_out = x"80000001")
                report "Test case 8 failed"
                severity error;


            -- Test case 9: Arbitrary value with all ones
            a <= x"12345678";
            b <= x"FFFFFFFF";

            wait for 10 ns;

            assert (and_out = x"12345678" and
                    or_out  = x"FFFFFFFF" and
                    xor_out = x"EDCBA987")
                report "Test case 9 failed"
                severity error;


            -- Test case 10: Arbitrary value with zero
            a <= x"12345678";
            b <= x"00000000";

            wait for 10 ns;

            assert (and_out = x"00000000" and
                    or_out  = x"12345678" and
                    xor_out = x"12345678")
                report "Test case 10 failed"
                severity error;


            report "All 10 test cases passed!"
                severity note;

            wait;
            end process stimulus;
            end architecture sim;