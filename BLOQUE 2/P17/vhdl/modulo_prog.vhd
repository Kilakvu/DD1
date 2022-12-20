library ieee;

use ieee.std_logic_1164.all;
use ieee.std_logic_1164.all;
use ieee.std_logic_unsigned.all;
entity modulo_prog is 
port(
		nRst:	in std_logic;
		clk:	in std_logic;
		MODULO:	in std_logic_vector(9 downto 0);
		Q:		buffer std_logic_vector(9 downto 0)
		);
end entity;

architecture rtl of modulo_prog is
signal FDC: std_logic;
begin


process(clk,nRst)
begin
if nRst = '0' then
	Q <= (others => '0');
elsif clk = '1' and clk'event then
	if FDC = '1' then
	Q <= (0 => '1',others => '0');
	else
	Q <= Q + 1;
	end if;
end if;
end process;



--COMPARADOR.
FDC <= '1' when MODULO <= Q else
	'1' when MODULO = 0 or MODULO = 1 else
	 '0';
	  

end rtl;