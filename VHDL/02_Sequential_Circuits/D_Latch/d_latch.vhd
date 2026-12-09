library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;

entity d_latch is
    port(
        d : in std_logic;
        en : in std_logic;
        q: out std_logic;
        q_bar : out std_logic
    );
end entity d_latch;

architecture behavioral of d_latch is
     
    signal s, r : std_logic;
    begin

    s <= d and en;
    r <= (not d) and en;

    DUT : entity work.sr_latch
    port map(
        s=>s,
        r=>r,
        q=>q,
        q_bar=>q_bar
    );
end architecture behavioral;