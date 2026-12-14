library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;

entity shift_operations is
    generic(
        WIDTH : positive :=32
    );
    port(
        a : in std_logic_vector(WIDTH-1 downto 0);
        b : in std_logic_vector(WIDTH-1 downto 0);
        sll_out : out std_logic_vector(WIDTH-1 downto 0);
        srl_out : out std_logic_vector(WIDTH-1 downto 0);
        sra_out : out std_logic_vector(WIDTH-1 downto 0)
    );
    end entity shift_operations;


    architecture sim of shift_operations is
        signal shift_amount : natural range 0 to 31;
        begin
            shift_amount <= to_integer(unsigned(b(4 downto 0)));
            sll_out <= std_logic_vector(shift_left(unsigned(a),shift_amount));
            srl_out <= std_logic_vector(shift_right(unsigned(a),shift_amount));
            sra_out <= std_logic_vector(shift_right(signed(a),shift_amount));
    end architecture sim;