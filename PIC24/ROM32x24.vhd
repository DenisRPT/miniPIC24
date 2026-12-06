----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date:    18:20:19 03/23/2026 
-- Design Name: 
-- Module Name:    ROM32x24 - Behavioral 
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

entity ROM32x24 is
    Port ( Addr : in  STD_LOGIC_VECTOR (4 downto 0);
           Data : out  STD_LOGIC_VECTOR (23 downto 0));
end ROM32x24;

architecture Behavioral of ROM32x24 is
type tROM is array ( 0 to 31)of std_logic_vector (23 downto 0);
    constant ROM : tRom := (
        x"000000", -- 0
        x"000001", -- 1
        x"000002", -- 2
        x"000003", -- 3
        x"000004", -- 4
        x"000005", -- 5
        x"000006", -- 6
        x"000007", -- 7
        x"000008", -- 8
        x"000009", -- 9
        x"00000A", -- 10
        x"00000B", -- 11
        x"00000C", -- 12
        x"00000D", -- 13
        x"00000E", -- 14
        x"00000F", -- 15
        x"000010", -- 16
        x"000011", -- 17
        x"000012", -- 18
        x"000013", -- 19
        x"000014", -- 20
        x"000015", -- 21
        x"000016", -- 22
        x"000017", -- 23
        x"000018", -- 24
        x"000019", -- 25
        x"00001A", -- 26
        x"00001B", -- 27
        x"00001C", -- 28
        x"00001D", -- 29
        x"00001E", -- 30
        x"00001F"  -- 31
    );

begin
Data<= ROM(conv_integer(Addr));

end Behavioral;

