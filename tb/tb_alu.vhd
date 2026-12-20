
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
        severity failure;
    --Case 2 of Alu_result-> "001" (subtract)
    wait for 10 ns;
    alu_op_i <= "001";
    wait for 10 ns;
    assert signed(alu_result_o) = -1
    report "FAILED-2: The result should be -1 in hexadecimal"
        severity failure;  

    --Completed final
    report "All test of ALU has been pased good";
    wait;
end process stim_proc;
-- clk <= not clk after clk_period/2;
end;