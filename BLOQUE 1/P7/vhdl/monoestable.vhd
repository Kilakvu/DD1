-- Modelo VHDL sintetizable de un monoestable que genera un pulso de 4 segundos

-- Version: 1.0
-- Fecha:   6-10-2020
-- Autor:   Atahualpa Yupanqui

library ieee;
use ieee.std_logic_1164.all;
use ieee.std_logic_unsigned.all;

entity monoestable is
port(clk:       in     std_logic;
     nRst:      in     std_logic;
     nP1:       in     std_logic;
     pulso_out: buffer std_logic);

end entity;

architecture rtl of monoestable is
  signal nP1_T1:  std_logic;
  signal trigger: std_logic;

  constant modulo: natural := 4;          -- Descomentar para simulacion
--  constant modulo: natural := 48000000;  -- Descomentar para sintesis

  signal cuenta: std_logic_vector(25 downto 0);
  
begin
  -- Detector de flancos de bajada
  process(clk, nRst)
  begin
    if nRst = '0' then
      nP1_T1 <= '1';
      
    elsif clk'event and clk = '1' then
      nP1_T1 <= nP1;

    end if;
  end process;

  trigger <= '1' when nP1_T1 = '1' and nP1 = '0' else
             '0';

  -- Contador
  process(clk, nRst)
  begin
    if nRst = '0' then
      cuenta <= (others => '0');
      
    elsif clk'event and clk = '1' then
      if trigger = '1' then      
        cuenta <= (0 => '1', others => '0');
        
      elsif pulso_out = '1' then   
        if cuenta /= modulo then    
          cuenta <= cuenta + 1;
          
        else
          cuenta <= (others => '0');

        end if;
      end if;
    end if;
  end process;

  --Pulso
  pulso_out <= '1' when cuenta /= 0 
               else '0';

end rtl;

