library ieee;
use ieee.std_logic_1164.all;
use ieee.std_logic_unsigned.all;

entity test_sum_BCD_1 is
end entity;

architecture test of test_sum_BCD_1 is
signal A:		std_logic_vector(3 downto 0);
signal B:		std_logic_vector(3 downto 0);
signal C_in:	std_logic;
signal C_out:	std_logic;
signal SUMA_BCD:	std_logic_vector(4 downto 0);

constant T_CLK: time := 100 ns;
begin

dut: entity Work.sum_BCD_1(rtl)
	port map(
				A => A,
				B => B,
				C_in	=> C_in,
				C_out	=> C_out,
				SUMA_BCD => SUMA_BCD
				);

process
begin
 C_in <= '0';
 A <= X"7";
 B <= X"1";
 wait for T_CLK;
 wait for T_CLK;

C_in <= '0';
 A <= X"7";
 B <= X"7";
 wait for T_CLK;
 wait for T_CLK;

C_in <= '0';
 A <= X"9";
 B <= X"9";
 wait for T_CLK;
 wait for T_CLK;

C_in <= '0';
 A <= X"2";
 B <= X"1";
 wait for T_CLK;
 wait for T_CLK;

 assert false report "acabo" severity failure;
 end process;
end test;