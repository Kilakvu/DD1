-- Modelo VHDL sintetizable de un contador BCD con reset sincrono y habilitacion
-- Version: 1.0
-- Fecha:   6-10-2020
-- Autor:   Atahualpa Yupanqui
 
library ieee;
use ieee.std_logic_1164.all;
use ieee.std_logic_unsigned.all;

entity cnt_BCD_rst_ena is
port(nRst: in     std_logic;
     clk:  in     std_logic;
     rst:  in     std_logic;
     ena:  in     std_logic;
     Q:    buffer std_logic_vector(3 downto 0));

end entity;

architecture rtl of cnt_BCD_rst_ena is
begin
  process(clk, nRst)
  begin
    if nRst = '0' then
      Q <= (others => '0');

    elsif clk'event and clk = '1' then
      if rst = '1' then
        Q <= (others => '0');

      elsif ena = '1' then
        if Q = 9 then
          Q <= (others => '0');

        else
          Q <= Q + 1;

        end if;
      end if;
    end if;
  end process; 
end rtl; 