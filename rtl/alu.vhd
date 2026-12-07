library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity alu is
    port (
        a_i          : in std_logic_vector (31 downto 0);
        b_i          : in std_logic_vector (31 downto 0); --Done from alu_src mux, register or immediate
        alu_op_i     : in std_logic_vector (2 downto 0);
        alu_result_o : out std_logic_vector (31 downto 0); 
        zero_o       : out std_logic); --zero flag (result of ALU is 0)
end entity alu;

architecture rtl of alu is
    signal s_alu_result : std_logic_vector (31 downto 0) := (others => '0');
begin
    --Define of zero_o
    alu_result_o <= s_alu_result;
    zero_o <= '1' when (s_alu_result = (others => '0')) else '0';
    
    --Mux (alu)
    p_alu: process (a_i, b_i, alu_op_i)
    begin
        case alu_op_i is
            when "000" => s_alu_result <= std_logic_vector (signed(a_i) + signed(b_i));
            when "001" => s_alu_result <= std_logic_vector (signed(a_i) - signed(b_i));
            when "010" => s_alu_result <= std_logic_vector (a_i and b_i); 
            when "011" => s_alu_result <= std_logic_vector (a_i or b_i);
            when "100" => s_alu_result <= std_logic_vector (a_i xor b_i);
            when "101" => if signed(a_i) < signed(b_i) then --SLT
                                s_alu_result <= x"00000001";
                            else 
                                s_alu_result <= (others => '0');
                            end if;
            when "110" => if unsigned(a_i) < unsigned(b_i) then --SLTU
                                s_alu_result <= x"FFFFFFFF";
                            else 
                                s_alu_result <= (others => '0');
                            end if;
            when others => s_alu_result <= (others => '0');
        end case;
    end process p_alu;
end architecture rtl;