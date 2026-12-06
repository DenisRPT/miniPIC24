----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date:    22:04:46 03/29/2026 
-- Design Name: 
-- Module Name:    File_Regs - Behavioral 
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

entity File_Regs is
    Port (
        Clk     : in  std_logic;
        WrEn    : in  std_logic;
        RdReg1  : in  std_logic_vector (3 downto 0);
        RdReg2  : in  std_logic_vector (3 downto 0);
        WrReg   : in  std_logic_vector (3 downto 0);
        WrData  : in  std_logic_vector (15 downto 0);
        RdData1 : out std_logic_vector (15 downto 0);
        RdData2 : out std_logic_vector (15 downto 0)
    );
end File_Regs;

architecture Behavioral of File_Regs is
    type tRegs is array (0 to 15) of std_logic_vector(15 downto 0);
    signal s16Regs16 : tRegs;

begin

    RdData1 <= s16Regs16( conv_integer(RdReg1));
    RdData2 <= s16Regs16( conv_integer(RdReg2));
    s16Regs16( conv_integer(WrReg) ) <= WrData when rising_edge(Clk) and WrEn = '1';

end Behavioral;