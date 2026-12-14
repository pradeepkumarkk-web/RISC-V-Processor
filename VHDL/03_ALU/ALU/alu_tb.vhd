library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;

entity alu_tb is
    end entity alu_tb;

architecture sim of alu_tb is
    constant WIDTH : positive :=32;
    signal a : std_logic_vector(WIDTH-1 downto 0):=(others=>'0');
    signal b : std_logic_vector(WIDTH-1 downto 0):=(others=>'0');
    signal alu_control : std_logic_vector(3 downto 0):=(others=>'0');
    signal result : std_logic_vector(WIDTH-1 downto 0);
    signal zero : std_logic;

    begin

        DUT : entity work.alu
        port map(
            a =>a,
            b =>b,
            alu_control => alu_control,
            result => result,
            zero => zero
        );

        stimulus : process

    begin
        -- Test case 1: ADD
        a <= x"00000005";
        b <= x"00000003";
        alu_control <= "0000";

        wait for 10 ns;

        assert (result = x"00000008" and zero = '0')
            report "Test case 1 failed"
            severity error;


        -- Test case 2: ADD zero operands
        a <= x"00000000";
        b <= x"00000000";
        alu_control <= "0000";

        wait for 10 ns;

        assert (result = x"00000000" and zero = '1')
            report "Test case 2 failed"
            severity error;


        -- Test case 3: ADD unsigned overflow
        a <= x"FFFFFFFF";
        b <= x"00000001";
        alu_control <= "0000";

        wait for 10 ns;

        assert (result = x"00000000" and zero = '1')
            report "Test case 3 failed"
            severity error;


        -- Test case 4: ADD signed overflow
        a <= x"7FFFFFFF";
        b <= x"00000001";
        alu_control <= "0000";

        wait for 10 ns;

        assert (result = x"80000000" and zero = '0')
            report "Test case 4 failed"
            severity error;


        -- Test case 5: SUB
        a <= x"00000008";
        b <= x"00000003";
        alu_control <= "0001";

        wait for 10 ns;

        assert (result = x"00000005" and zero = '0')
            report "Test case 5 failed"
            severity error;


        -- Test case 6: SUB equal operands
        a <= x"00000005";
        b <= x"00000005";
        alu_control <= "0001";

        wait for 10 ns;

        assert (result = x"00000000" and zero = '1')
            report "Test case 6 failed"
            severity error;


        -- Test case 7: SUB negative result
        a <= x"00000003";
        b <= x"00000005";
        alu_control <= "0001";

        wait for 10 ns;

        assert (result = x"FFFFFFFE" and zero = '0')
            report "Test case 7 failed"
            severity error;


        -- Test case 8: SUB signed overflow
        a <= x"80000000";
        b <= x"00000001";
        alu_control <= "0001";

        wait for 10 ns;

        assert (result = x"7FFFFFFF" and zero = '0')
            report "Test case 8 failed"
            severity error;


        -- Test case 9: AND
        a <= x"0000000A";
        b <= x"0000000C";
        alu_control <= "0010";

        wait for 10 ns;

        assert (result = x"00000008" and zero = '0')
            report "Test case 9 failed"
            severity error;


        -- Test case 10: AND complementary operands
        a <= x"AAAAAAAA";
        b <= x"55555555";
        alu_control <= "0010";

        wait for 10 ns;

        assert (result = x"00000000" and zero = '1')
            report "Test case 10 failed"
            severity error;


        -- Test case 11: OR
        a <= x"0000000A";
        b <= x"0000000C";
        alu_control <= "0011";

        wait for 10 ns;

        assert (result = x"0000000E" and zero = '0')
            report "Test case 11 failed"
            severity error;


        -- Test case 12: OR zero operands
        a <= x"00000000";
        b <= x"00000000";
        alu_control <= "0011";

        wait for 10 ns;

        assert (result = x"00000000" and zero = '1')
            report "Test case 12 failed"
            severity error;


        -- Test case 13: XOR
        a <= x"0000000A";
        b <= x"0000000C";
        alu_control <= "0100";

        wait for 10 ns;

        assert (result = x"00000006" and zero = '0')
            report "Test case 13 failed"
            severity error;


        -- Test case 14: XOR equal operands
        a <= x"FFFFFFFF";
        b <= x"FFFFFFFF";
        alu_control <= "0100";

        wait for 10 ns;

        assert (result = x"00000000" and zero = '1')
            report "Test case 14 failed"
            severity error;


        -- Test case 15: SLL
        a <= x"00000005";
        b <= x"00000001";
        alu_control <= "0101";

        wait for 10 ns;

        assert (result = x"0000000A" and zero = '0')
            report "Test case 15 failed"
            severity error;


        -- Test case 16: SLL bit shifted out
        a <= x"80000000";
        b <= x"00000001";
        alu_control <= "0101";

        wait for 10 ns;

        assert (result = x"00000000" and zero = '1')
            report "Test case 16 failed"
            severity error;


        -- Test case 17: SLL maximum shift amount
        a <= x"00000001";
        b <= x"0000001F";
        alu_control <= "0101";

        wait for 10 ns;

        assert (result = x"80000000" and zero = '0')
            report "Test case 17 failed"
            severity error;


        -- Test case 18: SRL
        a <= x"80000000";
        b <= x"00000001";
        alu_control <= "0110";

        wait for 10 ns;

        assert (result = x"40000000" and zero = '0')
            report "Test case 18 failed"
            severity error;


        -- Test case 19: SRL zero result
        a <= x"00000001";
        b <= x"00000001";
        alu_control <= "0110";

        wait for 10 ns;

        assert (result = x"00000000" and zero = '1')
            report "Test case 19 failed"
            severity error;


        -- Test case 20: SRA sign extension
        a <= x"80000000";
        b <= x"00000001";
        alu_control <= "0111";

        wait for 10 ns;

        assert (result = x"C0000000" and zero = '0')
            report "Test case 20 failed"
            severity error;


        -- Test case 21: SRA maximum shift amount
        a <= x"FFFFFFFF";
        b <= x"0000001F";
        alu_control <= "0111";

        wait for 10 ns;

        assert (result = x"FFFFFFFF" and zero = '0')
            report "Test case 21 failed"
            severity error;


        -- Test case 22: RV32I shift amount masking
        a <= x"12345678";
        b <= x"00000020";
        alu_control <= "0101";

        wait for 10 ns;

        assert (result = x"12345678" and zero = '0')
            report "Test case 22 failed"
            severity error;


        -- Test case 23: SLT positive operands
        a <= x"00000003";
        b <= x"00000005";
        alu_control <= "1000";

        wait for 10 ns;

        assert (result = x"00000001" and zero = '0')
            report "Test case 23 failed"
            severity error;


        -- Test case 24: SLT negative vs positive
        a <= x"FFFFFFFF";
        b <= x"00000001";
        alu_control <= "1000";

        wait for 10 ns;

        assert (result = x"00000001" and zero = '0')
            report "Test case 24 failed"
            severity error;


        -- Test case 25: SLT positive vs negative
        a <= x"00000001";
        b <= x"FFFFFFFF";
        alu_control <= "1000";

        wait for 10 ns;

        assert (result = x"00000000" and zero = '1')
            report "Test case 25 failed"
            severity error;


        -- Test case 26: SLTU false
        a <= x"FFFFFFFF";
        b <= x"00000001";
        alu_control <= "1001";

        wait for 10 ns;

        assert (result = x"00000000" and zero = '1')
            report "Test case 26 failed"
            severity error;


        -- Test case 27: SLTU true
        a <= x"00000001";
        b <= x"FFFFFFFF";
        alu_control <= "1001";

        wait for 10 ns;

        assert (result = x"00000001" and zero = '0')
            report "Test case 27 failed"
            severity error;


        -- Test case 28: SLTU equal operands
        a <= x"00000005";
        b <= x"00000005";
        alu_control <= "1001";

        wait for 10 ns;

        assert (result = x"00000000" and zero = '1')
            report "Test case 28 failed"
            severity error;


        -- Test case 29: Reserved control
        a <= x"FFFFFFFF";
        b <= x"00000001";
        alu_control <= "1010";

        wait for 10 ns;

        assert (result = x"00000000" and zero = '1')
            report "Test case 29 failed"
            severity error;


        -- Test case 30: Reserved control
        a <= x"FFFFFFFF";
        b <= x"00000001";
        alu_control <= "1111";

        wait for 10 ns;

        assert (result = x"00000000" and zero = '1')
            report "Test case 30 failed"
            severity error;


        report "All 30 ALU test cases passed!"
            severity note;

        wait;

        end process stimulus;
        end architecture sim;




    