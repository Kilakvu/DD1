--Test-Bench Decodificador BCD a 7 segmentos

--Cláusulas de visibilidad
library ieee;
use ieee.std_logic_1164.all;

--Declaración de Entidad sin puertos
entity tb_decodBCD7seg is
end entity;

--Declaración de señales
architecture test of tb_decodBCD7seg is
  signal digBCD: std_logic_vector(3 downto 0); --ENTRADA
  signal segDisp: std_logic_vector(6 downto 0); --SALIDA
begin

--Modelo a verificar: DECODIFICADOR BCD a 7 SEGMENTOS
  dut: entity Work.decodBCD7seg(rtl)
      port map(digBCD => digBCD,
              segDisp => segDisp);

--Generación de estímulos. 
process
  begin
  digBCD <= "0000"; --T = 0 ns
  wait for 100 ns;
  digBCD <= "0001"; --T = 100 ns
  wait for 100 ns;
  digBCD <= "0010"; --T = 200 ns
  wait for 100 ns;
  digBCD <= "0011"; --T = 300 ns
  wait for 100 ns;
  digBCD <= "0100"; --T = 400 ns
  wait for 100 ns;
  digBCD <= "0101"; --T = 500 ns
  wait for 100 ns;
  digBCD <= "0110"; --T = 600 ns
  wait for 100 ns;
  digBCD <= "0111"; --T = 700 ns
  wait for 100 ns;
  digBCD <= "1000"; --T = 800 ns
  wait for 100 ns;
  digBCD <= "1001"; --T = 900 ns
  wait for 100 ns;
  digBCD <= "1010"; --T = 1000 ns
  wait for 100 ns;
  digBCD <= "1011"; --T = 1100 ns
  wait for 100 ns;
  digBCD <= "1100"; --T = 1200 ns
  wait for 100 ns;
  digBCD <= "1101"; --T = 1300 ns
  wait for 100 ns;
  digBCD <= "1110"; --T = 1400 ns
  wait for 100 ns;
  digBCD <= "1111"; --T = 1500 ns
  wait;
end process;

end test;
  
  
  
               
      
            
