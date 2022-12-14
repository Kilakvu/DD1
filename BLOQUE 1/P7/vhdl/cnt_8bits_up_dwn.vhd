-- Modelo VHDL sintetizable de un contador reversible de 8 bits
-- Version: 1.0
-- Fecha:   6-10-2020
-- Autor:   Atahualpa Yupanqui
 
library ieee;
use ieee.std_logic_1164.all;
use ieee.std_logic_unsigned.all;

entity cnt_8bits_up_dwn is
port(nRst:    in     std_logic;
     clk:     in     std_logic;
     nup_dwn: in     std_logic;
     Q:       buffer std_logic_vector(7 downto 0));

end entity;

architecture rtl of cnt_8bits_up_dwn is
begin
  process(clk, nRst)
  begin
    if nRst = '0' then
      Q <= (others => '0');             -- Inicializacion

    elsif clk'event and clk = '1' then
      if nup_dwn = '0' then
        Q <= Q + 1;

      else
        Q <= Q - 1;

      end if;
    end if;
  end process; 
end rtl; 