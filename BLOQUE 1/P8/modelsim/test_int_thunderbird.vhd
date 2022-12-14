-- Autor: Atahualpa Yupanqui
-- Fecha: 16/10/2020
-- Version 1.0

-- Pruebas del Test:
-- Probar los cuatro modos de funcionamiento (apagado, izquierda, derecha y emergencia)

library ieee;
use ieee.std_logic_1164.all;

entity test_int_thunderbird is
end entity;

architecture test_1 of test_int_thunderbird is
  signal clk:  std_logic;
  signal nRst: std_logic;
  signal L:    std_logic;
  signal R:    std_logic;
  signal LA:   std_logic;
  signal LB:   std_logic;
  signal LC:   std_logic;
  signal RA:   std_logic;
  signal RB:   std_logic;
  signal RC:   std_logic;

  constant Tclk: time := 100 ns;

begin

  dut: entity work.int_thunderbird(rtl_1)
       port map(clk => clk,
                nRst => nRst,
                L    => L,
                R    => R,
                LA   => LA,
                LB   => LB,
                LC   => LC,
                RA   => RA,
                RB   => RB,
                RC   => RC);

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
      L <= '0';
      R <= '0';

    wait until clk'event and clk = '1';
    wait until clk'event and clk = '1';
      nRst <= '1';                       -- Desactivacion de reset => Circuito Inicializado

    wait for 10*Tclk;                    -- Prueba 1: Intermitentes apagados
    wait until clk'event and clk = '1';

    L <= '1';                            -- Prueba 2: Intermitente izquierdo (despues de apagados)

    wait for 10*Tclk;                    
    wait until clk'event and clk = '1';

    L <= '0';                            -- Prueba 3: Intermitente derecho (despues de izquierdo)
    R <= '1';

    wait for 10*Tclk;                    
    wait until clk'event and clk = '1';

    L <= '1';                            -- Prueba 4: emergencia (despues de derecho)
    R <= '1';

    wait for 10*Tclk;                    
    wait until clk'event and clk = '1';

    L <= '0';                            -- Prueba 5: Intermitentes apagados
    R <= '0';

    wait for 10*Tclk;                    
    wait until clk'event and clk = '1';

    assert false
    report "Fone"
    severity failure;

  end process;
end test_1;

-- Se cambia el modelo emplazado (arquitectura rtl_2)
-- Se relaizan las mismas pruebas, pero se cuadruplica la duracion de cada una

architecture test_2 of test_int_thunderbird is
  signal clk:  std_logic;
  signal nRst: std_logic;
  signal L:    std_logic;
  signal R:    std_logic;
  signal LA:   std_logic;
  signal LB:   std_logic;
  signal LC:   std_logic;
  signal RA:   std_logic;
  signal RB:   std_logic;
  signal RC:   std_logic;

  constant Tclk: time := 100 ns;

begin

  dut: entity work.int_thunderbird(rtl_2)
       port map(clk => clk,
                nRst => nRst,
                L    => L,
                R    => R,
                LA   => LA,
                LB   => LB,
                LC   => LC,
                RA   => RA,
                RB   => RB,
                RC   => RC);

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
      L <= '0';
      R <= '0';

    wait until clk'event and clk = '1';
    wait until clk'event and clk = '1';
      nRst <= '1';                         -- Desactivacion de reset => Circuito Inicializado

------------------------------------------------------------------------------------------------------

    wait for 40*Tclk;                      -- Prueba 1: Intermitentes apagados
    wait until clk'event and clk = '1';

      L <= '1';                            -- Prueba 2: Intermitente izquierdo (despues de apagados)

    wait for 40*Tclk;                    
    wait until clk'event and clk = '1';

      L <= '0';                            -- Prueba 3: Intermitente derecho (despues de izquierdo)
      R <= '1';

    wait for 40*Tclk;                    
    wait until clk'event and clk = '1';

      L <= '1';                            -- Prueba 4: emergencia (despues de derecho)
      R <= '1';

    wait for 40*Tclk;                    
    wait until clk'event and clk = '1';

      L <= '0';                            -- Prueba 5: Intermitentes apagados
      R <= '0';

    wait for 40*Tclk;                    
    wait until clk'event and clk = '1';

    assert false
    report "Fone"
    severity failure;

  end process;
end test_2;
