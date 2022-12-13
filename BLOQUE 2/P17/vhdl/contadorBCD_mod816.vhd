
library ieee;
use ieee.std_logic_1164.all;
use ieee.std_logic_unsigned.all;

entity contadorBCD_mod816 is 
 port(
      nRst: in std_logic;
	  clk:  in std_logic;
      ena:  in std_logic;
      U:    buffer std_logic_vector( 3 downto 0);
      D:    buffer std_logic_vector( 3 downto 0);
	  C:    buffer std_logic_vector( 3 downto 0)
	);
end entity;

architecture rtl of contadorBCD_mod816 is
signal rst:  std_logic;
signal cout_U: std_logic;
signal cout_D: std_logic;
begin

--Cont_BCD_CIN
process(clk,nRst)
begin
 if nRst='0' then 
  U <= (others => '0');
 elsif clk='1' and clk'event then
  if rst = '1' then 
     U <= (others => '0');
  elsif ena = '1' then
   if cout_U ='1' then 
    U <= (others => '0');
   else
   U <= U +1;
   end if;
  end if;
 end if;
end process;

cout_U <= '1' when U=9 else
        '0';

--Cont_BCD_ENA
process(clk,nRst)
begin
 if nRst='0' then 
  D <= (others => '0');
 elsif clk='1' and clk'event then
  if rst = '1' then 
     D <= (others => '0');
  elsif cout_U = '1' then
   if cout_D= '1' then
    D <= (others => '0');
   else
    D<=D+1;
   end if;
  end if;
 end if;
end process;

cout_D <= '1' when D=9 and U=9 else
        '0';

--Count_BCD_Centenas
process(clk,nRst)
begin
 if nRst='0' then 
  C <= (others => '0');
 elsif clk='1' and clk'event then
  if rst = '1' then 
     C <= (others => '0');
  elsif cout_D = '1' then
   C<=C+1;
  end if;
 end if;
end process;



--Comparador
 rst <= '1' when  C=8 and D=1 and U=5 and ena ='1' else
        '0';
		
end rtl;