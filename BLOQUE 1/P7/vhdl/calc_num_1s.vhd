-- Modelo VHDL sintetizable de un circuito combinacional que calcula el numero de unos
-- que hay en un dato de 4 bits

-- Version: 1.0
-- Fecha:   16/10/22
-- Autor:   RICARDO GOMEZ
 
library ieee;
use ieee.std_logic_1164.all;
use ieee.std_logic_unsigned.all;

entity calc_num_1s is
port(E:    in     std_logic_vector(3 downto 0);
     num_1s: buffer std_logic_vector(2 downto 0));

end entity;

architecture rtl of calc_num_1s is
begin
  num_1s <= "100" when E = X"F"                                     else
            "000" when E = X"0"                                     else
            "001" when E = X"1" or E = X"2" or E = X"4" or E = X"8" else
            "011" when E = X"E" or E = X"D" or E = X"B" or E = X"7" else
            "010";

end rtl; 


