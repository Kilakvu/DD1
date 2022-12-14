-- Test de un segundero
-- Pruebas: Se prueba el modulo de cuenta y la actividad del reset y enable

-- Autor: Atahualpa Yupanqui
-- Fecha: 16/10/2020
-- Version 1.0

library ieee;
use ieee.std_logic_1164.all;

entity test_segundero is
end entity;

architecture test of test_segundero is
  signal clk:    std_logic;
  signal nRst:   std_logic;
  signal nreset: std_logic;
  signal ena:    std_logic;
  signal Q:      std_logic_vector(7 downto 0);

  constant Tclk: time := 100 ns;

begin

  dut: entity work.segundero(rtl)
       port map(clk    => clk,
                nRst   => nRst,
                nreset => nreset,
                ena    => ena,
                Q      => Q);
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
      nreset <= '1';
      ena <= '0';

    wait until clk'event and clk = '1';
    wait until clk'event and clk = '1';
      nRst <= '1';                       -- Desactivacion de reset => Circuito Inicializado

    wait for 70*Tclk;                    -- Prueba 1: Cuando no esta hhabilitado, no cuenta 
    wait until clk'event and clk = '1';

      ena <= '1';                        -- Prueba 2: Habilitación de cuenta

    wait until Q = X"53";                  
    wait until Q = X"17";
    wait until clk'event and clk = '1';  -- Prueba 3: operacion del reset


      nreset <= '0';              
    wait until clk'event and clk = '1';
      nreset <= '1';              

    wait until Q = X"38";  
    wait until clk'event and clk = '1';

    assert false
    report "Fone"
    severity failure;

  end process;
end test;

