library ieee;
use ieee.std_logic_1164.all;
use ieee.std_logic_unsigned.all;

entity cronometro_3 is port(
 clk       : in std_logic;
 rst_n     : in std_logic;
 --ENTRADAS SINCRONAS--------
 ini_c     : in std_logic; --Contador ascendente hasta 59.9
 ----------------------------
 seg_u     : buffer std_logic_vector(3 downto 0);
 seg_d     : buffer std_logic_vector(3 downto 0);
 dec       : buffer std_logic_vector(3 downto 0);
 seg_u_st1 : buffer std_logic_vector(3 downto 0);
 seg_d_st1 : buffer std_logic_vector(3 downto 0);
 dec_st1   : buffer std_logic_vector(3 downto 0);
 seg_u_st2 : buffer std_logic_vector(3 downto 0);
 seg_d_st2 : buffer std_logic_vector(3 downto 0);
 dec_st2   : buffer std_logic_vector(3 downto 0)
);
end entity;		

architecture rtl of cronometro_3 is
 type t_estado is (ini, CUENTA, ALM_ST1, ALM_ST2);
 signal estado: t_estado;
signal cnt       : std_logic_vector(22 downto 0);
signal tic       : std_logic;
signal ena       : std_logic;
signal eoc_dec   : std_logic;
signal eoc_seg_u : std_logic;
signal eoc_seg_d : std_logic;
signal reset     : std_logic;

constant T_DEC : integer := 5;-- para simulación
begin
 -- Subsistema_1
 process(clk, rst_n)
 begin
   if rst_n = '0' then
     cnt <= (0 => '1',others => '0');
   elsif clk'event and clk = '1' then
     if tic = '1' or reset = '1' then
       cnt <= (0 => '1',others => '0');
     else
       cnt <= cnt + 1;
     end if;
   end if;  
 end process;

 tic <= '1' when cnt = T_DEC else '0';
 -- Para sincronizar la cuenta con inic_c
 reset <= '1' when ini_c = '1' and estado = ini else '0'; 
 -- Fin subsistema_1


 -- Subsistema_2
 process(clk, rst_n)
 begin
  if rst_n = '0' then
    ena <= '0';
  elsif clk'event and clk = '1' then
    if ini_c = '1' then
      ena <= '1';
    elsif (seg_d&seg_u&dec) = X"599" and tic = '1' then
      ena <= '0';
    end if;
  end if;  
 end process;



 -- Fin subsistema_2
 -- Subsistema_3
 
process(clk, rst_n)
 begin
   if rst_n = '0' then
     dec <= (others => '0');
   elsif clk'event and clk = '1' then
   if reset = '1' then
	dec <= (others => '0');
     elsif  ena = '1' and tic = '1' then
       if eoc_dec = '1' then
         dec <= (others => '0');
       else
         dec <= dec + 1;
       end if;
     end if;
   end if;  
 end process;

 eoc_dec <= '1' when dec = 9 else 
	    '0'; --ERROR '9' and ena = '1'

process(clk, rst_n)
  begin
    if rst_n = '0' then
      seg_u <= (others => '0');
    elsif clk'event and clk = '1' then
	if reset = '1' then
	seg_u <= (others => '0');
     elsif eoc_dec = '1' and tic = '1' then
        if eoc_seg_u = '1' then
          seg_u <= (others => '0');
        else
          seg_u <= seg_u + 1;
        end if;
      end if;
    end if; 
  end process;

 eoc_seg_u <= '1' when eoc_dec = '1' and seg_u = 9 else --ERROR '9'
			  '0';
 
 process(clk, rst_n)
  begin
    if rst_n = '0' then
      seg_d <= (others => '0');
    elsif clk'event and clk = '1' then
	if reset = '1' then
	seg_d <= (others => '0');
     elsif eoc_seg_u = '1' and tic = '1' then
        if eoc_seg_d = '1' then
          seg_d <= (others => '0');
        else
          seg_d <= seg_d + 1;
        end if;
      end if;
    end if;  
  end process;

 eoc_seg_d <= '1' when eoc_seg_u = '1' and seg_d = 5 else --ERROR '9'
			  '0'; 

-- Fin subsistema_3

-- Subsistema_4

 process(clk, rst_n)
 begin
   if rst_n = '0' then
	estado <= ini;
    seg_u_st1 <= (others => '0');
    seg_d_st1 <= (others => '0');
    dec_st1   <= (others => '0');
    seg_u_st2 <= (others => '0');
    seg_d_st2 <= (others => '0');
    dec_st2   <= (others => '0');
   elsif clk'event and clk = '1' then
     case estado is
      when ini =>
				if ini_c = '1' then
				estado <= CUENTA;
				end if;
	  when CUENTA =>
				if ini_c = '1' then
				estado <= ALM_ST1;
				seg_u_st1 <= seg_u;
				seg_d_st1 <= seg_d;
				dec_st1   <= dec;
				end if;
	  when ALM_ST1 =>
				if ini_c = '1' then
				estado <= ALM_ST2;
				seg_u_st2 <= seg_u;
				seg_d_st2 <= seg_d;
				dec_st2   <= dec;
				end if;

	  when ALM_ST2 =>
				if (seg_d&seg_u&dec) = X"599" then
				estado <= ini;
				end if;
			end case;
  
   end if;  
 end process;


-- Fin subsistema_4

end rtl;