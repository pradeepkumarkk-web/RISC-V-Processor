library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;

entity shift_operations_tb is
    end entity shift_operations_tb;

architecture sim of shift_operations_tb is
    constant WIDTH : positive :=32;
    signal a : std_logic_vector(WIDTH-1 downto 0) := (others=>'0') ;
    signal b : std_logic_vector(WIDTH-1 downto 0) := (others=>'0');
    signal sll_out : std_logic_vector(WIDTH-1 downto 0);
    signal srl_out : std_logic_vector(WIDTH-1 downto 0);
    signal sra_out : std_logic_vector(WIDTH-1 downto 0);
    begin
        DUT : entity work.shift_operations
        port map(
            a =>a,
            b =>b,
            sll_out => sll_out,
            srl_out => srl_out,
            sra_out => sra_out
        );
        
        stimulus : process
        begin
            -- Test case 1: All zeros
            a <= x"00000000";
            b <= x"00000000";

            wait for 10 ns;

            assert (sll_out = x"00000000" and
                    srl_out = x"00000000" and
                    sra_out = x"00000000")
                report "Test case 1 failed"
                severity error;


            -- Test case 2: Shift by zero
            a <= x"12345678";
            b <= x"00000000";

            wait for 10 ns;

            assert (sll_out = x"12345678" and
                    srl_out = x"12345678" and
                    sra_out = x"12345678")
                report "Test case 2 failed"
                severity error;


            -- Test case 3: Shift by one
            a <= x"00000005";
            b <= x"00000001";

            wait for 10 ns;

            assert (sll_out = x"0000000A" and
                    srl_out = x"00000002" and
                    sra_out = x"00000002")
                report "Test case 3 failed"
                severity error;


            -- Test case 4: Shift by two
            a <= x"0000000F";
            b <= x"00000002";

            wait for 10 ns;

            assert (sll_out = x"0000003C" and
                    srl_out = x"00000003" and
                    sra_out = x"00000003")
                report "Test case 4 failed"
                severity error;


            -- Test case 5: Sign bit preservation
            a <= x"80000000";
            b <= x"00000001";

            wait for 10 ns;

            assert (sll_out = x"00000000" and
                    srl_out = x"40000000" and
                    sra_out = x"C0000000")
                report "Test case 5 failed"
                severity error;


            -- Test case 6: All ones
            a <= x"FFFFFFFF";
            b <= x"00000001";

            wait for 10 ns;

            assert (sll_out = x"FFFFFFFE" and
                    srl_out = x"7FFFFFFF" and
                    sra_out = x"FFFFFFFF")
                report "Test case 6 failed"
                severity error;


            -- Test case 7: Maximum left shift
            a <= x"00000001";
            b <= x"0000001F";

            wait for 10 ns;

            assert (sll_out = x"80000000" and
                    srl_out = x"00000000" and
                    sra_out = x"00000000")
                report "Test case 7 failed"
                severity error;


            -- Test case 8: Maximum right shift
            a <= x"80000000";
            b <= x"0000001F";

            wait for 10 ns;

            assert (sll_out = x"00000000" and
                    srl_out = x"00000001" and
                    sra_out = x"FFFFFFFF")
                report "Test case 8 failed"
                severity error;


            -- Test case 9: Alternating bit pattern
            a <= x"AAAAAAAA";
            b <= x"00000004";

            wait for 10 ns;

            assert (sll_out = x"AAAAAAA0" and
                    srl_out = x"0AAAAAAA" and
                    sra_out = x"FAAAAAAA")
                report "Test case 9 failed"
                severity error;


            -- Test case 10: B = 32, actual shift = 0
            a <= x"12345678";
            b <= x"00000020";

            wait for 10 ns;

            assert (sll_out = x"12345678" and
                    srl_out = x"12345678" and
                    sra_out = x"12345678")
                report "Test case 10 failed"
                severity error;


            -- Test case 11: B = 33, actual shift = 1
            a <= x"00000005";
            b <= x"00000021";

            wait for 10 ns;

            assert (sll_out = x"0000000A" and
                    srl_out = x"00000002" and
                    sra_out = x"00000002")
                report "Test case 11 failed"
                severity error;


            -- Test case 12: Maximum operand B
            a <= x"FFFFFFFF";
            b <= x"FFFFFFFF";

            wait for 10 ns;

            assert (sll_out = x"80000000" and
                    srl_out = x"00000001" and
                    sra_out = x"FFFFFFFF")
                report "Test case 12 failed"
                severity error;


            report "All 12 test cases passed!"
                severity note;

            wait;
            end process stimulus;
            end architecture sim;
