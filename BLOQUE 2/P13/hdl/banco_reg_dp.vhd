library ieee;
use ieee.std_logic_1164.all;

entity banco_reg_dp is
port(	clk: 		in std_logic;
 	nRst: 		in std_logic;
	WE:		in std_logic;
	Dir_WR:		in std_logic_vector(3 downto 0);
 	Din: 		in std_logic_vector(31 downto 0);
 	Dir_RD_Byte: 	in std_logic_vector(3 downto 0);
 	Dout_Byte: 	buffer std_logic_vector(31 downto 0)
 	
);

end entity;
architecture estructural of banco_reg_dp is
 signal ENA:  std_logic_vector(3 downto 0);
 signal reg0: std_logic_vector(31 downto 0);
 signal reg1: std_logic_vector(31 downto 0);
 signal reg2: std_logic_vector(31 downto 0);
 signal reg3: std_logic_vector(31 downto 0);
 signal reg4: std_logic_vector(31 downto 0);
 signal reg5: std_logic_vector(31 downto 0);
 signal reg6: std_logic_vector(31 downto 0);
 signal reg7: std_logic_vector(31 downto 0);
 signal reg8: std_logic_vector(31 downto 0);
 signal reg9: std_logic_vector(31 downto 0);
 signal reg10: std_logic_vector(31 downto 0);
 signal reg11: std_logic_vector(31 downto 0);
 signal reg12: std_logic_vector(31 downto 0);
 signal reg13: std_logic_vector(31 downto 0);
 signal reg14: std_logic_vector(31 downto 0);
 signal reg15: std_logic_vector(31 downto 0);
begin

U_decod: entity Work.decod_2_a_4(rtl)
 	port map(ena => WE,
 	Din => Dir_WR(3 downto 2),
 	Dout => ENA
);

U_Banco_A: entity Work.banco_reg(rtl)
 	port map(clk => clk,
 		nRst => nRst,
 		WE => ENA(0),
 		Dir_WR => Dir_WR(1 downto 0),
 		Din => Din,
 		reg0 => reg0,
 		reg1 => reg1,
 		reg2 => reg2,
 		reg3 => reg3
	);

U_Banco_B: entity Work.banco_reg(rtl)
	 port map(clk => clk,
 		nRst => nRst,
 		WE => ENA(1),
 		Dir_WR => Dir_WR(1 downto 0),
 		Din => Din,
 		reg0 => reg4,
 		reg1 => reg5,
 		reg2 => reg6,
 		reg3 => reg7
);
U_Banco_C: entity Work.banco_reg(rtl)
	 port map(clk => clk,
 		nRst => nRst,
 		WE => ENA(2),
 		Dir_WR => Dir_WR(1 downto 0),
 		Din => Din,
 		reg0 => reg8,
 		reg1 => reg9,
 		reg2 => reg10,
 		reg3 => reg11
);

U_Banco_D: entity Work.banco_reg(rtl)
	 port map(clk => clk,
 		nRst => nRst,
 		WE => ENA(3),
 		Dir_WR => Dir_WR(1 downto 0),
 		Din => Din,
 		reg0 => reg12,
 		reg1 => reg13,
 		reg2 => reg14,
 		reg3 => reg15
);

U_mux_16x32: entity Work.mux16x32bits(rtl)
 	port map(Canal_0 =>  reg0,
 		Canal_1 =>   reg1,
 		Canal_2 =>   reg2,
 		Canal_3 =>   reg3,
 		Canal_4 =>   reg4,
 		Canal_5 =>   reg5,
 		Canal_6 =>   reg6,
 		Canal_7 =>   reg7,
		Canal_8 =>   reg8,
 		Canal_9 =>   reg9,
 		Canal_10 => reg10,
 		Canal_11 => reg11,
 		Canal_12 => reg12,
 		Canal_13 => reg13,
 		Canal_14 => reg14,
 		Canal_15 => reg15,
 		Sel => Dir_RD_Byte,
 		Dout => Dout_Byte
	);



end estructural; 