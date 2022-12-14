library ieee;
use ieee.std_logic_1164.all;
use ieee.std_logic_unsigned.all;

entity segundero_tb is
end entity;

architecture test of segundero_tb is
	signal clk:        std_logic;
	signal nRst:       std_logic;
	signal nreset:     std_logic;
	signal ena:        std_logic;
	signal Q:     std_logic_vector(7 downto 0);
	constant T_CLK: time:= 100 ns;
begin
dut: entity work.segundero(rtl)

port map (clk => clk,
	  nRst => nRst,
	  nreset => nreset,
	  ena => ena,
	  Q => Q);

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
wait until clk'event and clk = '1';  
wait until clk'event and clk = '1';  
nRst <= '0';                       
wait until clk'event and clk = '1';
nRst <= '1';                       -- Activacion de reset => flip-flops inicializados
wait until clk'event and clk = '1';         
nreset<='1';			--Activacion del reset del segundero.
ena<='1';			--ENA: empieza a contar durante 70 ciclos de reloj
wait for 70*T_CLK;
wait until clk'event and clk = '1';  
ena<='0';			--ENA: deja de contar durante 5 ciclos
wait for 5*T_CLK;
wait until clk'event and clk = '1';  
ena<='1';			--Vuelve a contar 20 ciclos
wait for 20*T_CLK;
wait until clk'event and clk = '1';  
nreset<='0';			--reseteamos el segundero y esperamos 8 ciclos reseteado
wait for 8*T_CLK;
wait until clk'event and clk = '1';  
nreset<='1';			--dejamos que vuelva a contar durante 20 ciclos
wait for 20*T_CLK;
wait until clk'event and clk = '1';  
wait;
end process;

end test;