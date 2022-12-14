
library ieee;
use ieee.std_logic_1164.all;

entity tb_mult3serie is
end entity;

architecture test of tb_mult3serie is
  signal clk    : std_logic;
  signal an_rst : std_logic;
  signal E      : std_logic;
  signal Y      : std_logic;
  
  constant T_CLK: time:= 100 ns;
  begin
    dut: entity work.mult3serie(rtl)
        port map( clk => clk,
                  an_rst => an_rst,
                  E => E,
                  Y => Y);

   reloj: process
      begin
         clk <= '0';
         wait for T_CLK/2;
         clk <= '1';
         wait for T_CLK/2;
      end process;
      
    proc_estados : process
    begin
      
      E <= '0';
      an_rst <= '0';
      wait until clk'event and clk = '1';
      wait until clk'event and clk = '1';
      an_rst <= '1';
      wait until clk'event and clk = '1';
      E <= '1';
      wait until clk'event and clk = '1';
      E <= '1';
      wait until clk'event and clk = '1';
      E <= '1';
      wait until clk'event and clk = '1';
      E <= '1';
      wait until clk'event and clk = '1';
      E <= '0';
      wait until clk'event and clk = '1';
      E <= '1';
      wait until clk'event and clk = '1';
      E <= '0';
      wait until clk'event and clk = '1';
      E <= '0';
      
      wait;
    end process proc_estados;
  end architecture test;
