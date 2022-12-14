-- Modelo VHDL sintetizable de un circuito combinacional que calcula el valor absoluto de un numero de 4 bits en complemento a 2
-- Version: 1.0
-- Fecha:   6-10-2020
-- Autor:   Atahualpa Yupanqui
 
library ieee;
use ieee.std_logic_1164.all;

entity abs_4b is
port(num_ca2: in     std_logic_vector(3 downto 0);
     num_abs: buffer std_logic_vector(3 downto 0));

end entity;

architecture rtl of abs_4b is
begin
  num_abs <= num_ca2 when num_ca2(3) = '0' else
             "0001"  when num_ca2 = "1111" else
             "0010"  when num_ca2 = "1110" else
             "0011"  when num_ca2 = "1101" else
             "0100"  when num_ca2 = "1100" else
             "0101"  when num_ca2 = "1011" else
             "0110"  when num_ca2 = "1010" else
             "0111"  when num_ca2 = "1001" else
             "1000";

end rtl; 

