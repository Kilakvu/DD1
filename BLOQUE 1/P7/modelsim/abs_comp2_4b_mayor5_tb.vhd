library ieee;
use ieee.std_logic_1164.all;
use ieee.std_logic_unsigned.all;

entity abs_comp2_4b_mayor5_tb is
end entity;

architecture test of abs_comp2_4b_mayor5_tb is
  signal num_comp2:    std_logic_vector(3 downto 0);
  signal num_abs_mayor: std_logic;

  constant TCLK: time := 100 ns;    -- Duracion de cada comb. de entrada

begin
  dut: entity work.abs_comp2_4b_mayor5(rtl)
       port map(num_comp2    => num_comp2,
                num_abs_mayor => num_abs_mayor
		);
process
	begin
	 num_comp2 <= "1000";            

    for i in 1 to 15 loop         
      wait for TCLK;
      num_comp2 <= num_comp2 + 1;        
 end loop;

    wait for TCLK;            
    wait;

  end process;
end test;