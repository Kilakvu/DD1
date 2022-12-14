--Realización de un multiplicador de números (A y B) en binario natural
--de 8 bits.
--Autor: Ricardo Gomez



library ieee;
use ieee.std_logic_1164.all;
use ieee.std_logic_unsigned.all;
use ieee.numeric_std.all;

entity mult_8x8_seq is
port(	clk, nRST, START: in std_logic;
	A:	in std_logic_vector(7 downto 0);
	B:	in std_logic_vector(7 downto 0);
	FIN:	buffer std_logic;
	MULT:	buffer std_Logic_vector(15 downto 0));
end entity;

architecture rtl of mult_8x8_seq is
	--SEÑALES CONTROLADOR
	signal SEL_MDOR: std_logic;
	signal SEL_MNDO: std_logic;
	signal WE: std_logic;
	--SEÑALES SELECTOR
	signal MDOR: std_logic_vector(3 downto 0);
	signal MNDO: std_logic_vector(3 downto 0);
	--SEÑAL MUTI 4X4
	signal RES: std_logic_vector(7 downto 0);
	--AUTOMATA
	type t_estado is (PLL, PLH, PHL, PHH);
	 signal estado : t_estado;
	--REGISTRO
	signal REG0: std_logic_vector(7 downto 0);
	signal REG1: std_logic_vector(7 downto 0);
	signal REG2: std_logic_vector(7 downto 0);
	signal REG3: std_logic_vector(7 downto 0);
begin

MNDO <= B(7 downto 4) when SEL_MNDO = '1' else
	B(3 downto 0);

MDOR <= A(7 downto 4) when SEL_MDOR = '1' else
	A(3 downto 0);

-- Modelo del multiplicador de 4 bits
RES <= MNDO * MDOR;


--estado <= PLL when SEL_MDOR ='0' and SEL_MNDO ='0' else
--	  PLH when SEL_MDOR ='1' and SEL_MNDO = '0' else
--	  PHL when SEL_MDOR ='0' and SEL_MNDO = '1' else
--	  PHH;

process(clk, nRST)
begin
if nRST = '1' then
	estado <= PLL;
elsif clk'event and clk = '1' then
	if WE = '1' then	
	case estado is
		when PLL  =>
		if SEL_MDOR ='1' and SEL_MNDO = '0' then
			estado <= PLH;
		end if;

		when PLH =>
		if SEL_MDOR ='0' and SEL_MNDO = '1' then
			estado <= PHL;
		end if;

		when PHL =>
		if SEL_MDOR ='1' and SEL_MNDO = '1' then
			estado <= PHH;
		end if;

		when PHH =>
		if SEL_MDOR ='0' and SEL_MNDO = '0' then
			estado <= PLL;
		end if;
	end case;
	end if;
end if;
end process;

REG0 <= RES when estado = PLL;
REG1 <= RES when estado = PLH;
REG2 <= RES when estado = PHL;
REG3 <= RES when estado = PHH;


end rtl;