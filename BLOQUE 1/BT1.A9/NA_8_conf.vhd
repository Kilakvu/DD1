-- Modelo VHDL sintetizable de una neurona artificial configurable con cuatro entradas
-- La salida se activa cuando:
--   umbral vale 001 y el numero de unos en la entrada es mayor que 1
--   umbral vale 010 y el numero de unos en la entrada es mayor que 2
--   umbral vale 011 y el numero de unos en la entrada es mayor que 3
--   umbral vale 100 y el numero de unos en la entrada es mayor que 4
--   umbral vale 101 y el numero de unos en la entrada es mayor que 5
--   umbral vale 110 y el numero de unos en la entrada es mayor que 6
--   umbral vale 111 y el numero de unos en la entrada es mayor que 7

-- Cuando umbral vale 00 la salida está inactiva

-- Version: 1.0
-- Fecha:   01/11/2022
-- Autor:   RICARDO GOMEZ

library ieee;
use ieee.std_logic_1164.all;
use ieee.std_logic_unsigned.all;
    use IEEE.NUMERIC_STD.all;

entity NA_8_conf is
port(umbral: in     std_logic_vector(2 downto 0);
     ent:    in     std_logic_vector(7 downto 0);
     sal:    buffer std_logic);

end entity;

architecture rtl of NA_8_conf is 
  signal aux_0:   std_logic_vector(2 downto 0); --SUMA DE LOS PRIMEROS 4 BITS DEL DATO ENT(7:4)
  signal aux_1:   std_logic_vector(2 downto 0); --SUMA DE LOS ULTIMOS 4 BITS DEL DATO ENT(3:0)
  signal no_unos: std_logic_vector(3 downto 0);
begin
  
 aux_0 <= ("00" & ent(7) + ent(6)+ ent(5) + ent(4));
 aux_1 <= ("00" & ent(3) + ent(2) + ent(1) + ent(0));
 no_unos <= ('0' & (aux_0 + aux_1)); --SUMA DE LAS SEÑALES AUXILIARES

  sal <= '1' when umbral /= 0 and (no_unos > umbral) else	--SALIDA ACTIVA CUANDO EL NUMERO DE UNOS SEA MAYOR QUE UMBRAL
	'0';

end rtl; 

