-- Test del Modelo VHDL sintetizable de un contador ascendente de 4 bits con enable activo a nivel alto

-- Pruebas que se realizan:
-- 1.- Secuencia de reset
-- 2.- Secuencia en que se dan todas las posibles combinaciones de recepcion de bits en los 3 ultimos ciclos
 
-- Version: 1.0
-- Fecha:   6-10-2020
-- Autor:   Atahualpa Yupanqui
 
library ieee;
use ieee.std_logic_1164.all;
use ieee.std_logic_unsigned.all;

entity test_cnt_1s_3T is
end entity;

architecture test of test_cnt_1s_3T is
  signal nRst:   std_logic;
  signal clk:    std_logic;
  signal E:      std_logic;
  signal Num_1s: std_logic_vector(1 downto 0);

  constant Tclk: time := 100 ns;

  constant secuencia: std_logic_vector(11 downto 0) := X"2E0"; -- Secuencia auxiliar para generacion de combinaciones

begin
  dut: entity work.cnt_1s_3T(rtl)
       port map (nRst   => nRst,
                 clk    => clk,
                 E      => E,
                 Num_1s => Num_1s);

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
      E <= '0';

    wait until clk'event and clk = '1';
    wait until clk'event and clk = '1';
      nRst <= '1';                       -- Desactivacion de reset => Circuito Inicializado
                                         -- Fin de secuencia de reset
                             
    for i in 2 to 11 loop
      E <= secuencia(i);                
      wait until clk'event and clk = '1';

    end loop;

    wait until clk'event and clk = '1';

    assert false
    report "Fone"
    severity failure;
  
  end process;
end test; 