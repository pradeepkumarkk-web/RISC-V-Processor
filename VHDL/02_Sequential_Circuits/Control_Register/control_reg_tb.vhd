library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;

entity control_reg_tb is
end entity control_reg_tb;

architecture sim of control_reg_tb is

    constant WIDTH : positive := 32;
    signal d: std_logic_vector(WIDTH-1 downto 0):= (others=>'0');
    signal clk: std_logic :='0';
    signal en: std_logic :='0';
    signal rst: std_logic :='0';
    signal q: std_logic_vector(WIDTH-1 downto 0):= (others=>'0');
    signal q_bar: std_logic_vector(WIDTH-1 downto 0):= (others=>'0');
    begin
        
        DUT : entity work.control_reg
            generic map(
            WIDTH => WIDTH
        )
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
                d <= x"AAAAAAAA"; clk <= '0';
                en <= '0'; rst <= '1';
                wait for 10 ns;

                -- Reset: Q = 00000000
                clk <= '1';
                wait for 10 ns;

                clk <= '0'; en <= '1'; rst <= '0';
                wait for 10 ns;

                -- Store data: Q = AAAAAAAA
                clk <= '1';
                wait for 10 ns;

                -- Change input: Q holds AAAAAAAA
                d <= x"55555555";
                wait for 10 ns;

                clk <= '0'; en <= '0';
                wait for 10 ns;

                -- Enable disabled: Q holds AAAAAAAA
                clk <= '1';
                wait for 10 ns;

                clk <= '0'; en <= '1';
                wait for 10 ns;

                -- Store data: Q = 55555555
                clk <= '1';
                wait for 10 ns;

                -- Synchronous reset: Q holds 55555555
                d <= x"FFFFFFFF"; rst <= '1';
                wait for 10 ns;

                clk <= '0';
                wait for 10 ns;

                -- Reset priority: Q = 00000000
                clk <= '1';
                wait for 10 ns;

                clk <= '0'; rst <= '0';
                wait for 10 ns;

                -- Store all ones: Q = FFFFFFFF
                clk <= '1';
                wait for 10 ns;

                clk <= '0'; d <= x"80000000";
                wait for 10 ns;

                -- Verify MSB: Q = 80000000
                clk <= '1';
                wait for 10 ns;

                clk <= '0'; d <= x"00000001";
                wait for 10 ns;

                -- Verify LSB: Q = 00000001
                clk <= '1';
                wait for 10 ns;

                clk <= '0'; en <= '0'; rst <= '1';
                wait for 10 ns;

                -- Reset without enable: Q = 00000000
                clk <= '1';
                wait for 10 ns;

                wait;

            end process;
    end architecture sim;

