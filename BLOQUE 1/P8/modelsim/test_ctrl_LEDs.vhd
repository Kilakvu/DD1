-- Test de un circuito de control de encendido de LEDs
-- Pruebas: Se prueban los 4 modos de operacion del circuito
-- automatico izquierda y derecha, manual izquierda y manual derecha

-- Autor: Atahualpa Yupanqui
-- Fecha: 16/10/2020
-- Version 1.0

library ieee;
use ieee.std_logic_1164.all;

entity test_ctrl_LEDs is
end entity;

architecture test of test_ctrl_LEDs is
  signal clk:  std_logic;
  signal nRst: std_logic;
  signal nP1:  std_logic;
  signal nP2:  std_logic;
  signal LEDs: std_logic_vector(7 downto 0);
  signal nSeg: std_logic_vector(7 downto 0);

  constant Tclk: time := 100 ns;

begin

--  dut: entity work.ctrl_LEDs(rtl_1)
  dut: entity work.ctrl_LEDs(rtl_2)
       port map(clk  => clk,
                nRst => nRst,
                nP1  => nP1,
                nP2  => nP2,
                LEDs => LEDs,
                nSeg => nSeg);

  process
  begin
    clk <= '0';
    wait for Tclk/2;

    clk <= '1';
    wait for Tclk/2;

  end process;

  process
  begin                                  -- Inicio de secuencia de reset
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

