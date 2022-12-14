-- Modelo VHDL sintetizable de un circuito combinacional que multiplica por 3
-- un numero de 4 bits en complemento a 2

-- Version: 1.0
-- Fecha:   6-10-2020
-- Autor:   Atahualpa Yupanqui
 
library ieee;
use ieee.std_logic_1164.all;
use ieee.std_logic_signed.all;

entity mult_x_3_Ca2 is
port(Ca2_in:   in     std_logic_vector(3 downto 0);
     mult_x_3: buffer std_logic_vector(5 downto 0));

end entity;


architecture rtl of mult_x_3_Ca2 is
begin
  mult_x_3 <= "010101" when Ca2_in = 7 else
              "010010" when Ca2_in = 6 else
              "001111" when Ca2_in = 5 else
              "001100" when Ca2_in = 4 else
              "001001" when Ca2_in = 3 else
              "000110" when Ca2_in = 2 else
              "000011" when Ca2_in = 1 else
              "000000" when Ca2_in = 0 else
              "111101" when Ca2_in = -1 else
              "111010" when Ca2_in = -2 else
              "110111" when Ca2_in = -3 else
              "110100" when Ca2_in = -4 else
              "110001" when Ca2_in = -5 else
              "101110" when Ca2_in = -6 else
              "101011" when Ca2_in = -7 else
              "101000";
end rtl; 
