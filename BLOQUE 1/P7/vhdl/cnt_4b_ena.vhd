-- Modelo VHDL sintetizable de un contador ascendente de 4 bits con enable activo a nivel alto

 
library ieee;
use ieee.std_logic_1164.all;
use ieee.std_logic_unsigned.all;

entity cnt_4b_ena is
port(nRst: in     std_logic;
     clk:  in     std_logic;
     ena:  in     std_logic;
     Q:    buffer std_logic_vector(3 downto 0));

end entity;

architecture rtl of cnt_4b_ena is
begin
  process(clk, nRst)
  begin
    if nRst = '0' then
      Q <= "0000";

    elsif clk'event and clk = '1' then
      if ena = '1' then
        Q <= Q + 1;

      end if;
    end if;
  end process; 
end rtl; 