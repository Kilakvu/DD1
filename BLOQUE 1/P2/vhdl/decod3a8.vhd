--BT1.A2 DECODIFICADOR 3 A 8 
library ieee;
use ieee.std_logic_1164.all;

entity decod3a8 is
port( n_E: in std_logic_vector(2 downto 0);
      n_S: buffer std_logic_vector(7 downto 0));
end entity;

architecture rtl of decod3a8 is 
begin
	process(n_E)
	begin
	 case n_E is
 	when "000" =>
 		n_S <= "00000001";
 	when "001" =>
 		n_S <= "00000010";
 	when "010" =>
 		n_S <= "00000100";
 	when "011" =>
 		n_S <= "00001000";
 	when "100" =>
 		n_S <= "00010000";
 	when "101" =>
 		n_S <= "00100000";
 	when "110" =>
 		n_S <= "01000000";
 	when "111" =>
 		n_S <= "10000000";

 	when others =>
 		n_S <= "00000000";
 	end case; 
	end process;
end rtl;