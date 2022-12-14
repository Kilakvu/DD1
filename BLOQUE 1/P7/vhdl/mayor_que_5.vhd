-- Modelo VHDL sintetizable de un circuito combinacional que detecta que el valor absoluto
-- de un numero de 4 bits codificado en complemento a 2 es mayor que 5

-- Version: 1.0
-- Fecha:   6-10-2020
-- Autor:   Atahualpa Yupanqui
 
library ieee;
use ieee.std_logic_1164.all;

entity mayor_que_5 is
port(num_ca2: in     std_logic_vector(3 downto 0);
     mayor:   buffer std_logic);

end entity;

-- Primera version: optima sin operaciones aritmeticas
architecture rtl_1 of mayor_que_5 is
begin
-- Sentencia concurrente condicional

mayor <= '1' when num_ca2(3 downto 1) = "011"                                else -- Positivo > 5
         '1' when num_ca2(3 downto 2) = "10" and num_ca2(1 downto 0) /= "11" else -- negativo < -5
         '0';

end rtl_1; 

-- Segunda version: mas verborraica
architecture rtl_2 of mayor_que_5 is
begin

  process(num_ca2)
  begin
    case(num_ca2) is
      when "0110"|"0111" =>         -- Positivo > 5 
        mayor <= '1';

      when "1000"|"1001"|"1010" =>  -- negativo < -5
        mayor <= '1';

      when others =>
        mayor <= '0';

    end case;
  end process;
end rtl_2;

-- Tercera version: optima con operaciones aritmeticas
library ieee;
use ieee.std_logic_signed.all;

architecture rtl_3 of mayor_que_5 is
begin
-- Sentencia concurrente condicional

mayor <= '1' when num_ca2 > 5 or num_ca2 < -5 
         else '0';

end rtl_3;

-- Cuarta version: Ilegible...
architecture rtl_4 of mayor_que_5 is
begin
-- Sentencia concurrente

mayor <= (not num_ca2(3) and num_ca2(2) and num_ca2(1)) or (num_ca2(3) and (not num_ca2(2)) and (not(num_ca2(1) and num_ca2(0))));  

end rtl_4;