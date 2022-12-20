library ieee;

use ieee.std_logic_1164.all;
use ieee.std_logic_unsigned.all;

entity sum_BCD_1 is
port(		A: 	in 	std_logic_vector(3 downto 0);
		B: 	in 	std_logic_vector(3 downto 0);
		C_in: 	in 	std_logic;
		C_out: 	buffer 	std_logic;
		SUMA_BCD:	buffer 	std_logic_vector(4 downto 0)
);
end entity;

architecture rtl of sum_BCD_1 is
signal E: 		std_logic_vector(4 downto 0);
signal E_restador: 	std_logic_vector(4 downto 0);
signal S:		std_logic_vector(3 downto 0);
begin


E <= ("0" & A) + ("0" & B) + C_in;
E_restador <= E - 10;
C_out <= '1' when E > 9 else
	 '0';
S<= E(3 downto 0) when C_out = '0' else
    E_restador(3 downto 0);

SUMA_BCD <= C_out & S;
end rtl;
