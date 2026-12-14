library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;

entity alu is
    generic(
        WIDTH : positive :=32
    );
    port(
        a : in std_logic_vector(WIDTH-1 downto 0);
        b : in std_logic_vector(WIDTH-1 downto 0);
        alu_control : in std_logic_vector(3 downto 0);
        result : out std_logic_vector(WIDTH-1 downto 0);
        zero : out std_logic
    );
end entity alu;

architecture sim of alu is
    signal add_result : std_logic_vector(WIDTH-1 downto 0);
    signal sub_result : std_logic_vector(WIDTH-1 downto 0);
    signal or_result : std_logic_vector(WIDTH-1 downto 0);
    signal and_result : std_logic_vector(WIDTH-1 downto 0);
    signal xor_result : std_logic_vector(WIDTH-1 downto 0);
    signal sll_result : std_logic_vector(WIDTH-1 downto 0);
    signal srl_result : std_logic_vector(WIDTH-1 downto 0);
    signal sra_result : std_logic_vector(WIDTH-1 downto 0);
    signal slt_result : std_logic_vector(WIDTH-1 downto 0);
    signal sltu_result : std_logic_vector(WIDTH-1 downto 0);
    signal result_int : std_logic_vector(WIDTH-1 downto 0);

    begin

         ADDER : entity work.generic_adder
         generic map(
            WIDTH => WIDTH
         )
         port map(
            a => a,
            b => b,
            cin => '0',
            sum => add_result,
            carry => open
         );

         SUBTRACTOR : entity work.generic_subtractor
         generic map(
            WIDTH => WIDTH
         )
         port map(
            a => a,
            b => b,
            bin => '0',
            diff => sub_result,
            borrow => open
         );
         
         LOGIC : entity work.logical_operations
         generic map(
            WIDTH => WIDTH
         )
         port map(
            a => a,
            b => b,
            and_out => and_result,
            or_out => or_result,
            xor_out => xor_result
         );

         SHIFTER : entity work.shift_operations
         generic map(
            WIDTH => WIDTH
         )
         port map(
            a => a,
            b => b,
            sll_out => sll_result,
            srl_out => srl_result,
            sra_out => sra_result
         );

         COMPARATOR : entity work.comparison_operations
         generic map(
            WIDTH => WIDTH
         )
         port map(
            a => a,
            b => b,
            slt_out => slt_result,
            sltu_out => sltu_result
         );

         with alu_control select
            result_int <= add_result when "0000",
                    sub_result when "0001",
                    and_result when "0010",
                    or_result when "0011",
                    xor_result when "0100",
                    sll_result when "0101",
                    srl_result when "0110",
                    sra_result when "0111",
                    slt_result when "1000",
                    sltu_result when "1001",
                    (others =>'0') when others;
        result <= result_int;

        zero <= '1' when  result_int = std_logic_vector(to_unsigned(0,WIDTH))
                    else '0';
    end architecture sim;







