-- Modelo VHDL sintetizable de un circuito combinacional que cambia el signo de
-- un numero de 4 bits en complemento a 2

-- Version: 1.0
-- Fecha:   6-10-2020
-- Autor:   Atahualpa Yupanqui
 
library ieee;
use ieee.std_logic_1164.all;
use ieee.std_logic_signed.all;

entity cambia_signo is
port(Ca2_in:  in     std_logic_vector(3 downto 0);
     Ca2_out: buffer std_logic_vector(4 downto 0));

end entity;


architecture rtl of cambia_signo is
begin
  Ca2_out <= "11001" when Ca2_in = 7 else
             "11010" when Ca2_in = 6 else
             "11011" when Ca2_in = 5 else
             "11100" when Ca2_in = 4 else
             "11101" when Ca2_in = 3 else
             "11110" when Ca2_in = 2 else
             "11111" when Ca2_in = 1 else
             "00000" when Ca2_in = 0 else
             "00001" when Ca2_in = -1 else
             "00010" when Ca2_in = -2 else
             "00011" when Ca2_in = -3 else
             "00100" when Ca2_in = -4 else
             "00101" when Ca2_in = -5 else
             "00110" when Ca2_in = -6 else
             "00111" when Ca2_in = -7 else
             "01000";
end rtl; 
