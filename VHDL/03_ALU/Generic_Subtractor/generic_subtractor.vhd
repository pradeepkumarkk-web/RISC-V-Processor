library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;

entity generic_subtractor is
        generic(
            WIDTH : positive :=32
        );

        port(
            a : in std_logic_vector(WIDTH-1 downto 0);
            b : in std_logic_vector(WIDTH-1 downto 0);
            bin : in std_logic;
            diff : out std_logic_vector(WIDTH-1 downto 0);
            borrow : out std_logic
        );

        end entity generic_subtractor;

architecture sim of generic_subtractor is
        signal temp : unsigned(WIDTH downto 0);
        begin
        temp <= resize(unsigned(a), WIDTH+1) -
        resize(unsigned(b), WIDTH+1) -
        unsigned'(0 => bin);
        diff <= std_logic_vector(temp(WIDTH-1 downto 0));
        borrow <= temp(WIDTH);
    end architecture sim;