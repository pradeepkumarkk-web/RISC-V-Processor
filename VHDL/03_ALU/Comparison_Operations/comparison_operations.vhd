library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;

entity comparison_operations is
    generic(
        WIDTH : positive :=32
    );
    port(
        a : in std_logic_vector(WIDTH-1 downto 0);
        b : in std_logic_vector(WIDTH-1 downto 0);
        slt_out : out std_logic_vector(WIDTH-1 downto 0);
        sltu_out : out std_logic_vector(WIDTH-1 downto 0)
    );
end entity comparison_operations;

architecture sim of comparison_operations is
    begin
        slt_out <= std_logic_vector(to_unsigned(1,WIDTH)) 
        when signed(a) < signed(b)
        else (others=>'0');

        sltu_out <= std_logic_vector(to_unsigned(1,WIDTH)) 
        when unsigned (a) < unsigned(b)
        else (others=>'0');
    end architecture sim;
