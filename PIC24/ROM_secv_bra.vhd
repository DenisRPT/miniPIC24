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
        x"808101", -- 0  (PC=00): mov 0x1020, w1 (INW0)
        x"808112", -- 1  (PC=02): mov 0x1022, w2 (INW1)
		  -- flaguri 0 , fara salt
        x"410182", -- 2  (PC=04): add w2, w2, w3
        x"300018", -- 3  (PC=06): bra OV, ERR
        x"310017", -- 4  (PC=08): bra C, ERR
        x"320016", -- 5  (PC=0A): bra Z, ERR
        x"330015", -- 6  (PC=0C): bra N, ERR
        x"888122", -- 7  (PC=0E): mov w2, 0x1024
		  --salt pentru BRA OV
        x"408202", -- 8  (PC=10): add w1, w2, w4
        x"310012", -- 9  (PC=12): bra C, ERR
        x"320011", -- 10 (PC=14): bra Z, ERR
        x"300001", -- 11 (PC=16): bra OV, OK_OV
        x"37000F", -- 12 (PC=18): bra ERR
        x"888124", -- 13 (PC=1A): OK_OV: mov w4, 0x1024
		  --salt pentru BRA N
        x"510283", -- 14 (PC=1C): sub w2, w3, w5
        x"30000C", -- 15 (PC=1E): bra OV, ERR
        x"330001", -- 16 (PC=20): bra N, OK_N
        x"37000A", -- 17 (PC=22): bra ERR
        x"888123", -- 18 (PC=24): OK_N: mov w3, 0x1024
		  --salt pentru BRA Z
        x"610303", -- 19 (PC=26): and w2, w3, w6
        x"320001", -- 20 (PC=28): bra Z, OK_Z
        x"370006", -- 21 (PC=2A): bra ERR
        x"888126", -- 22 (PC=2C): OK_Z: mov w6, 0x1024
		  --salt pt BRA C
        x"518382", -- 23 (PC=2E): sub w3, w2, w7
        x"310001", -- 24 (PC=30): bra C, OK_C
        x"370002", -- 25 (PC=32): bra ERR
        x"888121", -- 26 (PC=34): OK_C: mov w1, 0x1024
        x"37FFE4", -- 27 (PC=36): bra LOOP
		  --ERR , in caz ca se face un salt neconform 
        x"EB8400", -- 28 (PC=38): ERR: setm w8
        x"888128", -- 29 (PC=3A): mov w8, 0x1024
        x"37FFFD", -- 30 (PC=3C): bra ERR
        x"000000"  -- 31 (PC=3E)
    );






begin
Data<= ROM(conv_integer(Addr));

end Behavioral;

