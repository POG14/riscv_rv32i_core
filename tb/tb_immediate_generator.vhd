library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity tb_immediate_generator is
end entity tb_immediate_generator;

architecture bench of tb_immediate_generator is
  -- Clock period
  constant clk_period : time := 5 ns;
  -- Generics
  -- Ports
  signal ins_raw_i : std_logic_vector (31 downto 0);
  signal sel_i     : std_logic_vector (1 downto 0);
  signal ins_o     : std_logic_vector (31 downto 0);
begin

  dut : entity work.immediate_generator
  port map (
    ins_raw_i => ins_raw_i,
    sel_i     => sel_i,
    ins_o     => ins_o);

  stim_proc: process
  begin
    ----I type immediate generator (Addi with different sign)----
    -- For this case, I type is the case "00"
    --NEGATIVE SIGN (addi x21, x20, -45 -> -45 inmediate negative)
    ins_raw_I <= x"FD3A0A93"; sel_i <= "00";
    wait for 10 ns;
    assert ins_o = x"FFFFFFD3"
        report "FALLO: la solución debe ser -> addi x21, x20, -45"
        severity failure;
    --POSITIVE SIGN (addi x5, x0, 7 -> 7 inmediate positive)
    ins_raw_I <= x"00700293"; sel_i <= "00";
    wait for 10 ns;
    assert ins_o = x"00000007"
        report "FALLO: la solución debe ser -> addi x5, x0, 7"
        severity failure;
    -------------------------------------------------------------
    -----------------S type immediate generator------------------
    -- For this case, S type is the case "01"
    --POSITIVE SIGN
    ins_raw_I <= x"0062A423"; sel_i <= "01";
    wait for 10 ns;
    assert ins_o = x"00000008"
        report "FALLO: la solución debe ser -> sw x6, 8(x5)"
        severity failure;
    --NEGATIVE SIGN
    ins_raw_I <= x"FE62AC23"; sel_i <= "01";
    wait for 10 ns;
    assert ins_o = x"FFFFFFF8"
        report "FALLO: la solución debe ser -> sw x6, -8(x5)"
        severity failure;
    -------------------------------------------------------------
    -----------------B type immediate generator------------------
    -- For this case, B type is the case "10"
    --POSITIVE SIGN
    ins_raw_I <= x"00B50863"; sel_i <= "10";
    wait for 10 ns;
    assert ins_o = x"00000010"
        report "FALLO: la solución debe ser -> beq x10, x11, 16"
        severity failure;
    --NEGATIVE SIGN
    ins_raw_I <= x"FEB508E3"; sel_i <= "10";
    wait for 10 ns;
    assert ins_o = x"FFFFFFF0"
        report "FALLO: la solución debe ser -> beq x10, x11, -16"
        severity failure;
    -------------------------------------------------------------
    -----------------J type immediate generator------------------
    -- For this case, J type is the case "11"
    --POSITIVE SIGN
    ins_raw_I <= x"020000EF"; sel_i <= "11";
    wait for 10 ns;
    assert ins_o = x"00000020"
        report "FALLO: la solución debe ser -> jal x1, 32"
        severity failure;
    --NEGATIVE SIGN
    ins_raw_I <= x"FE1FF0EF"; sel_i <= "11";
    wait for 10 ns;
    assert ins_o = x"FFFFFFE0"
        report "FALLO: la solución debe ser -> jal x1, -32"
        severity failure;
    -------------------------------------------------------------

    -- Completed final
    report "Todos los test del Generador de Inmediatos han pasado correctamente";
    wait;
  end process;  
end;                                