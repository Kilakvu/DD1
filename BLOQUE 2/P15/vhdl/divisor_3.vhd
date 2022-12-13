library ieee;
use ieee.std_logic_1164.all;
use ieee.std_logic_unsigned.all;

entity divisor_3 is
port(clk:       in     std_logic;
     nRst:      in     std_logic;
     f_div_250: buffer std_logic;
     f_div_125: buffer std_logic;
     f_div_50:  buffer std_logic);
end entity;

architecture rtl of divisor_3 is
  signal cnt_div_250: std_logic_vector(5 downto 0);

  signal cnt_div_125 : std_logic_vector(1 downto 0);
  signal ff_div_125 : std_logic;

  signal cnt_div_50 : std_logic_vector(2 downto 0);
 
 

constant contador_250: natural:= 23; --(24-1)

begin
  -- Complete la descripción del circuito

contador_modulo_24 : process(clk,nRst)
begin
if nRst = '0' then
     cnt_div_250 <= (others => '0');
      
    elsif clk'event and clk = '1' then
      if f_div_250 = '1' then       
        cnt_div_250 <= (others => '0');
	else
	cnt_div_250 <= cnt_div_250 + 1;

      end if;
end if;
end process contador_modulo_24;

  f_div_250 <= '1' when cnt_div_250 = contador_250 else
	     '0';



contador_modulo_48 : process(clk,nRst)
begin
if nRst = '0' then
     cnt_div_125 <= (others => '0');
      
    elsif clk'event and clk = '1' then
 if f_div_250 = '1' then 
      if ff_div_125 = '1' then       
        cnt_div_125 <= (others => '0');
	else
	cnt_div_125 <= cnt_div_125 + 1;
      end if;
 end if;
end if;
end process contador_modulo_48;

  ff_div_125 <= '1' when cnt_div_125 = 1 else
	     '0';

 f_div_125 <= '1' when ff_div_125 = '1' and f_div_250 = '1' else
		'0';

contador_modulo_120 : process(clk,nRst)
begin
if nRst = '0' then
     cnt_div_50 <= (others => '0');
      
    elsif clk'event and clk = '1' then
 if f_div_250 = '1' then 
      if f_div_50 = '1' then       
        cnt_div_50 <= (others => '0');
	else
	cnt_div_50 <= cnt_div_50 + 1;
      end if;
 end if;
end if;
end process contador_modulo_120;

  f_div_50 <= '1' when cnt_div_50 = 4  and f_div_125 <= '1' else
	     '0';


end rtl;