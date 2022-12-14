
library ieee;
use ieee.std_logic_1164.all;

entity test_decod2a4 is
end entity;

architecture test of test_decod2a4 is
	signal E: std_logic_vector(1 downto 0);
	signal S: std_logic_vector(3 downto 0);
begin

dut: entity Work.decod2a4(rtl)
	port map(E => E,
		S => S);
process
begin 
	E <= "00";
	wait for 100 ns;
	E <= "01";
	wait for 100 ns;
	E <= "10";
	wait for 100 ns;
	E <= "11";
	wait for 100 ns;
	E <= "00";
	wait;
end process;
end test;
	