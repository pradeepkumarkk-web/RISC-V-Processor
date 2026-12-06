library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;

entity ripple_carry_tb is
end entity ripple_carry_tb;

architecture sim of ripple_carry_tb is
    signal a: std_logic_vector(3 downto 0):="0000";
    signal b: std_logic_vector(3 downto 0):=(others=>'0');
    signal cin: std_logic:='0';
    signal sum: std_logic_vector(3 downto 0):=(others=>'0');
    signal carry: std_logic:='0';
    begin
        DUT : entity work.ripple_carry
        port map(
            a => a,
            b => b,
            cin => cin,
            sum => sum,
            carry => carry
        );
        process
        begin

            -- Test case 1: Zero addition
            a <= "0000";
            b <= "0000";
            cin <= '0';
            wait for 10 ns;

            -- Test case 2: Normal addition
            a <= "0001";
            b <= "0010";
            cin <= '0';
            wait for 10 ns;

            -- Test case 3: Carry propagation
            a <= "0101";
            b <= "0011";
            cin <= '0';
            wait for 10 ns;

            -- Test case 4: Overflow
            a <= "1111";
            b <= "0001";
            cin <= '0';
            wait for 10 ns;

            -- Test case 5: Carry input
            a <= "0000";
            b <= "0000";
            cin <= '1';
            wait for 10 ns;

            -- Test case 6: Carry input propagation
            a <= "0111";
            b <= "0000";
            cin <= '1';
            wait for 10 ns;

            -- Test case 7: Maximum sum without overflow
            a <= "1010";
            b <= "0101";
            cin <= '0';
            wait for 10 ns;

            -- Test case 8: Maximum input values
            a <= "1111";
            b <= "1111";
            cin <= '1';
            wait for 10 ns;

            wait;

        end process;
    end architecture sim;

