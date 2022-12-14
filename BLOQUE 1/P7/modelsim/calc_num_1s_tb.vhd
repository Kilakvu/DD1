library ieee;
use ieee.std_logic_1164.all;
use ieee.std_logic_unsigned.all;

entity calc_num_1s_tb is
end entity;

architecture test of calc_num_1s_tb is
  signal E:    std_logic_vector(3 downto 0);
  signal num_1s: std_logic_vector(2 downto 0);

  constant TCLK: time := 100 ns;    -- Duracion de cada comb. de entrada

begin
  dut: entity work.calc_num_1s(rtl)
       port map(E    => E,
                num_1s => num_1s);


  process
  begin
    E <= "0000";            -- 0 en T = 0

    for i in 0 to 15 loop  -- Genera el resto de las combinaciones (MEJOR FOR QUE WHILE -> VER OJO!!!)
      wait for TCLK;
      E <= E + 1;         -- Requiere visibilidad std_logic_unsigned o signed
    
    end loop;
                              -- OJO!!! -> POR QUE NO HAY WAIT FOR? -> POR MECANISMO DE ACTUALIZACION DE SEÑALES
    wait;                     -- Fin de simulacion (run -all)
  end process;
end test;