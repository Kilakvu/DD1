-- Modelo VHDL sintetizable de un detector de flancos programable
-- Version: 1.0
-- Fecha:   6-10-2020
-- Autor:   Atahualpa Yupanqui
 
library ieee;
use ieee.std_logic_1164.all;
use ieee.std_logic_unsigned.all;

entity detector_flancos is
port(nRst:    in     std_logic;
     clk:     in     std_logic;
     E:       in     std_logic;
     up_down: in     std_logic;
     S:       buffer std_logic);

end entity;

architecture rtl of detector_flancos is
  type t_estado is (T1_0, T1_1);        -- T1_0 <=> E(T-1) = 0; T1_1 <=> E(T-1) = 1
  signal estado: t_estado;

begin
  process(clk, nRst)
  begin
    if nRst = '0' then
      estado <= T1_0;           -- Supone que inicialmente E(T-1) = 0

    elsif clk'event and clk = '1' then
      case(estado) is
        when T1_0 =>
          if E = '1' then
            estado <= T1_1;

          end if;

        when T1_1 =>
          if E = '0' then
            estado <= T1_0;

          end if;
      end case;
    end if;
  end process;

S <= '1' when estado = T1_0 and E = '1' and up_down = '0' else
     '1' when estado = T1_1 and E = '0' and up_down = '1' else
     '0';

end rtl; 