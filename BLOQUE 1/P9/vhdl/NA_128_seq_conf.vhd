

--Neurona Artificial configurable
--Autor: Ricardo Gomez



library ieee;
use ieee.std_logic_1164.all;
use ieee.std_logic_unsigned.all;

entity NA_128_seq_conf is
port(	clk, nRST, START: in std_logic;
	UMBRAL:	in std_logic_vector(4 downto 0);
	ENT:	in std_logic_vector(127 downto 0);
	FIN:	buffer std_logic;
	SAL:	buffer std_Logic);
end entity;

architecture rtl of NA_128_seq_conf is

	signal ENT_REG: std_logic_vector(127 downto 0);
	signal NO_UNOS: std_logic_vector(7 downto 0);	
--señales

begin

proc_reg_dep: process(clk,nRST)
begin
if nRST = '1' then

	ENT_REG <= (others => '0');

elsif clk'event and clk = '1' then

	if START = '1' then
	
		if FIN = '1' then 

		ENT_REG <= ENT;

		else

		ENT_REG<=ENT_REG(126 downto 0) & '0';

		end if;
	end if;
end if;
end process proc_reg_dep;

FIN <= '1' when ENT_REG = x"0" or UMBRAL = X"0" or UMBRAL < NO_UNOS else
       '0';

contador_unos: process(clk,nRST)
begin
if nRST = '1' then

	NO_UNOS <= (others => '0');

elsif clk'event and clk = '1' then

	if START = '1' then 

		if ENT_REG(127) = '1' and FIN = '0' then

		NO_UNOS <= NO_UNOS + 1;
		
		elsif FIN = '1' then
		
		NO_UNOS <= (others => '0');

		end if;

	end if;
end if;
end process contador_unos;

SAL <= '1' when NO_UNOS > UMBRAL and UMBRAL /= X"0" else
	'0';

end rtl;


