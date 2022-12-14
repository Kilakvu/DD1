-- Modelo VHDL sintetizable de una neurona artificial configurable con cuatro entradas
-- La salida se activa cuando:
--   umbral vale 01 y el numero de unos en la entrada es mayor que 1
--   umbral vale 10 y el numero de unos en la entrada es mayor que 2
--   umbral vale 11 y el numero de unos en la entrada es mayor que 3

-- Cuando umbral vale 00 la salida está inactiva

-- Version: 1.0
-- Fecha:   17-09-2021
-- Autor:   The mothers of Invention
--CORRECION: RICARDO GOMEZ
 
library ieee;
use ieee.std_logic_1164.all;
use ieee.std_logic_unsigned.all;
    use IEEE.NUMERIC_STD.all;

entity NA_4_conf is
port(umbral: in     std_logic_vector(1 downto 0);
     ent:    in     std_logic_vector(3 downto 0);
     sal:    buffer std_logic);

end entity;

architecture rtl of NA_4_conf is
  signal aux_0:   std_logic_vector(1 downto 0);
  signal aux_1:   std_logic_vector(1 downto 0);
  signal no_unos: std_logic_vector(2 downto 0); --MAL AJUSTADO LA CUENTA DE UNOS



begin
  --Sentencia concurrente 1 
  aux_0 <= "00" when ent(1 downto 0) = "00" else --SINTAXIS INCORRECTA
           "10" when ent(1 downto 0) = "11" else --ENT(0) = ENT(1) PODRIAN SER "00" Y DARIA UN 1 	                   
           "01" when ent(0) /= ent(1);
  --
		   
  --Sentencia concurrente 2

  aux_1 <= ('0' & ent(3) + ent(2));		--NO AJUSTADO A LA SUMA 
             
  	no_unos <= std_logic_vector('0' & UNSIGNED(aux_0) + UNSIGNED(aux_1)); --UNSIGNED Y MAL AJUSTADO 
	

  sal <= '1' when umbral /= 0 and (no_unos > umbral) else	--SIN ELSE MAL FUNCIONAMIENTO. FATLABA ELSE '0';
	'0';

end rtl; 


