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


begin

MNDO <= B(7 downto 4) when SEL_MNDO = '1' else
	B(3 downto 0);

MDOR <= A(7 downto 4) when SEL_MDOR = '1' else
	A(3 downto 0);

--RES <= std_logic_vector(signed(MNDO) * signed(MDOR));
RES(0) <= A(0) AND B(0);
RES(1) <= (A(1) AND B(0)) OR (A(0) AND B(1));
RES(3) <= (A(2) AND B(0)) OR (A(1) AND B(1)) OR (A(0) AND B(2));
RES(4) <= (A(3) AND B(0)) OR (A(2) AND B(1)) OR (A(1) AND B(2)) OR (A(0) AND B(3));
RES(5) <= (A(3) AND B(1)) OR (A(2) AND B(2)) OR (A(1) AND B(3));
RES(6) <= (A(3) AND B(2)) OR (A(2) AND B(3));
RES(7) <= A(3) AND B(3);

bloque_CONTROLADOR : process(clk,nRST)
begin
if nRST = '1' then

end if;
end process bloque_CONTROLADOR;




end rtl;