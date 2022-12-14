-- Test de un circuito combinacional que calcula el valor absoluto de un numero de 4 bits en complemento a 2

-- Pruebas que se realizan:
-- 1.- Test exhaustivo para todas las combinaciones de entrada

-- Version: 1.0
-- Fecha:   6-10-2020
-- Autor:   Atahualpa Yupanqui
 
library ieee;
use ieee.std_logic_1164.all;
use ieee.std_logic_unsigned.all;

entity test_abs_4b is
end entity;

architecture test of test_abs_4b is
  signal num_ca2:        std_logic_vector(3 downto 0);
  signal num_abs:         std_logic_vector(3 downto 0);

  constant T_length: time := 100 ns;    -- Duracion de cada comb. de entrada

begin
  dut: entity work.abs_4b(rtl)
       port map(num_ca2  => num_ca2,
                num_abs  => num_abs);


  process
  begin
    num_ca2 <= "0000";            

    for i in 1 to 15 loop        
      wait for T_length;
      num_ca2 <= num_ca2 + 1;     
    end loop;

    wait for T_length;            
    wait;  
  end process;
end test;