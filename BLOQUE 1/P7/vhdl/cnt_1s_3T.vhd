-- Modelo VHDL sintetizable de un detector de flancos programable
-- Version: 1.0
-- Fecha:   6-10-2020
-- Autor:   Atahualpa Yupanqui
 
library ieee;
use ieee.std_logic_1164.all;
use ieee.std_logic_unsigned.all;

entity cnt_1s_3T is
port(nRst:    in     std_logic;
     clk:     in     std_logic;
     E:       in     std_logic;
     Num_1s:  buffer std_logic_vector(1 downto 0));

end entity;

architecture rtl of cnt_1s_3T is
  type t_estado is (T3_000, T3_001, T3_010, T3_011, T3_100, T3_101, T3_110, T3_111);
  signal estado: t_estado;

begin
  process(clk, nRst)
  begin
    if nRst = '0' then
      estado <= T3_000;           -- Supone que inicialmente E(T-1, T-2, T-3) = 0

    elsif clk'event and clk = '1' then
      case(estado) is
        when T3_000|T3_001 =>
          if E = '1' then
            estado <= T3_100;

          else
            estado <= T3_000;

          end if;

        when T3_010|T3_011 =>
          if E = '1' then
            estado <= T3_101;

          else
            estado <= T3_001;

          end if;

        when T3_100|T3_101 =>
          if E = '1' then
            estado <= T3_110;

          else
            estado <= T3_010;

          end if;

        when T3_110|T3_111 =>
          if E = '1' then
            estado <= T3_111;

          else
            estado <= T3_011;

          end if;
      end case;
    end if;
  end process;

  Num_1s <= "00" when estado = T3_000                                       else
            "11" when estado = T3_111                                       else
            "01" when estado = T3_100 or estado = T3_010 or estado = T3_001 else
            "10";

end rtl; 