 library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;

entity mux_2X1 is
    port(
        a : in std_logic;
        b : in std_logic;
        s : in std_logic;
        y : out std_logic
    );
end entity mux_2X1;

architecture behavioral of mux_2X1 is
    begin
        y <= ((a and s) or (b and (not s)) );

end architecture behavioral;



