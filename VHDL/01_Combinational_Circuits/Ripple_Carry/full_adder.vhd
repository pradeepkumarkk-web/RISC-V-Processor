library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;

entity full_adder is
    port(
        a: in std_logic;
        b: in std_logic;
        cin: in std_logic;
        sum: out std_logic;
        cout: out std_logic
    );
end entity full_adder;

architecture behavioral of full_adder is
    begin
        sum <= (a xor b xor cin);
        cout <= (a and b) or ( (a xor b) and cin);
    end architecture behavioral;
