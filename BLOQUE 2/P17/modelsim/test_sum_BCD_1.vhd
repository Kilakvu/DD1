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
B <= X"0";
 A <= X"0";
 wait for T_CLK;
B <= X"0";
 A <= X"0";
for i in 1 to 10 loop
	wait for T_CLK;
		for j in 1 to 10 loop
			wait for T_CLK;
			A <= A + 1;
		end loop;
		 A <= X"0";
		B <= B + 1;

end loop;


 assert false report "acabo" severity failure;
 end process;
end test;