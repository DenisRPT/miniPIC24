----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date:    22:17:27 03/29/2026 
-- Design Name: 
-- Module Name:    ALU - Behavioral 
-- Project Name: 
-- Target Devices: 
-- Tool versions: 
-- Description: 
--
-- Dependencies: 
--
-- Revision: 
-- Revision 0.01 - File Created
-- Additional Comments: 
--
----------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.STD_LOGIC_ARITH.ALL;
use IEEE.STD_LOGIC_UNSIGNED.ALL;

entity ALU is
    Port (
        Clk : in std_logic;
		  RdData1 : in std_logic_vector (15 downto 0);
		  RdData2 : in std_logic_vector (15 downto 0);
		  Lit5 : in std_logic_vector (4 downto 0);
		  Bit4 : in std_logic_vector (3 downto 0);
		  ALUSrc : in std_logic;
		  ALUOP : in std_logic_vector (2 downto 0);
		  OV_CE : in std_logic;
		  C_CE : in std_logic;
		  N_CE : in std_logic;
		  Z_CE : in std_logic;
		  Y : out std_logic_vector(15 downto 0);
		  OV : out std_logic;
		  C : out std_logic;
		  N : out std_logic;
		  Z : out std_logic
    );
end ALU;

architecture Behavioral of ALU is
    signal ZE_Lit5 : std_logic_vector (15 downto 0);
	 signal OP1 : std_logic_vector (15 downto 0);
	 signal OP2 : std_logic_vector (15 downto 0);
	 
	 signal Add17 : std_logic_vector (16 downto 0);
	 signal Sub17 : std_logic_vector (16 downto 0);
	 signal Subb17 : std_logic_vector (16 downto 0);
	 signal Rlc16 : std_logic_vector (15 downto 0);
	 signal BitMask : std_logic_vector (15 downto 0);
	 signal Btsts16 : std_logic_vector (15 downto 0);
	 signal Y_int : std_logic_vector (15 downto 0);
	 
	 signal OV_reg : std_logic := '0';
	 signal C_reg : std_logic := '0';
	 signal N_reg : std_logic := '0';
	 signal Z_reg : std_logic := '0';
	 
	 signal OV_next : std_logic;
	 signal C_next : std_logic;
	 signal N_next : std_logic;
	 signal Z_next : std_logic;

begin

    ZE_Lit5 <= "00000000000" & Lit5;
	 OP1 <= RdData1;
	 OP2 <= RdData2 when ALUSrc = '0' else ZE_Lit5;
	 
	 Add17 <= ('0' & OP1) + ('0' & OP2);
	 Sub17 <= ('0' & OP1) + ('0' & not OP2) + 1;
	 Subb17 <= ('0' & OP1) + ('0' & not OP2) + C_reg;
	 Rlc16 <= RdData2(14 downto 0) & C_reg;
	 
	 with Bit4 select
        BitMask <= x"0001" when "0000",
                   x"0002" when "0001",
                   x"0004" when "0010",
                   x"0008" when "0011",
                   x"0010" when "0100",
                   x"0020" when "0101",
                   x"0040" when "0110",
                   x"0080" when "0111",
                   x"0100" when "1000",
                   x"0200" when "1001",
                   x"0400" when "1010",
                   x"0800" when "1011",
                   x"1000" when "1100",
                   x"2000" when "1101",
                   x"4000" when "1110",
                   x"8000" when others;

    Btsts16 <= RdData2 or BitMask;
	 
	 with ALUOP select
        Y_int <= Add17(15 downto 0)  when "000", -- ADD
                 Sub17(15 downto 0)  when "001", -- SUB
                 OP1 and OP2         when "010", -- AND
                 OP1 or  OP2         when "011", -- IOR
                 Subb17(15 downto 0) when "100", -- SUBB
                 x"FFFF"             when "101", -- SETM
                 Rlc16               when "110", -- RLC
                 Btsts16             when others; -- BTSTS.Z ("111")

    Y <= Y_int;
	 
	 OV_next <= ((not OP1(15)) and (not OP2(15)) and Y_int(15)) or (OP1(15) and OP2(15) and (not Y_int(15)))
                   when ALUOP = "000" else
               ((not OP1(15)) and OP2(15) and Y_int(15)) or (OP1(15) and (not OP2(15)) and (not Y_int(15)));
					
  	 C_next <=  Add17(16)   when ALUOP = "000" else
               Sub17(16)   when ALUOP = "001" else
               Subb17(16)  when ALUOP = "100" else
               RdData2(15); -- RLC ("110")
					
	 N_next <= Y_int(15);
	 
	 Z_next  <= not RdData2(conv_integer(Bit4)) when ALUOP = "111" else -- complementul bitului testat (btsts)
               Z_reg when (ALUOP = "100" and Y_int = x"0000") else    -- Z e sticky (subb)
               '1'   when Y_int = x"0000" else
               '0';
					
	 OV_reg <= OV_next when rising_edge(Clk) and OV_CE = '1';
    C_reg  <= C_next  when rising_edge(Clk) and C_CE  = '1';
    N_reg  <= N_next  when rising_edge(Clk) and N_CE  = '1';
    Z_reg  <= Z_next  when rising_edge(Clk) and Z_CE  = '1';
	 
	 OV <= OV_reg;
	 C <= C_reg;
	 N <= N_reg;
	 Z <= Z_reg;
	 

end Behavioral;
