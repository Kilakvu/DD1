-- Modelo VHDL del circuito de control de los intermitentes y luces de emergencia de un automovil
-- La arquitectura rtl1 se corresponde con el modelo sin temporizador
-- La arquitectura rtl2 incluye un temporizador que genera un tic cada 0.3 segundos con el que se 
-- mueven los intermitentes y luces de emergencia

-- Autor:Atahualpa Yupanqui
-- Fecha: 16/10/2020
-- Versión

library ieee;
use ieee.std_logic_1164.all;

entity int_thunderbird is
port(
   clk   : in std_logic;
   nRst  : in std_logic;
   -- Intermitente izquierdo (L) o derecho (R)
   L     : in std_logic;
   R     : in std_logic;
   --- Luces izquierda
   LA: buffer std_logic;
   LB: buffer std_logic;
   LC: buffer std_logic;
   -- Luces derecha
   RA: buffer std_logic;
   RB: buffer std_logic;
   RC: buffer std_logic
);
end entity;

architecture rtl_1 of int_thunderbird is
  signal interLR: std_logic_vector(1 downto 0);
  signal LEDs_L:  std_logic_vector(2 downto 0);
  signal LEDs_R:  std_logic_vector(2 downto 0);

  type t_estado is (inicial, izquierda_1, izquierda_2, izquierda_3, derecha_1, derecha_2, derecha_3, emergencia);
  signal estado: t_estado; 

begin
  interLR <= L & R; -- para utilizarla en la sentencia case

  LA <= LEDs_L(0);
  LB <= LEDs_L(1);
  LC <= LEDs_L(2);

  RA <= LEDs_R(0);
  RB <= LEDs_R(1);
  RC <= LEDs_R(2);

  process(clk, nRst)
  begin
    if nRst = '0' then
      estado <= inicial;
      
    elsif clk'event and clk = '1' then
      case estado is
        when inicial =>
          if interLR = "10" then
            estado <= izquierda_1;

          elsif interLR = "01" then
            estado <= derecha_1;

          elsif interLR = "11" then
            estado <= emergencia;

          end if;
           
        when izquierda_1 =>
          if interLR = "10" then
            estado <= izquierda_2;

          else
            estado <= inicial;

          end if;

        when izquierda_2 =>
          if interLR = "10" then
            estado <= izquierda_3;

          else
            estado <= inicial;

          end if;

        when izquierda_3 =>
            estado <= inicial;

        when derecha_1 =>
          if interLR = "01" then
            estado <= derecha_2;

          else
            estado <= inicial;

          end if;

        when derecha_2 =>
          if interLR = "01" then
            estado <= derecha_3;

          else
            estado <= inicial;

          end if;

        when derecha_3 =>
            estado <= inicial;

        when emergencia =>
            estado <= inicial;

      end case;
    end if;
  end process;

  LEDs_L <= "001" when estado = izquierda_1 else
            "011" when estado = izquierda_2 else
            "111" when estado = izquierda_3 else
            "111" when estado = emergencia  else
            "000";

  LEDs_R <= "001" when estado = derecha_1  else
            "011" when estado = derecha_2  else
            "111" when estado = derecha_3  else
            "111" when estado = emergencia else
            "000";
end rtl_1;


--

library ieee;
use ieee.std_logic_unsigned.all;

architecture rtl_2 of int_thunderbird is
  signal interLR: std_logic_vector(1 downto 0);
  signal LEDs_L:  std_logic_vector(2 downto 0);
  signal LEDs_R:  std_logic_vector(2 downto 0);

  type t_estado is (inicial, izquierda_1, izquierda_2, izquierda_3, derecha_1, derecha_2, derecha_3, emergencia);
  signal estado: t_estado; 

  signal cnt_timer: std_logic_vector(21 downto 0);
  signal tic_timer: std_logic;

  --constant fdc_timer: natural := 3600000;
  constant fdc_timer: natural := 4;

begin
  interLR <= L & R; -- para utilizarla en la sentencia case

  LA <= LEDs_L(0);
  LB <= LEDs_L(1);
  LC <= LEDs_L(2);

  RA <= LEDs_R(0);
  RB <= LEDs_R(1);
  RC <= LEDs_R(2);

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


  process(clk, nRst)
  begin
    if nRst = '0' then
      estado <= inicial;
      
    elsif clk'event and clk = '1' then
      if tic_timer = '1' then
        case estado is
          when inicial =>
            if interLR = "10" then
              estado <= izquierda_1;

            elsif interLR = "01" then
              estado <= derecha_1;

            elsif interLR = "11" then
              estado <= emergencia;

            end if;
           
          when izquierda_1 =>
            if interLR = "10" then
              estado <= izquierda_2;

            else
              estado <= inicial;

            end if;

          when izquierda_2 =>
            if interLR = "10" then
              estado <= izquierda_3;

            else
              estado <= inicial;

            end if;

          when izquierda_3 =>
            estado <= inicial;

          when derecha_1 =>
            if interLR = "01" then
              estado <= derecha_2;

            else
              estado <= inicial;

            end if;

          when derecha_2 =>
            if interLR = "01" then
              estado <= derecha_3;

            else
              estado <= inicial;

            end if;

          when derecha_3 =>
            estado <= inicial;

          when emergencia =>
            estado <= inicial;

        end case;
      end if;
    end if;
  end process;

  LEDs_L <= "001" when estado = izquierda_1 else
            "011" when estado = izquierda_2 else
            "111" when estado = izquierda_3 else
            "111" when estado = emergencia  else
            "000";

  LEDs_R <= "001" when estado = derecha_1  else
            "011" when estado = derecha_2  else
            "111" when estado = derecha_3  else
            "111" when estado = emergencia else
            "000";
end rtl_2;

