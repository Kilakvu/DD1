
library ieee;

use ieee.std_logic_1164.all;

entity secuencias_tb is

end entity;

architecture test of secuencias_tb is
 	signal clk    : std_logic;
	signal an_Rst : std_logic;
	signal p_1    : std_logic;
	signal p_2    : std_logic;
	signal leds   : std_logic_vector(7 downto 0);
	signal seg    : std_logic_vector(7 downto 0);
	constant T_CLK: time:= 100 ns;
begin
dut:   entity work.secuencias(rtl)
 port map (clk => clk,
	   an_Rst => an_Rst,
	   p_1  => p_1,
	   p_2  => p_2,
	   leds => leds ,
	   seg  => seg);
process
begin 
  clk <= '0';
  wait for T_CLK/2;
  clk <= '1';
  wait for T_CLK/2;
end process;

process 
begin
  wait until clk'event and clk = '1';  
    wait until clk'event and clk = '1';  -- Dos ciclos de reloj => Todo debe valer 'U'
      nRst <= '1';                       -- Valor estable a nRst => Todo lo demas debe seguir a 'U'

    wait until clk'event and clk = '1';
      nRst <= '0';                       -- Activacion de reset => flip-flops inicializados

    wait until clk'event and clk = '1';
    wait until clk'event and clk = '1';  -- Inicializacion de entradas sincronas => Todo /= 'U' 
      nP1 <= '1';
      nP2 <= '1';

    wait until clk'event and clk = '1';
    wait until clk'event and clk = '1';
      nRst <= '1';                       -- Desactivacion de reset => Circuito Inicializado

    wait for 70*Tclk;                    -- Prueba 1: Autómatico izquierda
    wait until clk'event and clk = '1';

      nP2 <= '0';                        -- Prueba 2: Automatico derecha
    wait for 6*Tclk;                    
    wait until clk'event and clk = '1';
      nP2 <= '1';

    wait for 70*Tclk;                    
    wait until clk'event and clk = '1';

      nP1 <= '0';                        -- Prueba 3: Pulsado izquierda
    wait for 6*Tclk;                    
    wait until clk'event and clk = '1';
      nP1 <= '1';

    for i in 1 to 20 loop
      nP2 <= '0';
      wait for i*2*Tclk;                    
      wait until clk'event and clk = '1';
      nP2 <= '1';

      wait for 5*Tclk;                    
      wait until clk'event and clk = '1';

    end loop;

      nP1 <= '0';                        -- Prueba 3: Pulsado derecha
    wait for 6*Tclk;                    
    wait until clk'event and clk = '1';
      nP1 <= '1';

    for i in 1 to 20 loop
      nP2 <= '0';                        
      wait for i*2*Tclk;                    
      wait until clk'event and clk = '1';
      nP2 <= '1';

      wait for 5*Tclk;                    
      wait until clk'event and clk = '1';

    end loop;

      nP1 <= '0';                        -- Prueba 1: Automatico izquierda
    wait for 6*Tclk;                    
    wait until clk'event and clk = '1';
      nP1 <= '1';

    wait for 50*Tclk;                    
    wait until clk'event and clk = '1';

    assert false
    report "Fone"
    severity failure;
end process;
end test;