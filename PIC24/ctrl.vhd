----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date:    23:10:06 03/29/2026 
-- Design Name: 
-- Module Name:    ctrl - Behavioral 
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

---- Uncomment the following library declaration if instantiating
---- any Xilinx primitives in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity ctrl is
    port(
        OP : in  std_logic_vector(7 downto 0);
        RegDest : out std_logic;
        RegWr : out std_logic;
        ALUSrc : out std_logic;
        ALUOP : out std_logic_vector(2 downto 0);
        MemWr : out std_logic;
        Mem2Reg : out std_logic;
        Branch : out std_logic_vector(2 downto 0);
        OV_CE : out std_logic;
        C_CE : out std_logic;
        N_CE : out std_logic;
        Z_CE : out std_logic
    );
end ctrl;

architecture Behavioral of ctrl is
begin
    -- RegDest 1 pt Instr(10:7) si 0 pt Instr(3:0)
    RegDest <= '1' when (OP(7 downto 3) = "01000" or -- ADD
                         OP(7 downto 3) = "01010" or -- SUB
                         OP(7 downto 3) = "01100" or -- AND
                         OP(7 downto 3) = "01110" or -- IOR
                         OP(7 downto 3) = "01011" or -- SUBB
                         OP = "11101011" or -- SETM
                         OP = "11010010")   -- RLC
               else '0';
					
    -- RegWr 0 doar pt aceste instr					
	 RegWr  <= '0' when (OP(7 downto 3) = "10001" or -- MOV Wns, f
                         OP = "00110111" or -- BRA Expr
                         OP = "00110000" or -- BRA OV, Expr
                         OP = "00110001" or -- BRA C, Expr
                         OP = "00110010" or -- BRA Z, Expr
                         OP = "00110011")   -- BRA N, Expr
               else '1';
					
    ALUSrc  <= '1' when OP(7 downto 3) = "01011" else '0'; -- este 1 doar pt SUBB (lit5)
	 
	 ALUOP   <= "000" when OP(7 downto 3) = "01000" else -- ADD
               "001" when OP(7 downto 3) = "01010" else -- SUB
               "010" when OP(7 downto 3) = "01100" else -- AND
               "011" when OP(7 downto 3) = "01110" else -- IOR
               "100" when OP(7 downto 3) = "01011" else -- SUBB
               "101" when OP = "11101011" else -- SETM
               "110" when OP = "11010010" else -- RLC
               "111" when OP = "10100100" else -- BTSTS.Z
               "000";
					
    MemWr   <= '1' when OP(7 downto 3) = "10001" else '0'; -- este 1 doar la MOV Wns , f
	 
	 Mem2Reg <= '1' when OP(7 downto 3) = "10000" else '0'; -- este 1 doar la MOV f , Wnd
	 
	 Branch  <= "001" when OP = "00110111" else -- BRA Expr
               "010" when OP = "00110000" else -- BRA OV, Expr
               "011" when OP = "00110001" else -- BRA C, Expr
               "100" when OP = "00110010" else -- BRA Z, Expr
               "101" when OP = "00110011" else -- BRA N, Expr
               "000";
	
	 OV_CE <= '1' when (OP(7 downto 3) = "01000" or -- ADD
                       OP(7 downto 3) = "01010" or -- SUB
                       OP(7 downto 3) = "01011")   -- SUBB
                 else '0';
					
	 C_CE <= '1' when (OP(7 downto 3) = "01000" or -- ADD
                      OP(7 downto 3) = "01010" or -- SUB
                      OP(7 downto 3) = "01011" or -- SUBB
                      OP = "11010010")            -- RLC
                else '0';
					
	 N_CE <= '1' when (OP(7 downto 3) = "01000" or -- ADD
                      OP(7 downto 3) = "01010" or -- SUB
                      OP(7 downto 3) = "01100" or -- AND
                      OP(7 downto 3) = "01110" or -- IOR
                      OP(7 downto 3) = "01011" or -- SUBB
                      OP = "11010010")            -- RLC
               else '0';
				
	 Z_CE <= '1' when (OP(7 downto 3) = "01000" or -- ADD
                      OP(7 downto 3) = "01010" or -- SUB
                      OP(7 downto 3) = "01100" or -- AND
                      OP(7 downto 3) = "01110" or -- IOR
                      OP = "10100100" or         -- BTSTS.Z
                      OP(7 downto 3) = "01011" or -- SUBB
                      OP = "11010010")            -- RLC
               else '0';

end Behavioral;
