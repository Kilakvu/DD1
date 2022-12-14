

library ieee;
use ieee.std_logic_1164.all;
use ieee.std_logic_unsigned.all;

entity cont_bcd_7seg_habcp is
  port ( clk, an_rst : in     std_logic;
         pulse           : in     std_logic;
         segDisp: buffer std_logic_vector( 6 downto 0)
         );
         
end entity cont_bcd_7seg_habcp;

architecture rtl of cont_bcd_7seg_habcp is
  signal Q:  std_logic_vector(1 downto 0);
  signal c_in: std_logic;
  signal cuenta:  std_logic_vector(3 downto 0);
begin


proc_estado: process (clk,an_rst)
begin
  if an_rst = '0' then
    Q <= "11";
   
  elsif clk'event and clk = '1' then
    Q(0) <= pulse;
    Q(1) <= Q(0);
    
    end if;
  end process proc_estado;
  
 c_in <= '1' when Q(0) = '0' and Q(1) = '1' else
		'0';

cont: process (clk,an_rst,c_in)
begin

if an_rst = '0' then
    cuenta <= "0000";
   
 elsif clk'event and clk = '1' then
  
  if c_in = '1' then
  
      if(cuenta = "1001") then
        cuenta <= (others =>'0');
      else
        cuenta <= cuenta +1;
      end if;
	end if;
        
end if;

  end process cont;
  
  
display: process (cuenta)
begin
case cuenta is
			when "0000" => segDisp <= "0000001"; -- 0
        when "0001" => segDisp <= "1001111"; -- 1
        when "0010" => segDisp <= "0010010"; -- 2
        when "0011" => segDisp <= "0000110"; -- 3
        when "0100" => segDisp <= "1001100"; -- 4
        when "0101" => segDisp <= "0100100"; -- 5
        when "0110" => segDisp <= "0100000"; -- 6
        when "0111" => segDisp <= "0001111"; -- 7
        when "1000" => segDisp <= "0000000"; -- 8
        when "1001" => segDisp <= "0001100"; -- 9
      when others => segDisp <= "XXXXXXX";

end case;


end process display;  
  
  
  
  
  
  
end architecture rtl;
