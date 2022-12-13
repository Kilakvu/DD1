library ieee;
use ieee.std_logic_1164.all;

entity mux8x8bits is
port(	Canal_0: in std_logic_vector(7 downto 0);
 	Canal_1: in std_logic_vector(7 downto 0);
 	Canal_2: in std_logic_vector(7 downto 0);
 	Canal_3: in std_logic_vector(7 downto 0);
	Canal_4: in std_logic_vector(7 downto 0);
 	Canal_5: in std_logic_vector(7 downto 0);
	Canal_6: in std_logic_vector(7 downto 0);
 	Canal_7: in std_logic_vector(7 downto 0);
 	Sel: 	 in std_logic_vector(2 downto 0);
 	Dout: buffer std_logic_vector(7 downto 0));
end entity;
architecture rtl of mux8x8bits is

begin

 Dout <= Canal_0 when Sel = "000" else
 Canal_1 when Sel = "001" else
 Canal_2 when Sel = "010" else
 Canal_3 when Sel = "011" else
 Canal_4 when Sel = "100" else
 Canal_5 when Sel = "101" else
 Canal_6 when Sel = "110" else
 Canal_7;

end rtl;