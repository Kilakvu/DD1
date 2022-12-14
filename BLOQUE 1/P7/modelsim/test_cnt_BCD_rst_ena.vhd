-- Test del Modelo VHDL sintetizable de un contador BCD con reset sincrono y habilitacion
-- Pruebas que se realizan:
-- 1.- Secuencia de reset
-- 2.- Pruebas de cuenta habilitando e inhabilitando a rafagas y de reset sincrono
 
-- Version: 1.0
-- Fecha:   6-10-2020
-- Autor:   Atahualpa Yupanqui
 
library ieee;
use ieee.std_logic_1164.all;
use ieee.std_logic_unsigned.all;

entity test_cnt_BCD_rst_ena is
end entity;

architecture test of test_cnt_BCD_rst_ena is
  signal nRst: std_logic;
  signal clk:  std_logic;
  signal ena:  std_logic;
  signal rst:  std_logic;
  signal Q:    std_logic_vector(3 downto 0);

  constant Tclk: time := 100 ns;

begin
  dut: entity work.cnt_BCD_rst_ena(rtl)
       port map (nRst => nRst,
                 clk  => clk,
                 ena  => ena,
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
      ena <= '0';
      rst <= '0';

    wait until clk'event and clk = '1';
    wait until clk'event and clk = '1';
      nRst <= '1';                       -- Desactivacion de reset => Circuito Inicializado

                                         -- Fin de secuencia de reset

    wait for 3*Tclk;
    wait until clk'event and clk = '1';  --  3 ciclos inhabilitado => no cuenta 

      ena <= '1';                        -- Habilitado una vuelta entera y algo mas...
    wait until Q = 9;
    wait until Q = 3;


	-- reset sin enable
	  ena <= '0';
	  rst <= '1';
    wait until clk'event and clk = '1';
	  rst <= '0';
                             
    for i in 1 to 31 loop                -- Un ciclo habilitado y otro inhabilitado
      wait until clk'event and clk = '1';
      ena <= not ena;

    end loop;

    wait for 10*Tclk;                     -- Espera cinco ciclos
    wait until clk'event and clk = '1';

    assert false
    report "Fone"
    severity failure;
  
  end process;
end test; 