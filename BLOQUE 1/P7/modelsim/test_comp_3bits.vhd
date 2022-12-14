-- Test de un circuito combinacional que complementa, o no,
-- un dato de 3 bits dependiendo del nivel de una entrada de control (ctrl = 0, no complementa; ctrl = 1, si complementa)

-- Pruebas que se realizan:
-- 1.- Test exhaustivo para todas las combinaciones de entrada

-- Version: 1.0
-- Fecha:   6-10-2020
-- Autor:   Atahualpa Yupanqui
 
library ieee;
use ieee.std_logic_1164.all;
use ieee.std_logic_unsigned.all;

entity test_comp_3bits is
end entity;

architecture test of test_comp_3bits is
  signal ctrl: std_logic;
  signal Din:  std_logic_vector(2 downto 0);
  signal Dout: std_logic_vector(2 downto 0);

  constant T_length: time := 100 ns;    -- Duracion de cada comb. de entrada

begin
  dut: entity work.comp_3bits(rtl)
       port map(ctrl => ctrl,
                Din  => Din,
                Dout => Dout);


  process
  begin
    ctrl <= '0';
    Din <=  "000";

    loop
      for i in 1 to 8 loop
        wait for T_length;
        Din <= Din + 1;     

      end loop;
      if ctrl = '0' then
        ctrl <= '1';

      else
        wait;          -- Fin de simulacion (run -all)

      end if;
    end loop;     
  end process;
end test;