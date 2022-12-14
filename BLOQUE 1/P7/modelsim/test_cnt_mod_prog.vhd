-- Test del Modelo VHDL sintetizable de un contador de modulo programable

-- Pruebas que se realizan:
-- 1.- Secuencia de reset
-- 2.- Pruebas de cuenta BCD y binaria
 
-- Version: 1.0
-- Fecha:   6-10-2020
-- Autor:   Atahualpa Yupanqui
 
library ieee;
use ieee.std_logic_1164.all;
use ieee.std_logic_unsigned.all;

entity test_cnt_mod_prog is
end entity;

architecture test of test_cnt_mod_prog is
  signal nRst: std_logic;
  signal clk:  std_logic;
  signal ctrl:  std_logic;
  signal Q:    std_logic_vector(3 downto 0);

  constant Tclk: time := 100 ns;

begin
  dut: entity work.cnt_mod_prog(rtl)
       port map (nRst => nRst,
                 clk  => clk,
                 ctrl  => ctrl,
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
      ctrl <= '0';

    wait until clk'event and clk = '1';
    wait until clk'event and clk = '1';
      nRst <= '1';                       -- Desactivacion de reset => Circuito Inicializado

                                         -- Fin de secuencia de reset

    -- Cuenta una vuelta entera en BCD y algo mas...
    wait until Q = 9;
    wait until Q = 3;
                             
    wait until clk'event and clk = '1';
      ctrl <= '1';


    -- Cuenta una vuelta entera binaria y algo ma?s
    wait until Q = 15;
    wait until Q = 3;




    assert false
    report "Fone"
    severity failure;
  
  end process;
end test;