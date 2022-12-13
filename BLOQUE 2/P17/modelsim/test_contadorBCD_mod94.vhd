library ieee;
use ieee.std_logic_1164.all;
use ieee.std_logic_unsigned.all;

entity test_contadorBCD_mod94 is
end entity;

architecture test of test_contadorBCD_mod94 is
 signal nRst: std_logic;
 signal clk:  std_logic;
 signal ena:  std_logic;
 signal U:    std_logic_vector(3 downto 0);
 signal D:    std_logic_vector(3 downto 0);
 
 constant T_CLK: time:=  100 ns;
 
begin

dut: entity Work.contadorBCD_mod94(rtl)
 port map(
          nRst => nRst,
		  clk => clk,
		  ena => ena,
		  U => U,
		  D => D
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
 nRst <= '0';
 ena <= '0';
 
 wait until clk = '1' and clk'event;
 wait until clk = '1' and clk'event; 
 
 nRst <= '1';
 
 --Comprobar que no pasa nada con ena desactivada
  wait for 5*T_CLK;
  wait until clk = '1' and clk'event;
  
 --Activar ena
 ena <= '1'; 
 wait for 200*T_CLK;
 wait until clk = '1' and clk'event;
 
 ena <= '0'; 
 wait for 10*T_CLK;
 wait until clk = '1' and clk'event;
 
 ena <= '1'; 
 wait for 100*T_CLK;
 wait until clk = '1' and clk'event;
 
 assert false report "acabo" severity failure;
 end process;
end test;
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 

