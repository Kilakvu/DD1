-- Test de un circuito combinacional que multiplica por 3
-- un numero de 4 bits en complemento a 2

--Test exhaustivo para todas las combinaciones de entrada


 
library ieee;
use ieee.std_logic_1164.all;
use ieee. std_logic_signed.all;

entity mult_x_3_c2_tb is
end entity;

architecture test of mult_x_3_c2_tb is
  signal c2_in: std_logic_vector(3 downto 0);
  signal mult_x_3:  std_logic_vector(5 downto 0);

  constant TCLK: time := 100 ns;    -- Duracion de cada comb. de entrada

begin
  dut: entity work.mult_x_3_c2(rtl)
       port map(c2_in => c2_in,
                mult_x_3  => mult_x_3);


  process
  begin
    c2_in <= "1000";            

    for i in 1 to 15 loop         
      wait for TCLK;
      c2_in <= c2_in + 1;     

    end loop;

    wait for TCLK;           
    wait;

  end process;
end test;