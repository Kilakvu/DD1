
library ieee;
use ieee.std_logic_1164.all;
use ieee.std_logic_unsigned.all;

entity secuencias is
  port( clk    :in std_logic;
	an_Rst :in std_logic;
	p_1    :in std_logic;
	p_2    :in std_logic;
	leds   :buffer std_logic_vector(7 downto 0);
	seg    :buffer std_logic_vector(7 downto 0));
end entity;

architecture rtl of secuencias is

signal modo : std_logic;
signal p1_aux :std_logic_vector(1 downto 0);

signal shift: std_logic;
signal p2_aux :std_logic_vector(1 downto 0);

signal tic_1s : std_logic;
signal aux_timer : std_logic_vector(23 downto 0);
--constant fdc_timer: natural := 4;          -- descomentar para simulacion
constant fdc_timer: natural := 12000000; -- descomentar para sintesis 


 
type t_estado is (periodica_d,periodica_i,sec_d,sec_i);
signal estado : t_estado;

signal nL_R :std_logic;
signal ENA_SHIFT : std_logic;
signal D_in:      std_logic;
signal cuenta_leds : std_logic_vector (2 downto 0);

begin
--Conformador
proc_p1 : process (clk,an_Rst)
begin
if an_Rst = '0' then 

  p1_aux <= "11";
  p2_aux <= "11";

 elsif clk'event and clk = '1' then

  p1_aux(0) <= p_1;
  p1_aux(1) <= p1_aux(0);

  p2_aux(0) <= p_2;
  p2_aux(1) <= p2_aux(0);

end if;
end process proc_p1;

modo <= '1' when p_1 = '0' and p1_aux = "10" else
	'0';

shift <= '1' when p_2 = '0' and p2_aux = "10" else
	'0';

--Timer
proc_timer: process (clk,an_Rst)
begin
if an_Rst = '0' then 

  aux_timer <=(0 => '1', others => '0');

  elsif clk'event and clk = '1' then

 	if tic_1s = '1' then

		aux_timer <=(0 => '1', others => '0');

	else

		aux_timer <= aux_timer + 1;

	end if;
 end if;
end process proc_timer;

tic_1s <= '1' when aux_timer = fdc_timer else 
	  '0';

--Automata
proc_autom_estados : process(clk,an_Rst)
begin

if an_Rst = '0' then

 estado <= periodica_i;

elsif clk'event and clk = '1' then

	case estado is

	 when periodica_i =>
	  if shift = '1' then
	    estado <= periodica_d;
	  elsif modo = '1' then
	    estado <= sec_i;
	  end if;

	 when periodica_d =>
	  if shift = '1' then
	    estado <= periodica_i;
	  elsif modo = '1' then
	    estado <= sec_i;
	  end if;

	when sec_d =>
	 if modo = '1' then
	    estado <= sec_i;
	 end if;

	when sec_i =>
	 if modo = '1' then
	    estado <= periodica_i;
	 end if;

	end case;
end if;
end process proc_autom_estados;

ENA_SHIFT <= tic_1s when estado = periodica_i or estado = periodica_d else
	    shift;
nL_R	  <= '0' when estado = periodica_i or estado = sec_i else
	     '1';
 -- Multiplexor
  D_in <= leds(7) when nL_R = '0' else
          leds(0);

-- Registro de desplazamiento
  process(clk, an_Rst)
  begin
    if an_Rst = '0' then
      LEDs <= (0 => '1', others => '0');
      
    elsif clk'event and clk = '1' then
	if ENA_SHIFT = '1' then
		if nL_R = '0' then
		leds <= leds(6 downto 0) & D_in;
		else
		leds <= D_in & leds(7 downto 1);
		end if;
	end if;
    end if;
end process;

  seg <= "11001111" when LEDs = 1 else 
          "10010010" when LEDs = 2 else
          "10000110" when LEDs = 4 else
          "11001100" when LEDs = 8 else
          "10100100" when LEDs = 16 else
          "11100000" when LEDs = 32 else
          "10001111" when LEDs = 64 else
	  "10000000" when LEDs = 128 else
          "XXXXXXXX";


end rtl;