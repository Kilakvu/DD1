-- Modelo VHDL sintetizable de un contador descendente de 16 bits con reset sincrono activo a nivel alto
-- Version: 1.0
-- Fecha:   6-10-2020
-- Autor:   Atahualpa Yupanqui
 
library ieee;
use ieee.std_logic_1164.all;
use ieee.std_logic_unsigned.all;

entity cnt_16b_dwn_rst is
port(nRst: in     std_logic;
     clk:  in     std_logic;
     rst:  in     std_logic;
     Q:    buffer std_logic_vector(15 downto 0));

end entity;

architecture rtl of cnt_16b_dwn_rst is
begin
  process(clk, nRst)
  begin
    if nRst = '0' then
      Q <= (others => '1');             -- Inicializacion

    elsif clk'event and clk = '1' then
      if rst = '1' then
        Q <= (others => '1');

      else
        Q <= Q - 1;

      end if;
    end if;
  end process; 
end rtl; 