
library ieee;
use ieee.std_logic_1164.all;

entity tb_int_thunderbird is 
end entity;
architecture test of tb_int_thunderbird is
	signal clk: std_logic;
	signal Rst_n :  std_logic;
   -- Intermitente izquierdo (L) o derecho (R)
  	signal L  : std_logic;
  	signal R  :  std_logic;
   --- Luces izquierda
   	signal LA: std_logic;
   	signal LB:  std_logic;
   	signal LC:  std_logic;
   -- Luces derecha
  	signal RA: std_logic;
   	signal RB:  std_logic;
   	signal RC:  std_logic;

	constant T_CLK: time:= 100 ns;
begin
dut: entity work.int_thunderbird(rtl)
     port map(
		clk => clk,
		Rst_n => Rst_n,
		L => L,
		R => R,
		LA => LA,
		LB => LB,
		LC => LC,
		RA => RA,
		RB => RB,
		RC => RC

);
process
begin
  clk <= '0';
  wait for T_CLK/2;
  clk <= '1';
  wait for T_CLK/2;
end process;

process
begin
Rst_n <= '0';
wait for T_CLK;
Rst_n <= '1';
R<= '1';
wait for 10*T_CLK;
R<= '0';
L<= '1';
wait for 10*T_CLK;
L<= '0';
wait for 10*T_CLK;
L<= '1';
R<= '1';
wait for 10*T_CLK;
L<= '0';
wait for 10*T_CLK;
L<= '1';
R<= '1';
wait for 10*T_CLK;
L<= '0';
R<= '1';
wait for 10*T_CLK;

wait;
end process;

end test;