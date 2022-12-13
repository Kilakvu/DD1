 
library ieee;
use ieee.std_logic_1164.all;
use ieee.std_logic_unsigned.all;

entity acumulador_tb is

end entity;

architecture test of acumulador_tb is
	signal clk: 	 	 std_logic;
 	signal nRst: 		 std_logic;
	signal INI:		 std_logic;
	signal ENA:		 std_logic;
 	signal E: 		 std_logic_vector(7 downto 0);
 	signal S: 		 std_logic_vector(7 downto 0);
	
	constant T_CLK: time:= 100 ns;

begin
  
  dut: entity work.acumulador(rtl)
    port map ( clk => clk,
               nRst => nRst,
               INI => INI,
               ENA => ENA,
               E => E,
               S => S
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
E <= X"00";
INI <= '1';
ENA <= '1';
wait until clk'event and clk = '1';
INI <= '0';
ENA <= '0';
wait for 2*T_CLK;

wait until clk'event and clk = '1';
nRst <= '1';
wait for T_CLK;
E <= "00000001";
wait for T_CLK;
wait until clk'event and clk = '1';
ENA <= '1';
INI <= '1';
wait until clk'event and clk = '1';
INI <= '0';

for i in 0 to 15 loop
wait until clk'event and clk = '1';
E<= E + 1;
end loop;

wait for 2*T_CLK;
wait until clk'event and clk = '1';
ENA <= '0';
wait for 2*T_CLK;

for i in 0 to 15 loop
wait until clk'event and clk = '1';
E<= E + 1;
end loop;
wait until clk'event and clk = '1';
ENA <= '1';
INI <= '1';
wait until clk'event and clk = '1';
INI <= '0';

for i in 0 to 15 loop
wait until clk'event and clk = '1';
E<= E + 1;
end loop;


assert(false) report "FIN" severity failure;
  end process;
end test;