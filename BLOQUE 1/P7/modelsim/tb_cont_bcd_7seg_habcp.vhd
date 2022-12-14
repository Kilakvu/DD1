
library ieee;
use ieee.std_logic_1164.all;

entity tb_cont_bcd_7seg_habcp is
end entity;

architecture testbench of tb_cont_bcd_7seg_habcp is
  signal clk         : std_logic;
  signal an_rst      : std_logic;
  signal pulse : std_logic;
  signal segDisp : std_logic_vector(6 downto 0);
  --
  constant TCLK : time := 20 ns; -- 50 MHz clock
  
begin
  
  dut: entity work.cont_bcd_7seg_habcp(rtl)
    port map ( clk => clk,
               an_rst => an_rst,
               pulse => pulse,
               segDisp =>segDisp
               );

  
  proc_clk: process
  begin
    clk <= '1';
    for i in 1 to 110*2 loop
      wait for TCLK/2;
      clk <= not clk;
    end loop;
    wait;
  end process proc_clk;
  
  proc_cont: process
  begin
  

   an_rst <= '0';
   pulse <= '1';
    wait until clk'event and clk = '1'; 
    an_rst <= '1';  
     wait until clk'event and clk = '1';
     pulse <= '1';
     wait until clk'event and clk = '1'; 
     wait until clk'event and clk = '1'; 
     wait until clk'event and clk = '1'; 
     wait until clk'event and clk = '1'; 
     wait until clk'event and clk = '1'; 
     pulse <= '0';    
     wait until clk'event and clk = '1'; 
     wait until clk'event and clk = '1'; 
     wait until clk'event and clk = '1';
     pulse <= '1'; 
     wait until clk'event and clk = '1'; 
     pulse <= '0';   
     wait until clk'event and clk = '1';
     pulse <= '1'; 
     wait until clk'event and clk = '1'; 
     pulse <= '0';   
     wait until clk'event and clk = '1';
     pulse <= '1'; 
     for i in 0 to 8 loop
	pulse <= '0';
	wait until clk'event and clk = '1'; 
	wait until clk'event and clk = '1'; 
	wait until clk'event and clk = '1'; 
	pulse <= '1';
	wait until clk'event and clk = '1';
	end loop;

     
     wait;
  end process proc_cont;
  

end architecture testbench; -- of tb_cont_bcd_2dig