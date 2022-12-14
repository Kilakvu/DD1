-- Test de un circuito combinacional que cambia el signo de
-- un numero de 4 bits en complemento a 2

-- Pruebas que se realizan:
-- 1.- Test exhaustivo para todas las combinaciones de entrada

-- Version: 1.0
-- Fecha:   6-10-2020
-- Autor:   Atahualpa Yupanqui
 
library ieee;
use ieee.std_logic_1164.all;
use ieee.std_logic_unsigned.all;

entity test_cambia_signo is
end entity;

architecture test of test_cambia_signo is
  signal Ca2_in:        std_logic_vector(3 downto 0);
  signal Ca2_out:       std_logic_vector(4 downto 0);

  constant T_length: time := 100 ns;    -- Duracion de cada comb. de entrada

begin
  dut: entity work.cambia_signo(rtl)
       port map(Ca2_in  => Ca2_in,
                Ca2_out  => Ca2_out);


  process
  begin
    Ca2_in <= "0000";            

    for i in 1 to 15 loop        
      wait for T_length;
      Ca2_in <= Ca2_in + 1;     
    end loop;

    wait for T_length;            
    wait;  
  end process;
end test;