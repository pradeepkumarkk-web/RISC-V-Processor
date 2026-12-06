library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;

entity ripple_carry is
    port(
        a: in std_logic_vector(3 downto 0);
        b: in std_logic_vector(3 downto 0);
        cin: in std_logic;
        sum: out std_logic_vector(3 downto 0);
        carry: out std_logic
        
    );
end entity ripple_carry;

architecture behavioral of ripple_carry is

    signal c1,c2,c3: std_logic;
    
    begin
        FA0 : entity work.full_adder
        port map(
        a => a(0),
        b => b(0),
        cin => cin,
        sum => sum(0),
        cout => c1
        );

        FA1 : entity work.full_adder
        port map(
            a => a(1),
            b => b(1),
            cin => c1,
            sum=>sum(1),
            cout=>c2
        );

        FA2 : entity work.full_adder
        port map(
            a => a(2),
            b => b(2),
            cin => c2,
            sum => sum(2),
            cout => c3
        );

        FA3 : entity work.full_adder
        port map(
            a => a(3),
            b => b(3),
            cin => c3,
            sum => sum(3),
            cout => carry
        );

end architecture behavioral;

