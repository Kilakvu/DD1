-- Test del Modelo VHDL sintetizable de un contador descendente de 16 bits con reset sincrono activo a nivel alto

-- Pruebas que se realizan:
-- 1.- Secuencia de reset
-- 2.- Pruebas de cuenta y de reset sincrono
 
-- Version: 1.0
-- Fecha:   6-10-2020
-- Autor:   Atahualpa Yupanqui
 
library ieee;
use ieee.std_logic_1164.all;
use ieee.std_logic_unsigned.all;

entity test_cnt_16b_dwn_rst is
end entity;

architecture test of test_cnt_16b_dwn_rst is
  signal nRst: std_logic;
  signal clk:  std_logic;
  signal rst:  std_logic;
  signal Q:    std_logic_vector(15 downto 0);

  constant Tclk: time := 100 ns;

begin
  dut: entity work.cnt_16b_dwn_rst(rtl)
       port map (nRst => nRst,
                 clk  => clk,
                 rst  => rst,
                 Q    => Q);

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
      rst <= '0';

    wait until clk'event and clk = '1';
    wait until clk'event and clk = '1';
      nRst <= '1';                       -- Desactivacion de reset => Circuito Inicializado

                                         -- Fin de secuencia de reset

    wait for 10*Tclk;
    wait until clk'event and clk = '1';  --  10 ciclos de cuenta antes del reset sincrono

      rst <= '1';                        -- reset sincrono
    wait until clk'event and clk = '1';  
      rst <= '0';      

    wait until Q = 0;              -- Espera a que se de la vuelta y algún ciclo más adicional
    wait until Q = X"FFF0";
                             

    wait for 10*Tclk;                     -- Espera cinco ciclos
    wait until clk'event and clk = '1';

    assert false
    report "Fone"
    severity failure;
  
  end process;
end test; 