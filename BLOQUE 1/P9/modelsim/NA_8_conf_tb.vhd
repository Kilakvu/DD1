 
library ieee;
use ieee.std_logic_1164.all;
use ieee.std_logic_unsigned.all;

entity NA_8_conf_tb is

end entity;

architecture test of NA_8_conf_tb is

  signal umbral: std_logic_vector(2 downto 0);
  signal ent:    std_logic_vector(7 downto 0);
  signal sal:    std_logic;
  --
 
  
begin
  
  dut: entity work.NA_8_conf(rtl)
    port map ( umbral => umbral,
               ent => ent,
               sal => sal
               );

  
  process
  begin
	--PRIMERA ASIGNACION DE VALORES
	umbral <= "000";
	ent <= "00000000";
	wait for 5 ns;
	umbral <= "010";
	ent <= "01100000";	 --2
	report "NUMERO DE UNOS MENOR QUE EL VALOR DE UMBRAL";
	wait for 5 ns;
	umbral <= "100";
	ent <= "11110000";	--4
	report "NUMERO DE UNOS MENOR QUE EL VALOR DE UMBRAL";
	wait for 5 ns;
	umbral <= "000";
	ent <= "00010000";	--1
	report "NUMERO DE UNOS MENOR QUE EL VALOR DE UMBRAL";
	wait for 5 ns;
	umbral <= "100";
	ent <= "00000111";	--3
	report "NUMERO DE UNOS MENOR QUE EL VALOR DE UMBRAL";
	wait for 5 ns;
	umbral <= "100";
	ent <= "11000001";	--3
	report "NUMERO DE UNOS MENOR QUE EL VALOR DE UMBRAL";
	wait for 5 ns;
	umbral <= "111";
	ent <= "11111111";	--8
	report "NUMERO DE UNOS MAYOR QUE EL VALOR DE UMBRAL";
	wait for 5 ns;
	umbral <= "101";
	ent <= "11110111";	--7
	report "NUMERO DE UNOS MAYOR QUE EL VALOR DE UMBRAL";
	
    wait;
  end process;
end test;