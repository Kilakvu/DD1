library ieee;
use ieee.std_logic_1164.all;
use ieee.std_logic_unsigned.all;

entity test_divisores is
end entity;

architecture test of test_divisores is
  
  signal clk:     std_logic;
  signal nRst:    std_logic;
  signal sel: std_logic;
  signal LED: std_logic;
  
  signal end_simulation: boolean := false;
  
  -- modifique la siguiente constante para un reloj de 12 MHz
  constant T_clk: time := 100 ms;
  
begin
dut: entity Work.divisores(rtl)
     port map(clk     => clk,
              nRst    => nRst,
              sel => sel,
              LED => LED);
              
-- reloj de 12 MHz
process
begin
  clk <= '0';
  wait for T_clk/2;
  clk <= '1';
  wait for T_clk/2;  
  if end_simulation = true then
    wait;
  end if;
end process;

-- Secuencia de test
process
begin
  -- Secuencia de reset
  wait until clk'event and clk = '1';
  wait until clk'event and clk = '1';
  nRst <= '1';                         -- Reset inactivo
  wait until clk'event and clk = '1';
  nRst <= '0';                         -- Reset activo
  wait until clk'event and clk = '1';
  wait until clk'event and clk = '1';
  nRst <= '1';                         -- Reset inactivo
  --Fin de secuencia de reset
  wait for 60*T_CLK;
  wait until clk'event and clk = '1';
  -- Complete el test para que puedan observarse
  -- 5 períodos de reloj ed la salida f_out_2
 end_simulation <= true; 
 assert(false) report "FIN" severity failure;
 
 
 
 
  
end process;

end test;
