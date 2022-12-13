

library ieee;
use ieee.std_logic_1164.all;

entity banco_reg is
port(	clk:	 in std_logic;
 	nRst: 	 in std_logic;
	WE:  	 in std_logic;
 	Dir_WR:	 in std_logic_vector(1 downto 0);
 	Din: 	 in std_logic_vector(31 downto 0);
--	16 Registros de 32 bits
 	reg0:	 buffer std_logic_vector(31 downto 0);
 	reg1: 	 buffer std_logic_vector(31 downto 0);
 	reg2: 	 buffer std_logic_vector(31 downto 0);
 	reg3: 	 buffer std_logic_vector(31 downto 0)

);
end entity; 

architecture rtl of banco_reg is
begin

 process(clk, nRst)
 begin
 if nRst = '0' then
 		reg0 <= (others => '0');
 		reg1 <= (others => '0');
 		reg2 <= (others => '0');
 		reg3 <= (others => '0');

 	elsif clk'event and clk = '1' then
 		if WE = '1' then
 	case Dir_WR is
 	when "00" =>
 		reg0 <= Din;
 	when "01" =>
		 reg1 <= Din;
 	when "10" =>
 		reg2 <= Din;
 	when "11" =>
 		reg3 <= Din;
	 when others=>
 		null;
 	end case;
 	end if;
 end if;
 end process;

end rtl;