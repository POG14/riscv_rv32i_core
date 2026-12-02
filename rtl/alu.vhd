library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity alu is
    port (
        a_i          : in std_logic;
        b_i          : in std_logic; --Done from alu_src mux, register or immediate
        alu_op_i     : in std_logic;
        alu_result_o : out std_logic_vector (31 downto 0); 
        zero_o       : out std_logic); --zero flag (result of ALU is 0)
end entity alu;

architecture rtl of alu is
    signal s_result : std_logic_vector (31 downto 0) := (others => '0');
begin
    --Define of zero_o
    alu_result_o <= s_alu_result;
    zero_o <= '1' when s_alu_result = (others => '0') else '0';
    --Mux (alu)
    with alu_op_i select
        alu_result_o <= a + b    when "000",
                        a - b    when "001",
                        a and b  when "010",
                        a or b   when "011",
                        a xor b  when "100",
                        (others => '0') when others;
end architecture rtl;