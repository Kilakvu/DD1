-- Test del Modelo VHDL sintetizable de un detector de flancos configurable

-- Pruebas que se realizan:
-- 1.- Secuencia de reset
-- 2.- Secuencia en que se generan pulsos para probar la detcción de flancos de subida y de bajada
-- 3.- Se generan pulsos breves de un ciclo y largos de más de un pulso
 
-- Version: 1.0
-- Fecha:   6-10-2020
-- Autor:   Atahualpa Yupanqui
 
library ieee;
use ieee.std_logic_1164.all;
use ieee.std_logic_unsigned.all;

entity test_detector_flancos is
end entity;

architecture test of test_detector_flancos is
  signal nRst:   std_logic;
  signal clk:    std_logic;
  signal E:      std_logic;
  signal up_down: std_logic;
  signal S:      std_logic;

  constant Tclk: time := 100 ns;


begin
  dut: entity work.detector_flancos(rtl)
       port map (nRst    => nRst,
                 clk     => clk,
                 E       => E,
                 up_down => up_down,
                 S       => S);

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
    wait until clk'event and clk = '1';  
      E <= '0';				-- Entrada inactivo
      up_down <= '0';

    wait until clk'event and clk = '1';
    wait until clk'event and clk = '1';
      nRst <= '1';                       -- Desactivacion de reset => Circuito Inicializado
                                         -- Fin de secuencia de reset

    -- deteccion de flanco de subida                             
    wait for 2*Tclk;
    wait until clk'event and clk = '1';
      E <= '1';                


    wait until clk'event and clk = '1';
      E <= '0';                

    wait until clk'event and clk = '1';
      E <= '1';                

    wait for 2*Tclk;
    wait until clk'event and clk = '1';
      E <= '0';                


    -- deteccion de flanco de bajada                             
      up_down <= '1';

    wait for 2*Tclk;				-- Detección extraña ??????????????????
    wait until clk'event and clk = '1';
      E <= '1';                


    wait until clk'event and clk = '1';
      E <= '0';                

    wait until clk'event and clk = '1';
      E <= '1';                

    wait until clk'event and clk = '1';
      E <= '0';                

    wait for 5*Tclk;
    wait until clk'event and clk = '1';
      E <= '1';                


    wait until clk'event and clk = '1';

    assert false
    report "Fone"
    severity failure;
  
  end process;
end test; 