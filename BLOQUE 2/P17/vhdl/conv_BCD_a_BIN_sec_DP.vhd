library ieee;

use ieee.std_logic_1164.all;
use ieee.std_logic_unsigned.all;

entity conv_BCD_a_BIN_sec_DP is
port(
		digito: 		in std_logic_vector(3 downto 0);
		peso_digito:	in std_logic_vector(1 downto 0);
		we_digito:		in std_logic;
		start: 			in std_logic;
		clk:			in std_logic;
		nRst: 			in std_logic;
		fin_op:			buffer std_logic;
		RESULTADO:		buffer std_logic_vector(13 downto 0)
);
end entity;

architecture rtl of conv_BCD_a_BIN_sec_DP is
 signal acum_out: std_logic_vector(3 downto 0);
signal dir_digito_control: std_logic_vector(1 downto 0);
signal rst_acum_control: std_logic;
signal ena_acum_control: std_logic;
begin

U_banco: entity Work.conv_BCD_a_BIN_sec(rtl)
 	port map(
	digito => digito,
 	peso_digito => peso_digito,
 	we_digito => we_digito,
	clk => clk,
 	nRst => nRst,
	dir_digito => dir_digito_control,
	digito_out => acum_out
);

U_acum: entity Work.acum_suma_prod(rtl)
 	port map(
	acum_in => acum_out,
	clk => clk,
 	nRst => nRst,
	rst_acum => rst_acum_control,
	ena_acum => ena_acum_control,
	resultado => RESULTADO
);


U_control: entity Work.control(rtl)
 	port map(
	start => start,
	clk => clk,
 	nRst => nRst,
	rst_acum => rst_acum_control,
	ena_acum => ena_acum_control,
	dir_digito => dir_digito_control,
	fin_op => fin_op
);

end rtl;