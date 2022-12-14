-- Test de un circuito combinacional que multiplica por 3
-- un numero de 4 bits en complemento a 2

-- Pruebas que se realizan:
-- 1.- Test exhaustivo para todas las combinaciones de entrada

-- Version: 1.0
-- Fecha:   6-10-2020
-- Autor:   Atahualpa Yupanqui
 
library ieee;
use ieee.std_logic_1164.all;
use ieee. std_logic_signed.all;

entity test_mult_x_3_Ca2 is
end entity;

architecture test of test_mult_x_3_Ca2 is
  signal Ca2_in: std_logic_vector(3 downto 0);
  signal mult_x_3:  std_logic_vector(5 downto 0);

  constant T_length: time := 100 ns;    -- Duracion de cada comb. de entrada

begin
  dut: entity work.mult_x_3_Ca2(rtl)
       port map(Ca2_in => Ca2_in,
                mult_x_3  => mult_x_3);


  process
  begin
    Ca2_in <= "1000";            -- -8 en T = 0

    for i in 1 to 15 loop         -- Genera el resto de las combinaciones
      wait for T_length;
      Ca2_in <= Ca2_in + 1;     -- Requiere visibilidad std_logic_unsigned o signed

    end loop;

    wait for T_length;            -- Fin de simulacion (run -all)
    wait;

  end process;
end test;