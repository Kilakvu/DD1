library ieee;
use ieee.std_logic_1164.all;
use ieee.std_logic_unsigned.all;

entity acumulador is
port(	clk:  in std_logic;
	nRst: in std_logic;
	ENA:  in std_logic;
	INI:  in std_logic;
	E  :  in std_logic_vector(7 downto 0);
 	S  :  buffer std_logic_vector(7 downto 0));
end entity; 

architecture rtl of acumulador is
 signal D: 		std_logic_vector(7 downto 0);
 signal mux : 		std_logic_vector(1 downto 0);
 signal sumador : 	std_logic_vector(7 downto 0);
begin
mux <= INI&ENA;
sumador <= S+E;
D <= E when mux = "11" else
    sumador;
     

 	process(clk,nRst)
	 begin
 		if nRst = '0' then
 		S <= (others => '0');
		elsif clk'event and clk = '1' then
			if ENA = '1' then
			S<=D;
			end if;
 		end if;
 	end process;
end rtl;