-- Modelo VHDL del circuito de control de los LEDs de la tarjeta con los pulsadores.
-- La arquitectura rtl1 es con multiplexor y codificador modelados con procesos independientes
-- La arquitectura rtl2 modela el multiplexor y el registro de desplazamiento en un mismo proceso. Lo
-- mismo ocurre con el codificador de 8 a 3 y el descodificador a 7 segmentos

-- Autor:Atahualpa Yupanqui
-- Fecha: 16/10/2020
-- Versi�n

library ieee;
use ieee.std_logic_1164.all;
use ieee.std_logic_unsigned.all;

entity ctrl_LEDs is
port(
   clk:  in std_logic;
   nRst: in std_logic;
   nP1:  in std_logic;
   nP2:  in std_logic;
   LEDs: buffer std_logic_vector(7 downto 0);
   nSeg: buffer std_logic_vector(7 downto 0));

end entity;

architecture rtl_1 of ctrl_LEDs is
  signal nP1_T1: std_logic;
  signal nP2_T1: std_logic;
  signal modo:   std_logic;
  signal shift:  std_logic;

  signal cnt_timer: std_logic_vector(23 downto 0);
  signal tic_timer: std_logic;

  --constant fdc_timer: natural := 12000000;
  constant fdc_timer: natural := 4;

  type t_estado is (periodico_izquierda, periodico_derecha, P2_izquierda, P2_derecha);
  signal estado: t_estado; 

  signal nL_R:      std_logic;
  signal ena_shift: std_logic;
  signal D_in:      std_logic;

  signal LEDs_cod: std_logic_vector(2 downto 0);

begin

  -- Detectores de flancos de bajada
  process(clk, nRst)
  begin
    if nRst = '0' then
      nP1_T1 <= '1';
      nP2_T1 <= '1';      

    elsif clk'event and clk = '1' then
      nP1_T1 <= nP1;
      nP2_T1 <= nP2;

    end if;
  end process;

  modo  <= '1' when nP1_T1 = '1' and nP1 = '0' else
           '0';

  shift <= '1' when nP2_T1 = '1' and nP2 = '0' else
           '0';

  -- Timer 4 segundos
  process(clk, nRst)
  begin
    if nRst = '0' then
      cnt_timer <= (0 => '1', others => '0');
      
    elsif clk'event and clk = '1' then
      if tic_timer = '1' then
        cnt_timer <= (0 => '1', others => '0');

      else
        cnt_timer <= cnt_timer + 1;

      end if;
    end if;
  end process;

  tic_timer <= '1' when cnt_timer = fdc_timer else
               '0';

  -- Automata de control
  process(clk, nRst)
  begin
    if nRst = '0' then
      estado <= periodico_izquierda;
      
    elsif clk'event and clk = '1' then
      case estado is
        when periodico_izquierda =>
          if shift = '1' then
            estado <= periodico_derecha;

          elsif modo = '1' then
            estado <= P2_izquierda;

          end if;
           
        when periodico_derecha =>
          if shift = '1' then
            estado <= periodico_izquierda;

          elsif modo = '1' then
            estado <= P2_izquierda;

          end if;

        when P2_izquierda =>
          if modo = '1' then
            estado <= P2_derecha;

          end if;

         when P2_derecha =>
          if modo = '1' then
            estado <= periodico_izquierda;

          end if;
      end case;
    end if;
  end process;

  nL_R <= '0' when estado = periodico_izquierda or estado = P2_izquierda else
          '1';
            
  ena_shift <= tic_timer when estado = periodico_izquierda or estado = periodico_derecha  else
               shift;

  -- Multiplexor
  D_in <= LEDs(7) when nL_R = '0' else
          LEDs(0);

  -- Registro de desplazamiento
  process(clk, nRst)
  begin
    if nRst = '0' then
      LEDs <= (0 => '1', others => '0');
      
    elsif clk'event and clk = '1' then
      if ena_shift = '1' then
        if nL_R = '0' then
          LEDs <= LEDs(6 downto 0)& D_in;

        else
          LEDs <= D_in&LEDs(7 downto 1);

        end if;
      end if;
    end if;
  end process;

  -- Codificador 8 a 3
  LEDs_cod <= "000" when LEDs = 1   else
              "001" when LEDs = 2   else
              "010" when LEDs = 4   else
              "011" when LEDs = 8   else
              "100" when LEDs = 16  else
              "101" when LEDs = 32  else
              "110" when LEDs = 64  else
              "111" when LEDs = 128 else
              "XXX";

  -- Decodificador 7 segmentos
  nSeg <= "11001111" when LEDs_cod = 0 else -- pto a b c d e f g
          "10010010" when LEDs_cod = 1 else
          "10000110" when LEDs_cod = 2 else
          "11001100" when LEDs_cod = 3 else
          "10100100" when LEDs_cod = 4 else
          "11100000" when LEDs_cod = 5 else
          "10001111" when LEDs_cod = 6 else
		  "10000000" when LEDs_cod = 7 else
          "XXXXXXXX";
