-- Autor: TBC
-- Fecha: TBC
-- TBC

library ieee;
use ieee.std_logic_1164.all;
use ieee.std_logic_unsigned.all;

entity int_thunderbird is
port(
   clk   : in std_logic;
   Rst_n : in std_logic;
   -- Intermitente izquierdo (L) o derecho (R)
   L     : in std_logic;
   R     : in std_logic;
   --- Luces izquierda
   LA: buffer std_logic;
   LB: buffer std_logic;
   LC: buffer std_logic;
   -- Luces derecha
   RA: buffer std_logic;
   RB: buffer std_logic;
   RC: buffer std_logic
);
end entity;

architecture rtl of int_thunderbird is
signal interLR: std_logic_vector(1 downto 0);
type t_estado is (INICIO,D_1,D_2,D_3,L_1,L_2,L_3,EMER);
signal estado : t_estado;

signal tic: std_logic;
signal timer: std_logic_vector(23 downto 0);
--  constant fdc_timer: natural := 4;          -- descomentar para simulacion
constant fdc_timer: natural := 12000000; -- descomentar para sintesis  
begin
interLR <= L & R; -- para utilizarla en la sentencia case

proc_reloj : process(clk, Rst_n)
begin
	if Rst_n = '0' then
	 tic <= '0';
	 timer <= x"000000";
	 elsif clk'event and clk = '1' then
	  timer <= timer +'1';
	  if timer =  fdc_timer then		--x"36EE7F"
	   tic <= '1';
	   timer <= x"000000";
	  else 
	   tic <= '0';
	   end if;
	  end if;
end process proc_reloj;

--tic <= '1' when timer =  x"000004" else
--	'0';

proc_estado : process(Rst_n, tic, interLR)
begin
if Rst_n = '0' then 
	estado <= INICIO;
elsif tic'event and tic = '1' then
	case estado is
	 when INICIO =>
	  if interLR = "01" then 
	   estado <= D_1;
	  elsif interLR = "10" then
	   estado <= L_1;
	  elsif interLR = "11" then
	   estado <= EMER;
	end if;
	 when EMER =>
	   estado <= INICIO;
	 when D_1 =>
	  if interLR = "01" then 
	   estado <= D_2;
	  else 
	   estado <= INICIO;
	end if;

	 when D_2 =>
	  if interLR = "01" then 
	   estado <= D_3;
	  else 
	   estado <= INICIO;
	end if;

	 when D_3 =>
	   estado <= INICIO;

	 when L_1 =>
	  if interLR = "10" then 
	   estado <= L_2;
	  else 
	   estado <= INICIO;
	end if;

	 when L_2 =>
	  if interLR = "10" then 
	   estado <= L_3;
	  else 
	   estado <= INICIO;
	end if;

	 when L_3 =>
	   estado <= INICIO;
	end case;
end if;

end process proc_estado;

proc_salida : process(estado)
begin 
case estado is
	when INICIO =>
	 LA <=  '0';
	 LB <=  '0';
	 LC <=  '0';
	 RA <=  '0';
	 RB <=  '0';
	 RC <=  '0';
	when D_1 =>
	 LA <=  '0';
	 LB <=  '0';
	 LC <=  '0';
	 RA <=  '1';
	 RB <=  '0';
	 RC <=  '0';
	when D_2 =>
	 LA <=  '0';
	 LB <=  '0';
	 LC <=  '0';
	 RA <=  '1';
	 RB <=  '1';
	 RC <=  '0';
	when D_3 =>
	 LA <=  '0';
	 LB <=  '0';
	 LC <=  '0';
	 RA <=  '1';
	 RB <=  '1';
	 RC <=  '1';
	when L_1 =>
	 LA <=  '1';
	 LB <=  '0';
	 LC <=  '0';
	 RA <=  '0';
	 RB <=  '0';
	 RC <=  '0';
	when L_2 =>
	 LA <=  '1';
	 LB <=  '1';
	 LC <=  '0';
	 RA <=  '0';
	 RB <=  '0';
	 RC <=  '0';
	when L_3 =>
	 LA <=  '1';
	 LB <=  '1';
	 LC <=  '1';
	 RA <=  '0';
	 RB <=  '0';
	 RC <=  '0';
	when EMER =>
	 LA <=  '1';
	 LB <=  '1';
	 LC <=  '1';
	 RA <=  '1';
	 RB <=  '1';
	 RC <=  '1';
end case;
end process proc_salida;

end rtl;
