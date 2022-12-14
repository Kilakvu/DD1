-- Modelo VHDL sintetizable de un circuito combinacional que complementa, o no,
-- un dato de 3 bits dependiendo del nivel de una entrada de control (ctrl = 0, no complementa; ctrl = 1, si complementa)
 
library ieee;
use ieee.std_logic_1164.all;

entity comp_3bits is
port(ctrl: in     std_logic;
     Din:  in     std_logic_vector(2 downto 0);
     Dout: buffer std_logic_vector(2 downto 0));

end entity;

architecture rtl of comp_3bits is
begin
  Dout <= Din when ctrl = '0' else
          not Din;

end rtl; 
