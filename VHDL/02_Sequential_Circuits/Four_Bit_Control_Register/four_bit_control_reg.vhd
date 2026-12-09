library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;

entity four_bit_control_reg is
    port(
        d : in std_logic_vector(3 downto 0);
        clk : in std_logic;
        en : in std_logic;
        rst : in std_logic;
        q : out std_logic_vector(3 downto 0);
        q_bar : out std_logic_vector(3 downto 0)
    );
end entity four_bit_control_reg;

architecture behavioral of four_bit_control_reg is
    begin
        process (clk)
        begin
            if rising_edge(clk) then

                if rst='1' then
                    q<="0000";
                    q_bar <= "1111";
                elsif en='1' then
                    q<=d;
                    q_bar<= not d;
                end if;
            end if;
        end process;
end architecture behavioral;
