library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;

entity d_ff_beh is
    port(
        d : in std_logic;
        clk : in std_logic;
        q : out std_logic;
        q_bar : out std_logic
    );
end entity d_ff_beh;

architecture sim of d_ff_beh is

    begin
    process(clk)
    begin
        if rising_edge(clk) then

            q<=d;
            q_bar <= not d;
        end if;
    end process;
        end architecture sim;

