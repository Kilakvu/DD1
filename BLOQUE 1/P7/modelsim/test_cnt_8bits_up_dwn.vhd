-- Test del Modelo VHDL sintetizable de un contador reversible de 8 bits
-- Pruebas que se realizan:
-- 1.- Secuencia de reset
-- 2.- Pruebas de cuenta ascendente y descendente

-- Version: 1.0
-- Fecha:   6-10-2020
-- Autor:   Atahualpa Yupanqui
 
library ieee;
use ieee.std_logic_1164.all;
use ieee.std_logic_unsigned.all;

entity test_cnt_8bits_up_dwn is
end entity;

architecture test of test_cnt_8bits_up_dwn is
  signal nRst: std_logic;
  signal clk:  std_logic;
  signal nup_dwn:  std_logic;
  signal Q:    std_logic_vector(7 downto 0);

  constant Tclk: time := 100 ns;

begin
  dut: entity work.cnt_8bits_up_dwn(rtl)
       port map (nRst => nRst,
                 clk  => clk,
                 nup_dwn  => nup_dwn,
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
      nup_dwn <= '0';

    wait until clk'event and clk = '1';
    wait until clk'event and clk = '1';
      nRst <= '1';                       -- Desactivacion de reset => Circuito Inicializado

                                         -- Fin de secuencia de reset

    -- Cuenta una vuelta enteras ascendente y algo mas...
    wait until Q = 255;
    wait until Q = 10;
                             
    wait until clk'event and clk = '1';
      nup_dwn <= '1';


    -- Cuenta hasta cero y una vuelta entera descendente
    wait until Q = 0;
    wait until Q = 0;




    assert false
    report "Fone"
    severity failure;
  
  end process;
end test; 