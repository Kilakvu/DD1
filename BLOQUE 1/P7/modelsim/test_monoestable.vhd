-- Test del Modelo VHDL sintetizable de un monoestable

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

entity test_monoestable is
end entity;

architecture test of test_monoestable is
  signal nRst:   std_logic;
  signal clk:    std_logic;
  signal nP1:      std_logic;
  signal pulso_out: std_logic;

  constant Tclk: time := 100 ns;


begin
  dut: entity work.monoestable(rtl)
       port map (nRst    => nRst,
                 clk     => clk,
                 nP1       => nP1,
                 pulso_out => pulso_out);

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
      nP1 <= '1';				-- Pulsador inactivo

    wait until clk'event and clk = '1';
    wait until clk'event and clk = '1';
      nRst <= '1';                       -- Desactivacion de reset => Circuito Inicializado
                                         -- Fin de secuencia de reset

    -- Pulso de disparo                             
    wait for 2*Tclk;
    wait until clk'event and clk = '1';
      nP1 <= '0';                
    wait until clk'event and clk = '1';
      nP1 <= '1';                

    -- Espera a fin de pulso de salida
    wait until pulso_out'event and pulso_out = '0';


    -- Pulso de disparo con re-disparo                            
    wait for 2*Tclk;
    wait until clk'event and clk = '1';
      nP1 <= '0';                
    wait until clk'event and clk = '1';
      nP1 <= '1';                

    -- re-disparo
    wait for 2*Tclk;
    wait until clk'event and clk = '1';
      nP1 <= '0';                
    wait for 3*Tclk;
    wait until clk'event and clk = '1';
      nP1 <= '1';                

    -- Espera a fin de pulso de salida
    wait until pulso_out'event and pulso_out = '0';

    wait until clk'event and clk = '1';

    assert false
    report "Fone"
    severity failure;
  
  end process;
end test; 