end rtl_1;

architecture rtl_2 of ctrl_LEDs is
  signal nP1_T1: std_logic;
  signal nP2_T1: std_logic;
  signal modo:   std_logic;
  signal shift:  std_logic;

  signal cnt_timer: std_logic_vector(23 downto 0);
  signal tic_timer: std_logic;

  constant fdc_timer: natural := 12000000;
  --constant fdc_timer: natural := 4;

  type t_estado is (periodico_izquierda, periodico_derecha, P2_izquierda, P2_derecha);
  signal estado: t_estado; 

  signal nL_R:      std_logic;
  signal ena_shift: std_logic;

begin

  -- Detectores de flancos de bajada
  process(clk, nRst)
  begin
    if nRst = '0' then
      nP1_T1 <= '1';
      nP1_T1 <= '1';      

    elsif clk'event and clk = '1' then
      nP1_T1 <= nP1;
      nP2_T1 <= nP2;

    end if;
  end process;

  modo  <= '1' when nP1_T1 = '1' and nP1 = '0' else
           '0';

  shift <= '1' when nP2_T1 = '1' and nP2 = '0' else
           '0';

  -- Timer 4 segundos
  process(clk, nRst)
  begin
    if nRst = '0' then
      cnt_timer <= (0 => '1', others => '0');
      
    elsif clk'event and clk = '1' then
      if tic_timer = '1' then
        cnt_timer <= (0 => '1', others => '0');

      else
        cnt_timer <= cnt_timer + 1;

      end if;
    end if;
  end process;

  tic_timer <= '1' when cnt_timer = fdc_timer else
               '0';

  -- Automata de control
  process(clk, nRst)
  begin
    if nRst = '0' then
      estado <= periodico_izquierda;
      
    elsif clk'event and clk = '1' then
      case estado is
        when periodico_izquierda =>
          if shift = '1' then
            estado <= periodico_derecha;

          elsif modo = '1' then
            estado <= P2_izquierda;

          end if;
           
        when periodico_derecha =>
          if shift = '1' then
            estado <= periodico_izquierda;

          elsif modo = '1' then
            estado <= P2_izquierda;

          end if;

        when P2_izquierda =>
          if modo = '1' then
            estado <= P2_derecha;

          end if;

         when P2_derecha =>
          if modo = '1' then
            estado <= periodico_izquierda;

          end if;
      end case;
    end if;
  end process;

  nL_R <= '0' when estado = periodico_izquierda or estado = P2_izquierda else
          '1';
            
  ena_shift <= tic_timer when estado = periodico_izquierda or estado = periodico_derecha  else
               shift;

  -- Registro de desplazamiento + Mux
  process(clk, nRst)
  begin
    if nRst = '0' then
      LEDs <= (0 => '1', others => '0');
      
    elsif clk'event and clk = '1' then
      if ena_shift = '1' then
        if nL_R = '0' then
          LEDs <= LEDs(6 downto 0)& LEDs(7);

        else
          LEDs <= LEDs(0)&LEDs(7 downto 1);

        end if;
      end if;
    end if;
  end process;

  -- Codificador 8 a 3 + Decodificador 7 segmentos
  nSeg <= "11001111" when LEDs = 1 else -- pto a b c d e f g
          "10010010" when LEDs = 2 else
          "10000110" when LEDs = 4 else
          "11001100" when LEDs = 8 else
          "10100100" when LEDs = 16 else
          "11100000" when LEDs = 32 else
          "10001111" when LEDs = 64 else
		  "10000000" when LEDs = 128 else
          "XXXXXXXX";
end rtl_2;


