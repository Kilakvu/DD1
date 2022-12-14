 
library ieee;
use ieee.std_logic_1164.all;
use ieee.std_logic_unsigned.all;

entity NA_32_seq_conf_tb is

end entity;

architecture test of NA_32_seq_conf_tb is

  signal clk: std_logic;
  signal nRST: std_logic;
  signal START: std_logic;
  signal UMBRAL: std_logic_vector(4 downto 0);
  signal ENT:    std_logic_vector(31 downto 0);
  signal FIN:	 std_logic;
  signal SAL:	 std_Logic;
  --
 constant T_CLK: time:= 100 ns;
  
begin
  
  dut: entity work.NA_32_seq_conf(rtl)
    port map ( clk => clk,
               nRST => nRST,
               START => START,
               UMBRAL => UMBRAL,
               ENT => ENT,
               FIN => FIN,
               SAL => SAL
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
	nRST <= '1';
	UMBRAL <= "00000";
	ENT<= "00000000000000000000000000000000";
	START<= '0';
	--INICIALIZAMOS LAS SEÑALES
	wait for T_CLK;
	UMBRAL <= "00110";
	wait for 10*T_CLK;
	report "ARRANCAMOS EL MODELO";
	--ACTIVAMOS RESET ASINCRONO
	nRST <= '0';
	wait for T_CLK;
	wait for T_CLK;
	START<= '1';
	--HABILITACION REGISTRO DEPLAZAMIENTO
	ENT<= "00000000010000001100000000000001"; --ENTRADA CON 4 BITS A '1'
	wait for 20*T_CLK;
	wait until FIN <= '1';			  --ESPERAMOS AL FIN DE LA CUENTA DE BITS A '1'
	report "NUMERO DE UNOS CONTADOS";
	--CAMBIAMOS DE UMBRAL
	UMBRAL <= "00010";				
	wait for 20*T_CLK;
	wait until FIN <= '1';			--ESPERAMOS AL FIN DE LA CUENTA DE BITS A '1'
	report "NUMERO DE UNOS CONTADOS";
    wait;
  end process;
end test;