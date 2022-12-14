-- Test de un circuito combinacional que calcula el multiplo de tres
-- mas proximo a un numero de 4bits en c.a.2

-- Pruebas que se realizan:
-- 1.- Test exhaustivo para todas las combinaciones de entrada

-- Version: 1.0
-- Fecha:   6-10-2020
-- Autor:   Atahualpa Yupanqui
 
library ieee;
use ieee.std_logic_1164.all;
use ieee. std_logic_signed.all;

entity test_multiplo_3_prox is
end entity;

architecture test of test_multiplo_3_prox is
  signal num_ca2: std_logic_vector(3 downto 0);
  signal mult_3:  std_logic_vector(4 downto 0);

  constant T_length: time := 100 ns;    -- Duracion de cada comb. de entrada

begin
  dut: entity work.multiplo_3_prox(rtl_1)
       port map(num_ca2 => num_ca2,
                mult_3  => mult_3);


  process
  begin
    num_ca2 <= "1000";            -- -8 en T = 0

    for i in 1 to 15 loop         -- Genera el resto de las combinaciones
      wait for T_length;
      num_ca2 <= num_ca2 + 1;     -- Requiere visibilidad std_logic_unsigned o signed

    end loop;

    wait for T_length;            -- Fin de simulacion (run -all)
    wait;

  end process;
end test;