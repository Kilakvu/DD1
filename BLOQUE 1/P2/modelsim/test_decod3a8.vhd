
library ieee;
use ieee.std_logic_1164.all;

entity test_decod3a8 is
end entity;

architecture test of test_decod3a8 is
	signal n_E: std_logic_vector(2 downto 0);
	signal n_S: std_logic_vector(7 downto 0);
begin

dut: entity Work.decod3a8(rtl)
	port map(n_E => n_E,
		n_S => n_S);
process
begin 
	n_E <= "000";
	wait for 100 ns;
	n_E <= "001";
	wait for 100 ns;
	n_E <= "010";
	wait for 100 ns;
	n_E <= "011";
	wait for 100 ns;
	n_E <= "100";
	wait for 100 ns;
	n_E <= "101";
	wait for 100 ns;
	n_E <= "110";
	wait for 100 ns;
	n_E <= "111";

	wait;
end process;
end test;
	