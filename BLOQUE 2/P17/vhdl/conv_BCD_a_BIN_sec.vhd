library ieee;

use ieee.std_logic_1164.all;
use ieee.std_logic_unsigned.all;

entity conv_BCD_a_BIN_sec is
port(
		digito: 		in std_logic_vector(3 downto 0);
		peso_digito:	in std_logic_vector(1 downto 0);
		we_digito:		in std_logic;
		clk:			in std_logic;
		nRst: 			in std_logic;
		dir_digito:		in std_logic_vector(1 downto 0);
		digito_out:		buffer std_logic_vector(3 downto 0)
);
end entity;

architecture rtl of conv_BCD_a_BIN_sec is
signal reg0:	std_logic_vector(3 downto 0);
signal reg1:	std_logic_vector(3 downto 0);
signal reg2:	std_logic_vector(3 downto 0);
signal reg3:	std_logic_vector(3 downto 0);

begin

process(clk, nRst) --Decodificador + Registros
begin
	if nRst = '0' then
		reg0 <= (others => '0');
		reg1 <= (others => '0');
		reg2 <= (others => '0');
		reg3 <= (others => '0');
		
	elsif clk'event and clk = '1' then
		if we_digito = '1' then
			case peso_digito is
			 when "00" =>
				reg0 <= digito;
			 when "01" =>
				reg1 <= digito;
			 when "10" =>
				reg2 <= digito;
			 when "11" =>
				reg3 <= digito;
			 when others=>
				null;
			 end case;
		end if;
	end if;
end process;

digito_out <= reg0 when dir_digito = "00" else
		reg1 when dir_digito = "01" else
		reg2 when dir_digito = "10" else
		reg3; 


end rtl;