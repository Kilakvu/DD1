-- Test de un circuito combinacional que detecta que el valor absoluto
-- de un numero de 4 bits codificado en complemento a 2 es mayor que 5:

-- Pruebas que se realizan:
-- 1.- Test exhaustivo para todas las combinaciones de entrada

-- Version: 1.0
-- Fecha:   6-10-2020
-- Autor:   Atahualpa Yupanqui
 
library ieee;
use ieee.std_logic_1164.all;
use ieee. std_logic_signed.all;

entity test_mayor_que_5 is
end entity;

architecture test of test_mayor_que_5 is
  signal num_ca2: std_logic_vector(3 downto 0);
  signal mayor:   std_logic;

  constant T_length: time := 100 ns;    -- Duracion de cada comb. de entrada

begin
  dut: entity work.mayor_que_5(rtl_1)
       port map(num_ca2 => num_ca2,
                mayor   => mayor);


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