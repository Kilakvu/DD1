-- Modelo VHDL sintetizable de un circuito combinacional que detecta cuando en un dato
-- de 4 bits hay dos unos seguidos 

-- Version: 1.0
-- Fecha:   6-10-2020
-- Autor:   Atahualpa Yupanqui
 
library ieee;
use ieee.std_logic_1164.all;

entity dos_1s is
port(Din:        in     std_logic_vector(3 downto 0);
     hay_dos_1s: buffer std_logic);

end entity;


architecture rtl of dos_1s is
begin
  hay_dos_1s <= '1' when Din = "0011" or Din = "0110" or Din = "1100" else
                '1' when Din = "1011" or Din = "1101"                 else
                '0';

end rtl; 
