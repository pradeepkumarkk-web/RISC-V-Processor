library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;

entity logical_operations is
    generic(
        WIDTH : positive :=32
    );
    port(
    a : in std_logic_vector (WIDTH-1 downto 0);
    b : in std_logic_vector (WIDTH-1 downto 0);
    and_out : out std_logic_vector (WIDTH-1 downto 0);
    or_out : out std_logic_vector (WIDTH-1 downto 0);
    xor_out : out std_logic_vector (WIDTH-1 downto 0)
    );
end entity logical_operations;

architecture sim of logical_operations is
    begin
        and_out <= a and b;
        or_out <= a or b;
        xor_out <= a xor b;
    end architecture sim;