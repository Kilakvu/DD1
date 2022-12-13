 
library ieee;
use ieee.std_logic_1164.all;
use ieee.std_logic_unsigned.all;

entity banco_reg_dp_tb is

end entity;

architecture test of banco_reg_dp_tb is
	signal clk: 	 	 std_logic;
 	signal nRst: 		 std_logic;
	signal WE:		 std_logic;
	signal Dir_WR:		 std_logic_vector(3 downto 0);
	signal ENA:		 std_logic_vector(3 downto 0);
 	signal Din: 		 std_logic_vector(31 downto 0);
 	signal Dir_RD_Byte: 	 std_logic_vector(3 downto 0);
 	signal Dout_Byte: 	 std_logic_vector(31 downto 0);
	
	constant T_CLK: time:= 100 ns;

begin
  
  dut: entity work.banco_reg_dp(estructural)
    port map ( clk => clk,
               nRst => nRst,
               WE => WE,
               Dir_WR => Dir_WR,
               Din => Din,
               Dir_RD_Byte => Dir_RD_Byte,
               Dout_Byte => Dout_Byte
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
WE <= '0';
Dir_WR <= "0000";
Din <= "00000000000000000000000000000000";
Dir_RD_Byte<= "0000";
wait for T_CLK;
nRst <= '1';
wait for 2*T_CLK;
WE <= '1';
Dir_WR <= "0010";
Din <= "11110000000000000000000000001111";
Dir_RD_Byte<= "0001";
wait for T_CLK;
WE <= '0';
for i in 0 to 15 loop
wait for T_CLK;
Dir_RD_Byte<= Dir_RD_Byte +1;
end loop;
wait for T_CLK;
WE <= '1';
Dir_WR <= "0111";
Dir_RD_Byte <= "0000";
Din <= "00000000000111111110000000000000";
wait for T_CLK;
WE <= '0';
wait for 2*T_CLK;



for i in 0 to 15 loop
wait for T_CLK;
Dir_RD_Byte<= Dir_RD_Byte +1;
end loop;

wait for 10*T_CLK;
Dir_WR <= "1101";
Dir_RD_Byte<= "0010";
assert(false) report "FIN" severity failure;
  end process;
end test;