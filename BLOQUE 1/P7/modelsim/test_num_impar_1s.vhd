-- Test de un circuito combinacional que detecta cuando en un dato
-- de 4 bits hay un numero impar de unos 

-- Pruebas que se realizan:
-- 1.- Test exhaustivo para todas las combinaciones de entrada

-- Version: 1.0
-- Fecha:   6-10-2020
-- Autor:   Atahualpa Yupanqui
 
library ieee;
use ieee.std_logic_1164.all;
use ieee.std_logic_unsigned.all;

entity test_num_impar_1s is
end entity;

architecture test of test_num_impar_1s is
  signal Din:      std_logic_vector(3 downto 0);
  signal impar_1s: std_logic;

  constant T_length: time := 100 ns;    -- Duracion de cada comb. de entrada

begin
  dut: entity work.num_impar_1s(rtl)
       port map(Din        => Din,
                impar_1s => impar_1s);


  process
  begin
    Din <= "0000";            

    for i in 1 to 15 loop        
      wait for T_length;
      Din <= Din + 1;     
    end loop;

    wait for T_length;            
    wait;  
  end process;
end test;