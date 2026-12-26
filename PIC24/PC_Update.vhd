----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date:    17:57:11 03/23/2026 
-- Design Name: 
-- Module Name:    PC_Update - Behavioral 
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

entity PC_Update is
    Port ( 
			  PC : in  STD_LOGIC_VECTOR (5 downto 0);
			  Offset : in STD_LOGIC_VECTOR (4 downto 0);
			  Branch : in STD_LOGIC_VECTOR (2 downto 0);
			  OV : in STD_LOGIC;
			  C : in STD_LOGIC;
			  N : in STD_LOGIC;
			  Z : in STD_LOGIC;
           New_PC : out  STD_LOGIC_VECTOR (5 downto 0)
			  );
end PC_Update;

architecture Behavioral of PC_Update is
signal PC_seq : STD_LOGIC_VECTOR(5 downto 0);
signal PC_branch : STD_LOGIC_VECTOR(5 downto 0);
signal TakeBranch : STD_LOGIC;
					
begin
PC_seq <= PC+2;
PC_branch <= PC_seq + (Offset & '0');

TakeBranch <= '1' when Branch = "001" else -- BRA Expr
                  OV  when Branch = "010" else -- BRA OV, Expr
                  C   when Branch = "011" else -- BRA C, Expr
                  Z   when Branch = "100" else -- BRA Z, Expr
                  N   when Branch = "101" else -- BRA N, Expr
                  '0';
						
New_Pc <= PC_branch when TakeBranch = '1' else PC_seq;
  
end Behavioral;

