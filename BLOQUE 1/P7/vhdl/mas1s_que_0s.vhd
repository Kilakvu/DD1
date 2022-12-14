-- Modelo VHDL sintetizable de un circuito combinacional que detecta cuando en un dato
-- de 4 bits hay mas unos que ceros 

-- Version: 1.0
-- Fecha:   6-10-2020
-- Autor:   Atahualpa Yupanqui
 
library ieee;
use ieee.std_logic_1164.all;

entity mas_1s_que_0s is
port(Din:    in     std_logic_vector(3 downto 0);
     mas_1s: buffer std_logic);

end entity;


architecture rtl of mas_1s_que_0s is
begin
-- Sentencia concurrente condicional
  mas_1s <= '1' when Din = X"F" or Din = X"E" or Din = X"D" or Din = X"B" or Din = X"7" else  -- Constantes hexadecimales
            '0';

end rtl; 
