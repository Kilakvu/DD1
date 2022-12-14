-- Modelo VHDL sintetizable de un circuito combinacional que detecta cuando en un dato
-- de 4 bits hay un numero impar de unos 

-- Version: 1.0
-- Fecha:   6-10-2020
-- Autor:   Atahualpa Yupanqui
 
library ieee;
use ieee.std_logic_1164.all;

entity num_impar_1s is
port(Din:      in     std_logic_vector(3 downto 0);
     impar_1s: buffer std_logic);

end entity;


architecture rtl of num_impar_1s is
begin
  impar_1s <= Din(3) xor Din(2) xor Din(1) xor Din(0);   -- Sentencia concurrente de asignación

end rtl; 
