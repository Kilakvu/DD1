 
library ieee;
use ieee.std_logic_1164.all;
use ieee.std_logic_unsigned.all;

entity NA_4_conf_tb is

end entity;

architecture test of NA_4_conf_tb is

  signal umbral: std_logic_vector(1 downto 0);
  signal ent:    std_logic_vector(3 downto 0);
  signal sal:    std_logic;
  --
 
  
begin
  
  dut: entity work.NA_4_conf(rtl)
    port map ( umbral => umbral,
               ent => ent,
               sal => sal
               );

  
  process
  begin
	--PRIMERA ASIGNACION DE VALORES
	umbral <= "00";
	ent <= "0000";
	wait for 5 ns;
	umbral <= "01";
	ent <= "0110";
	wait for 5 ns;
	umbral <= "11";
	ent <= "1111";
	wait for 5 ns;
	umbral <= "00";
	ent <= "0001";
	wait for 5 ns;
	umbral <= "10";
	ent <= "0111";
	wait for 5 ns;
	umbral <= "10";
	ent <= "0001";
	wait for 5 ns;
	umbral <= "11";
	ent <= "1100";
	
    wait;
  end process;
end test;