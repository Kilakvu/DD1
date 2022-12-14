--Version sin signed, se podria comparar con > 5 y < -5

library ieee;
use ieee.std_logic_1164.all;
use ieee.std_logic_unsigned.all;

entity abs_comp2_4b_mayor5 is
port(	num_comp2: in std_logic_vector(3 downto 0);
	num_abs_mayor: buffer std_logic
);
end entity;

architecture rtl of abs_comp2_4b_mayor5 is
begin

num_abs_mayor <= '1' when num_comp2(3 downto 1) = "011" else
		 '1' when num_comp2(3 downto 2) = "10" and num_comp2(1 downto 0) /= "11" else
		 '0';
end rtl;
	      

