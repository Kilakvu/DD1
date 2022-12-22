 
library ieee;
use ieee.std_logic_1164.all;
use ieee.std_logic_unsigned.all;

entity conv_BCD_a_BIN_sec_DP_tb is

end entity;

architecture test of conv_BCD_a_BIN_sec_DP_tb is
	signal	digito: 		 std_logic_vector(3 downto 0);
	signal	peso_digito:	 std_logic_vector(1 downto 0);
	signal	we_digito:		 std_logic;
	signal	start: 			 std_logic;
	signal	clk:			 std_logic;
	signal	nRst: 			 std_logic;
	signal	fin_op:			 std_logic;
	signal	RESULTADO:		 std_logic_vector(13 downto 0);
	
	constant T_CLK: time:= 100 ns;

begin
  
  dut: entity work.conv_BCD_a_BIN_sec_DP(rtl)
    port map ( clk => clk,
               nRst => nRst,
               digito => digito,
               peso_digito => peso_digito,
               we_digito => we_digito,
               start => start,
		fin_op => fin_op,
		RESULTADO => RESULTADO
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
we_digito <= '0';
digito <= "0000";
peso_digito <= "00";
start<='0';
wait until clk = '1' and clk'event;
wait for T_CLK;
wait until clk = '1' and clk'event;
nRst <= '1';
wait until clk = '1' and clk'event;
wait until clk = '1' and clk'event;
we_digito <= '1';
----------------------------------------------ESCRIBIMOS EL NUMERO BCD
digito <= "0001";
peso_digito <= "00";				--BCD: 1471
wait until clk = '1' and clk'event;
digito <= "0100";
peso_digito <= "01";
wait until clk = '1' and clk'event;
digito <= "0111";
peso_digito <= "10";
wait until clk = '1' and clk'event;
digito <= "0001";
peso_digito <= "11";
wait until clk = '1' and clk'event;
start <= '1';
wait until clk = '1' and clk'event;
wait for 4*T_CLK;
wait until clk = '1' and clk'event;


assert(false) report "FIN" severity failure;
  end process;
end test;