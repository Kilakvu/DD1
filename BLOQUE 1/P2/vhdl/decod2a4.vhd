--BT1.A2 DECODIFICADOR 2 A 4
library ieee;
use ieee.std_logic_1164.all;

entity decod2a4 is
port( E: in std_logic_vector(1 downto 0);
      S: buffer std_logic_vector(3 downto 0));
end entity;

architecture rtl of decod2a4 is 
begin
	process(E)
	begin
	 if E = "00" then
	    S <= "0001";
	 elsif E = "01" then
	    S <= "0010";
	 elsif E = "10" then
	    S <= "0100";
	 elsif E = "11" then
	    S <= "1000";
	end if;
	end process;
end rtl;