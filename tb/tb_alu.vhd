
library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity alu_tb is
end;

architecture bench of alu_tb is
  -- Clock period
  constant clk_period : time := 5 ns;
  -- Generics
  -- Ports
  signal a_i          : std_logic_vector (31 downto 0);
  signal b_i          : std_logic_vector (31 downto 0);
  signal alu_op_i     : std_logic_vector (2 downto 0);
  signal alu_result_o : std_logic_vector (31 downto 0);
  signal zero_o       : std_logic;
begin

  alu_inst : entity work.alu
  port map (
    a_i => a_i,
    b_i => b_i,
    alu_op_i => alu_op_i,
    alu_result_o => alu_result_o,
    zero_o => zero_o);

stim_proc: process
begin
    --Case 1 of Alu_result-> "000" (add)
    a_i <= x"00000010"; --16
    b_i <= x"00000011"; --17
    alu_op_i <= "000";
    wait for 10 ns;
    assert alu_result_o = x"00000021" --33
        report "FAILED-1: The result should be 33 in hexadecimal"
        severity error;
    --Case 2 of Alu_result-> "001" (subtract)
    wait for 10 ns;
    alu_op_i <= "001";
    wait for 10 ns;
    assert signed(alu_result_o) = -1
        report "FAILED-2: The result should be -1 in hexadecimal"
        severity error;
    --Case 3 of Alu_result-> "010" (And Gate)
    wait for 10 ns;
    alu_op_i <= "010";
    wait for 10 ns;
    assert alu_result_o = x"00000010" --16
        report "FAILED-3: The result should be 16 in hexadecimal"
        severity error;
    --Case 4 of Alu_result-> "011" (Or Gate)
    wait for 10 ns;
    alu_op_i <= "011";
    wait for 10 ns;
    assert alu_result_o = x"00000011" --17
        report "FAILED-4: The result should be 17 in hexadecimal"
        severity error; 
    --Case 5 of Alu_result-> "100" (Xor Gate)
    wait for 10 ns;
    alu_op_i <= "100";
    wait for 10 ns;
    assert alu_result_o = x"00000001" --1
        report "FAILED-5: The result should be 1 in hexadecimal"
        severity error;
    
    
    --Case 6 of Alu_result-> "101" (SLT)
    a_i <= x"FFFFFFFF"; --caso trampa: -1 en signed
    b_i <= x"00000001";
    wait for 10 ns;
    alu_op_i <= "101";
    wait for 10 ns;
    assert signed(alu_result_o) = 1 
        report "FAILED-6: The result should be 1 in hexadecimal"
        severity error;
    --Case 7 of Alu_result-> "110" (SLTU)
    wait for 10 ns;
    alu_op_i <= "110";
    wait for 10 ns;
    assert unsigned(alu_result_o) = 0
        report "FAILED-7: The result should be 0 in hexadecimal"
        severity error;
    
    -------------Zero Case-----------
    --Case 1 of Alu_result-> "000" (add)
    a_i <= x"00000010"; --16
    b_i <= x"00000010"; --16
    alu_op_i <= "000";
    wait for 10 ns;
    assert alu_result_o = x"00000020" --32
        report "FAILED-8: The result should be 32 in hexadecimal"
        severity error;
    --Case 2 of Alu_result-> "001" (subtract)
    wait for 10 ns;
    alu_op_i <= "001";
    wait for 10 ns;
    assert alu_result_o = x"00000000" and zero_o = '1'
        report "FAILED-9: The result should be 0 in hexadecimal and zero signal activated"
        severity error;
    --Case 1
    wait for 10 ns;
    alu_op_i <= "000";
    wait for 10 ns;
    assert alu_result_o = x"00000020" and zero_o = '0'
        report "FAILED-10: The result should be 32 in hexadecimal and zero signal desactivated"
        severity error;
    ---------------------------------

    --Completed final
    report "All test of ALU has been pased good";
    wait;
end process stim_proc;
-- clk <= not clk after clk_period/2;
end;