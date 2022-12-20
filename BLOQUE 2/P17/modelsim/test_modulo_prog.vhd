library ieee;
use ieee.std_logic_1164.all;
use ieee.std_logic_unsigned.all;

entity test_modulo_prog is
end entity;

architecture test of test_modulo_prog is
signal nRst:	std_logic;
signal clk:		std_logic;
signal Q:		std_logic_vector(9 downto 0);
signal MODULO:	std_logic_vector(9 downto 0);

constant T_CLK: time:= 100 ns;

begin

dut: entity Work.modulo_prog(rtl)
	port map(
				nRst => nRst,
				clk => clk,
				Q	=> Q,
				MODULO => MODULO
				);
process
 begin
 clk <= '0';
 wait for T_CLK/2;
 clk <= '1';
 wait for T_CLK/2;
end process;
process
begin
 nRst <= '0';
 MODULO <= "00"& X"56";
 wait until clk = '1' and clk'event;
 wait until clk = '1' and clk'event; 
 
 nRst <= '1'; 
 
 wait until clk = '1' and clk'event;
 wait for 100*T_CLK;
 wait until clk = '1' and clk'event;
 nRst <= '0'; 
 wait until clk = '1' and clk'event;
 nRst <= '1';
 wait until clk = '1' and clk'event;
 MODULO <= "00"& X"00";

 wait until clk = '1' and clk'event;
 wait for 10*T_CLK;
 wait until clk = '1' and clk'event;

 MODULO <= "00"& X"01";

 wait until clk = '1' and clk'event;
 wait for 10*T_CLK;
 wait until clk = '1' and clk'event;
 
 MODULO <= "01"& X"FF"; --511

 wait until clk = '1' and clk'event;
 wait for 1050*T_CLK;
 wait until clk = '1' and clk'event;
 
 nRst <= '0'; 
 wait until clk = '1' and clk'event;
 nRst <= '1';
 wait until clk = '1' and clk'event;
 MODULO <= "00"& X"14"; --20

 wait until clk = '1' and clk'event;
 wait for 40*T_CLK;
 wait until clk = '1' and clk'event;

 assert false report "acabo" severity failure;
 end process;
end test;