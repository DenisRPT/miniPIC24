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
        x"808101", -- 0  (PC=00): mov 0x1020, w1
        x"808112", -- 1  (PC=02): mov 0x1022, w2
        x"408182", -- 2  (PC=04): add w1, w2, w3
        x"608282", -- 3  (PC=06): and w1, w2, w5
        x"418182", -- 4  (PC=08): add w3, w2, w3
        x"518202", -- 5  (PC=0A): sub w3, w2, w4
        x"708302", -- 6  (PC=0C): ior w1, w2, w6
        x"520202", -- 7  (PC=0E): sub w4, w2, w4
        x"888121", -- 8  (PC=10): mov w1, 0x1024
        x"888122", -- 9  (PC=12): mov w2, 0x1024
        x"888123", -- 10 (PC=14): mov w3, 0x1024
        x"888124", -- 11 (PC=16): mov w4, 0x1024
        x"888125", -- 12 (PC=18): mov w5, 0x1024
        x"888126", -- 13 (PC=1A): mov w6, 0x1024
        x"37FFF1", -- 14 (PC=1C): bra LOOP
        x"000000", -- 15
        x"000000", -- 16
        x"000000", -- 17
        x"000000", -- 18
        x"000000", -- 19
        x"000000", -- 20
        x"000000", -- 21
        x"000000", -- 22
        x"000000", -- 23
        x"000000", -- 24
        x"000000", -- 25
        x"000000", -- 26
        x"000000", -- 27
        x"000000", -- 28
        x"000000", -- 29
        x"000000", -- 30
        x"000000"  -- 31
    );



begin
Data<= ROM(conv_integer(Addr));

end Behavioral;

