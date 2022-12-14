library ieee;
use ieee.std_logic_1164.all;


entity mult3serie is
  port(clk      :  in std_logic;
        an_rst        :  in std_logic;
        E          :  in std_logic;
        Y          :  buffer std_logic
      );
end entity mult3serie;

architecture rtl of mult3serie is
  type t_estado is (cero, uno, dos);
  signal estado : t_estado;
begin

proc_estado : process(an_rst,clk)
  begin
    if an_rst = '0' then
      estado <= cero;
    elsif clk'event and clk = '1' then
      case estado is
        when cero =>
          if E = '1' then
            estado <= uno;
          end if;
        when uno =>
          if E = '1' then
            estado <= dos;
          else estado <= cero;
          end if;
        when dos =>
          if E = '0' then
            estado <= uno;
          end if;
      end case;
  end if;
end process proc_estado;

 proc_out : process(estado,E)
 begin
  case estado is
    when cero =>
      if E = '0' then
        Y <= '0';
      else
        Y <= '1';
      end if;
      when uno =>
      if E = '0' then
        Y <= '1';
      else
        Y <= '0';
      end if;
      when dos =>
      if E = '0' then
        Y <= '0';
      else
        Y <= '1';
      end if;
    end case;
  end process proc_out;
end architecture rtl;
      

                  