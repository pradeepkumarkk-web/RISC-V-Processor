library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;

entity mux_4X1 is
    port(

        a : in std_logic;
        b : in std_logic;
        c : in std_logic;
        d : in std_logic;
        s1 : in std_logic;
        s2 : in std_logic;
        y : out std_logic
        
    );
end entity mux_4X1;

architecture behavioral of mux_4X1 is
    begin
          y <= ((not s1 and not s2 and a) or (not s1 and s2 and b) or (s1 and not s2 and c) or (s1 and s2 and d));
    end architecture behavioral;
    