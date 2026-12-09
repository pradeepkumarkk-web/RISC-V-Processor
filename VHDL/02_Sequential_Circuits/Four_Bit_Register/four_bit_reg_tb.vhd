library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;

entity four_bit_reg_tb is
end entity four_bit_reg_tb;

architecture sim of four_bit_reg_tb is
    signal d: std_logic_vector(3 downto 0):= "0000";
    signal clk: std_logic :='0';
    signal q: std_logic_vector(3 downto 0):= "0000";
    signal q_bar: std_logic_vector(3 downto 0):= "0000";
    begin
        DUT : entity work.four_bit_reg
            port map(
                d=>d,
                clk=>clk,
                q=>q,
                q_bar=>q_bar
            );
        process
            begin

                d <= "0000"; clk <= '0';
                wait for 10 ns;

                d <= "1010";
                wait for 10 ns;

                clk <= '1';             -- Q = 1010
                wait for 10 ns;

                d <= "0101";            -- Q holds 1010
                wait for 10 ns;

                clk <= '0';             -- Q holds 1010
                wait for 10 ns;

                clk <= '1';             -- Q = 0101
                wait for 10 ns;

                d <= "1111";            -- Q holds 0101
                wait for 10 ns;

                clk <= '0';             -- Q holds 0101
                wait for 10 ns;

                clk <= '1';             -- Q = 1111
                wait for 10 ns;

                d <= "0000";            -- Q holds 1111
                wait for 10 ns;

                clk <= '0';             -- Q holds 1111
                wait for 10 ns;

                clk <= '1';             -- Q = 0000
                wait for 10 ns;

                wait;

            end process;
    end architecture sim;

