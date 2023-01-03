-- Test del cronometro del ejercicio 5
-- Para ser completado por los estudiantes



library ieee;
use ieee.std_logic_1164.all;
use ieee.std_logic_unsigned.all;


entity test_cronometro is
end entity;

architecture test of test_cronometro is
 signal clk       : std_logic;
 signal rst_n     : std_logic;
 signal sto_1     : std_logic;
 signal sto_2     : std_logic;
 signal ini_c     : std_logic;
 signal seg_u     : std_logic_vector(3 downto 0);
 signal seg_d     : std_logic_vector(3 downto 0);
 signal dec       : std_logic_vector(3 downto 0);
 signal seg_u_st1 : std_logic_vector(3 downto 0);
 signal seg_d_st1 : std_logic_vector(3 downto 0);
 signal dec_st1   : std_logic_vector(3 downto 0);
 signal seg_u_st2 : std_logic_vector(3 downto 0);
 signal seg_d_st2 : std_logic_vector(3 downto 0);
 signal dec_st2   : std_logic_vector(3 downto 0);
 constant T_CLK : time := 20 ns;
 signal end_sim : boolean := false;
begin

 dut: entity work.cronometro(rtl) port map(
  clk       => clk,
  rst_n     => rst_n,
  sto_1     => sto_1,
  sto_2     => sto_2,
  ini_c     => ini_c,
  seg_u     => seg_u,
  seg_d     => seg_d,
  dec       => dec,
  seg_u_st1 => seg_u_st1,
  seg_d_st1 => seg_d_st1,
  dec_st1   => dec_st1,
  seg_u_st2 => seg_u_st2,
  seg_d_st2 => seg_d_st2,
  dec_st2   => dec_st2
 );

 process
 begin
   clk <= '0';
   wait for T_CLK/2;
   clk <= '1';
     if end_sim = true then
       wait;
     end if;
   wait for T_CLK/2;
 end process;
 process
 begin
   rst_n <= '0';
   sto_1 <= '0';
   sto_2 <= '0';
   ini_c <= '0';
   wait until clk'event and clk = '1';
   wait until clk'event and clk = '1';
   rst_n <= '1';
   wait until clk'event and clk = '1';
   -- Entradas inactivas, las salidas deben permanecer sin cambios
   wait for 12*T_CLK;
   wait until clk'event and clk = '1';
   -- Pulso de inicio
   ini_c <= '1';
   wait until clk'event and clk = '1';
   ini_c <= '0';
   wait until clk'event and clk = '1';
   -- ESPERAMOS HASTA EL 05.9s---------------------
   wait until seg_d = 0 and seg_u = 5 and dec = 9;
   -- CARGAMOS EL VALOR EN ST01--------------------
   sto_1 <= '1';
   wait until clk'event and clk = '1';
   sto_1 <= '0';
   wait until clk'event and clk = '1';
   -------------------------------------------------

   -- ESPERAMOS HASTA EL 16.8s---------------------
   wait until seg_d = 1 and seg_u = 6 and dec = 8;
   -- CARGAMOS EL VALOR EN ST02--------------------
   sto_2 <= '1';
   wait until clk'event and clk = '1';
   sto_2 <= '0';
   wait until clk'event and clk = '1';
   -------------------------------------------------

   -- ESPERAMOS HASTA EL 26.1s---------------------
   wait until seg_d = 2 and seg_u = 6 and dec = 1;
   -- CARGAMOS EL VALOR EN ST02--------------------
   sto_2 <= '1';
   wait until clk'event and clk = '1';
   sto_2 <= '0';
   wait until clk'event and clk = '1';
   -------------------------------------------------

   -- ESPERAMOS HASTA EL 44.4s---------------------
   wait until seg_d = 4 and seg_u = 4 and dec = 4;
   -- CARGAMOS EL VALOR EN ST01--------------------
   sto_1 <= '1';
   wait until clk'event and clk = '1';
   sto_1 <= '0';
   wait until clk'event and clk = '1';
   -------------------------------------------------

   -- ESPERAMOS HASTA EL 51.2s---------------------
   wait until seg_d = 5 and seg_u = 1 and dec = 2;
   wait until clk'event and clk = '1';
   -- Pulso de inicio
   --REAJUSTAMOS EL RELOJ A UNA NUEVA CUENTA
   ini_c <= '1';
   wait until clk'event and clk = '1';
   ini_c <= '0';
   wait until clk'event and clk = '1';
   -------------------------------------------------

   -- ESPERAMOS HASTA EL 59.9s---------------------
   wait until seg_d = 5 and seg_u = 9 and dec = 9;
   wait until clk'event and clk = '1';
   -- VISUALIZAMOS UNOS PERIODOS MAS PARA COMPROBAR EL ESTADO DE "NO CUENTA"
   wait for 12*T_CLK;
   wait until clk'event and clk = '1';

   -- Pulso de inicio
   ini_c <= '1';
   wait until clk'event and clk = '1';
   ini_c <= '0';
   wait until clk'event and clk = '1';
 
   wait until clk'event and clk = '1';
   --CARGAMOS CONTINUAMENTE EL VALOR A ST0_1
   sto_1 <= '1';
   wait until seg_d = 1 and seg_u = 1 and dec = 1;
   wait until clk'event and clk = '1';
    sto_1 <= '0';
   wait until clk'event and clk = '1';

   -- ESPERAMOS HASTA EL 59.9s---------------------
   wait until seg_d = 5 and seg_u = 9 and dec = 9;
   wait until clk'event and clk = '1';
   -- VISUALIZAMOS UNOS PERIODOS MAS PARA COMPROBAR EL ESTADO DE "NO CUENTA"
   wait for 12*T_CLK;
   wait until clk'event and clk = '1';
  -- Fin del test
   end_sim <= true;
   wait;
 end process;
end test;
