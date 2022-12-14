-- Modelo VHDL sintetizable de un contador de modulo programable

-- Version: 1.0
-- Fecha:   6-10-2020
-- Autor:   Atahualpa Yupanqui
 
library ieee;
use ieee.std_logic_1164.all;
use ieee.std_logic_unsigned.all;

entity cnt_mod_prog is
port(nRst: in     std_logic;
     clk:  in     std_logic;
     ctrl: in     std_logic;
     Q:    buffer std_logic_vector(3 downto 0));

end entity;

architecture rtl of cnt_mod_prog is
begin
  process(clk, nRst)
  begin
    if nRst = '0' then
      Q <= (others => '0');

    elsif clk'event and clk = '1' then
      if ctrl = '0' and Q = 9 then
        Q <= (others => '0');

      else
        Q <= Q + 1;

      end if;
    end if;
  end process; 
end rtl; 