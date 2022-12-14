-- Modelo VHDL sintetizable de un circuito combinacional que calcula el multiplo de tres
-- mas proximo a un numero de 4bits en c.a.2

-- Version: 1.0
-- Fecha:   6-10-2020
-- Autor:   Atahualpa Yupanqui
 
library ieee;
use ieee.std_logic_1164.all;


entity multiplo_3_prox is
port(num_ca2: in     std_logic_vector(3 downto 0);
     mult_3:  buffer std_logic_vector(4 downto 0));

end entity;

architecture rtl_1 of multiplo_3_prox is
begin
  process(num_ca2)
  begin
    case(num_ca2) is
      when X"0" => 
        mult_3 <= "00000";          -- Arbitrario

      when X"1"|X"2"|X"3"|X"4" =>
        mult_3 <= "00011";		-- +3

      when X"5"|X"6"|X"7" =>
        mult_3 <= "00110";		-- +6

      when X"F"|X"E"|X"D"|X"C" =>
        mult_3 <= "11101";		-- -3

      when X"B"|X"A"|X"9" =>
        mult_3 <= "11010";		-- -6

      when others =>
        mult_3 <= "10111";		-- -9

    end case;
  end process;
end rtl_1;



library ieee;
use ieee.std_logic_signed.all;

architecture rtl_2 of multiplo_3_prox is
begin
  mult_3 <= "00000" when num_ca2 = 0                   else
            "00011" when num_ca2 > 0 and num_ca2 < 5   else
            "00110" when num_ca2 > 4                   else
            "11101" when num_ca2 > -5 and num_ca2 < 0  else
            "11010" when num_ca2 > -8                  else  -- excluye el rango anterior por prioridad
            "10111";

end rtl_2; 

