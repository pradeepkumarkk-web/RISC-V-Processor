library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;

entity sr_latch is
    port(

        s : in std_logic;
        r : in std_logic;
        q : out std_logic;
        q_bar : out std_logic
    );
end entity sr_latch;

    architecture behavioral of sr_latch is

        signal q_int : std_logic;
        signal q_bar_int : std_logic;
        begin
              q_int <= r nor q_bar_int;
              q_bar_int <= s nor q_int;

              q <= q_int;
              q_bar <= q_bar_int;
    end architecture behavioral;

