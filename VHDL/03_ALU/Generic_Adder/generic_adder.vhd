library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;



entity generic_adder is

    generic(
    WIDTH : positive := 32
    );

    port(
        a : in std_logic_vector(WIDTH-1 downto 0);
        b : in std_logic_vector(WIDTH-1 downto 0);
        cin : in std_logic;
        sum : out std_logic_vector (WIDTH-1 downto 0);
        carry : out std_logic
    );

end entity generic_adder;

architecture sim of generic_adder is
    signal temp : unsigned (WIDTH downto 0);

    begin
        temp <= resize(unsigned(a), WIDTH+1) +
                resize(unsigned(b), WIDTH+1) +
                unsigned'(0=>cin);

        sum <= std_logic_vector(temp(WIDTH-1 downto 0));
        carry <= temp(WIDTH);
                
    end architecture sim;

        
            