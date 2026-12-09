library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;

entity four_bit_control_reg_tb is
end entity four_bit_control_reg_tb;

architecture sim of four_bit_control_reg_tb is
    signal d: std_logic_vector(3 downto 0):= "0000";
    signal clk: std_logic :='0';
    signal en: std_logic :='0';
    signal rst: std_logic :='0';
    signal q: std_logic_vector(3 downto 0):= "0000";
    signal q_bar: std_logic_vector(3 downto 0):= "0000";
    begin
        DUT : entity work.four_bit_control_reg
            port map(
                d=>d,
                clk=>clk,
                q=>q,
                q_bar=>q_bar,
                en =>en,
                rst =>rst
            );
            process
            begin

                -- Initial condition
                d <= "1010"; clk <= '0';
                en <= '0'; rst <= '1';
                wait for 10 ns;

                -- Reset: Q = 0000
                clk <= '1';
                wait for 10 ns;

                clk <= '0'; en <= '1'; rst <= '0';
                wait for 10 ns;

                -- Store data: Q = 1010
                clk <= '1';
                wait for 10 ns;

                -- Input changes: Q holds 1010
                d <= "0101";
                wait for 10 ns;

                clk <= '0'; en <= '0';
                wait for 10 ns;

                -- Enable disabled: Q holds 1010
                clk <= '1';
                wait for 10 ns;

                clk <= '0'; en <= '1';
                wait for 10 ns;

                -- Enable active: Q = 0101
                clk <= '1';
                wait for 10 ns;

                -- Reset without rising edge: Q holds 0101
                d <= "1111"; rst <= '1';
                wait for 10 ns;

                -- Falling edge: Q holds 0101
                clk <= '0';
                wait for 10 ns;

                -- Reset priority over enable: Q = 0000
                clk <= '1';
                wait for 10 ns;

                clk <= '0'; rst <= '0';
                wait for 10 ns;

                -- Store data after reset: Q = 1111
                clk <= '1';
                wait for 10 ns;

                clk <= '0'; en <= '0'; rst <= '1';
                wait for 10 ns;

                -- Reset with enable disabled: Q = 0000
                clk <= '1';
                wait for 10 ns;

                wait;

            end process;
    end architecture sim;

