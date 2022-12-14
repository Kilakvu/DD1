-- Test de un circuito combinacional que detecta cuando en un dato
-- de 4 bits hay mas unos que ceros 

-- Pruebas que se realizan:
-- 1.- Test exhaustivo para todas las combinaciones de entrada

-- Version: 1.0
-- Fecha:   6-10-2020
-- Autor:   Atahualpa Yupanqui
 
library ieee;
use ieee.std_logic_1164.all;
use ieee.std_logic_unsigned.all;

entity test_mas_1s_que_0s is
end entity;

architecture test of test_mas_1s_que_0s is
  signal Din:    std_logic_vector(3 downto 0);
  signal mas_1s: std_logic;

  constant T_length: time := 100 ns;    -- Duracion de cada comb. de entrada

begin
  dut: entity work.mas_1s_que_0s(rtl)
       port map(Din    => Din,
                mas_1s => mas_1s);


  process
  begin
    Din <= "0000";            -- 0 en T = 0

    loop                      -- Bucle infinito
      wait for T_length;
      Din <= Din + 1;
      if Din = X"F" then
        exit;                 -- Sale del bucle

      end if;
    end loop; 

    wait;          
  end process;
end test;