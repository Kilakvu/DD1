library ieee;
use ieee.std_logic_1164.all;
use ieee.std_logic_unsigned.all;

entity divisor_2 is
port(clk:     in     std_logic;
     nRst:    in     std_logic;
     f_out_1: buffer std_logic;
     f_out_2: buffer std_logic);
end entity;

architecture rtl of divisor_2 is
 signal Q: std_logic_vector(1 downto 0);
 signal Q2: std_logic_vector(1 downto 0);
 signal f_out_2_cout : std_logic;

constant contador: natural:= 3;
begin
  -- Contador modulo 4 con salida de fin de cuenta
 
contador_M4 : process(clk,nRst)
begin
if nRst = '0' then
      Q <= "00";
      
    elsif clk'event and clk = '1' then
      if f_out_1 = '1' then       
        Q <= "00";
	else
	Q <= Q + 1;

      end if;
end if;
end process contador_M4;

  f_out_1 <= '1' when Q = contador else
	     '0';


  -- Contador módulo 3 con entrada de habilitación y salida
  -- de fin de cuenta (independiente de la entrada de habilitación)
contador_M3 : process(clk,nRst)
begin
if nRst = '0' then
      Q2 <= "00";
      
    elsif clk'event and clk = '1' then
      if f_out_1 = '1' then 
	 if f_out_2 = '1' then       
        Q2 <= "00";
	else
	Q2 <= Q2 + 1;
	end if;
      end if;
end if;
end process contador_M3;

 f_out_2 <= '1' when Q2 = 2 else
	     '0';
 f_out_2_cout <= '1' when f_out_2 = '1' and f_out_1 = '1' else
		 '0';
end rtl;