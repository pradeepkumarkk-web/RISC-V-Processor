
library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;

entity generic_subtractor_tb is 
end entity generic_subtractor_tb;

architecture sim of generic_subtractor_tb is
        constant WIDTH : positive :=32;
        signal a : std_logic_vector(WIDTH-1 downto 0) := (others=>'0');
        signal b : std_logic_vector(WIDTH-1 downto 0) := (others=>'0');
        signal bin : std_logic :='0';
        signal diff : std_logic_vector(WIDTH-1 downto 0);
        signal borrow : std_logic;
        begin
            DUT : entity work.generic_subtractor
            port map(
                a =>a,
                b =>b,
                bin =>bin,
                diff =>diff,
                borrow => borrow
            );
            stimulus : process
            begin
                            
                a   <= x"00000000";
                b   <= x"00000000";
                bin <= '0';

                wait for 10 ns;

                assert (diff = x"00000000" and borrow = '0')
                    report "Test case 1 failed"
                    severity error;


                
                a   <= x"00000008";
                b   <= x"00000003";
                bin <= '0';

                wait for 10 ns;

                assert (diff = x"00000005" and borrow = '0')
                    report "Test case 2 failed"
                    severity error;


                
                a   <= x"00000008";
                b   <= x"00000003";
                bin <= '1';

                wait for 10 ns;

                assert (diff = x"00000004" and borrow = '0')
                    report "Test case 3 failed"
                    severity error;


                
                a   <= x"00000003";
                b   <= x"00000005";
                bin <= '0';

                wait for 10 ns;

                assert (diff = x"FFFFFFFE" and borrow = '1')
                    report "Test case 4 failed"
                    severity error;


                
                a   <= x"00000003";
                b   <= x"00000005";
                bin <= '1';

                wait for 10 ns;

                assert (diff = x"FFFFFFFD" and borrow = '1')
                    report "Test case 5 failed"
                    severity error;


                
                a   <= x"00000000";
                b   <= x"00000000";
                bin <= '1';

                wait for 10 ns;

                assert (diff = x"FFFFFFFF" and borrow = '1')
                    report "Test case 6 failed"
                    severity error;


                
                a   <= x"00000005";
                b   <= x"00000005";
                bin <= '0';

                wait for 10 ns;

                assert (diff = x"00000000" and borrow = '0')
                    report "Test case 7 failed"
                    severity error;


                
                a   <= x"FFFFFFFF";
                b   <= x"00000000";
                bin <= '0';

                wait for 10 ns;

                assert (diff = x"FFFFFFFF" and borrow = '0')
                    report "Test case 8 failed"
                    severity error;


                
                a   <= x"FFFFFFFF";
                b   <= x"FFFFFFFF";
                bin <= '0';

                wait for 10 ns;

                assert (diff = x"00000000" and borrow = '0')
                    report "Test case 9 failed"
                    severity error;


               
                a   <= x"FFFFFFFF";
                b   <= x"FFFFFFFF";
                bin <= '1';

                wait for 10 ns;

                assert (diff = x"FFFFFFFF" and borrow = '1')
                    report "Test case 10 failed"
                    severity error;


                
                a   <= x"80000000";
                b   <= x"00000001";
                bin <= '0';

                wait for 10 ns;

                assert (diff = x"7FFFFFFF" and borrow = '0')
                    report "Test case 11 failed"
                    severity error;


                -- Test case 12: Maximum unsigned underflow
                a   <= x"00000000";
                b   <= x"FFFFFFFF";
                bin <= '1';

                wait for 10 ns;

                assert (diff = x"00000000" and borrow = '1')
                    report "Test case 12 failed"
                    severity error;


                report "All 12 test cases passed!"
                    severity note;

                wait;
            end process stimulus;
            end architecture sim;
