-- Test de un circuito combinacional que calcula el numero de unos
-- que hay en un dato de 4 bits

-- Pruebas que se realizan:
-- 1.- Test exhaustivo para todas las combinaciones de entrada

-- Version: 1.0
-- Fecha:   6-10-2020
-- Autor:   Atahualpa Yupanqui
 
library ieee;
use ieee.std_logic_1164.all;
use ieee.std_logic_unsigned.all;

entity test_calc_num_1s is
end entity;

architecture test of test_calc_num_1s is
  signal Din:    std_logic_vector(3 downto 0);
  signal num_1s: std_logic_vector(2 downto 0);

  constant T_length: time := 100 ns;    -- Duracion de cada comb. de entrada

begin
  dut: entity work.calc_num_1s(rtl_2)
       port map(Din    => Din,
                num_1s => num_1s);


  process
  begin
    Din <= "0000";            -- 0 en T = 0

    while (Din /= X"F") loop  -- Genera el resto de las combinaciones (MEJOR FOR QUE WHILE -> VER OJO!!!)
      wait for T_length;
      Din <= Din + 1;         -- Requiere visibilidad std_logic_unsigned o signed
    
    end loop;
                              -- OJO!!! -> POR QUE NO HAY WAIT FOR? -> POR MECANISMO DE ACTUALIZACION DE SEÑALES
    wait;                     -- Fin de simulacion (run -all)
  end process;
end test;