-- Autor: TBC
-- Fecha: TBC
-- TBC

library ieee;
use ieee.std_logic_1164.all;

entity conformador is
  port ( clk, an_rst : in     std_logic;
         e           : in     std_logic;
         s           : buffer std_logic
         );
end entity conformador;

architecture rtl of conformador is
  signal Q: std_logic_vector(1 downto 0);
  signal s: std_logic;
begin
-- Memoria de estado
proc_estado: process (an_rst,clk,pulse)
begin
  if an_rst = '0' then
    Q <= "11";
  elsif clk'event and clk = '1' then
    Q(0) <= e;
    Q(1) <= Q(0);
  end if;
end process proc_estado;
-- Calculo de la salida
proc_salida: process (Q,clk)
begin
  s <= Q(1) and not(Q(0));
end process proc_salida;

end architecture rtl;
