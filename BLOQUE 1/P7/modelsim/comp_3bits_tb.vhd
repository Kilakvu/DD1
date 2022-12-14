-- Test de un circuito combinacional que complementa, o no.

--Test exhaustivo para todas las combinaciones de entrada

library ieee;
use ieee.std_logic_1164.all;
use ieee.std_logic_unsigned.all;

entity comp_3bits_tb is
end entity;

architecture test of comp_3bits_tb is
  signal ctrl: std_logic;
  signal Din:  std_logic_vector(2 downto 0);
  signal Dout: std_logic_vector(2 downto 0);

  constant TCLK: time := 100 ns;    -- Duracion de cada comb. de entrada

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
        wait for TCLK;
        Din <= Din + 1;     

      end loop;
      if ctrl = '0' then
        ctrl <= '1';

      else
        wait;          -- Fin de simulacion

      end if;
    end loop;     
  end process;
end test;