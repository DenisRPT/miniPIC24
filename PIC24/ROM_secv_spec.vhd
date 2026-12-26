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
        x"808101", -- 0  (PC=00): mov 0x1020, w1  (INW0)
        x"808112", -- 1  (PC=02): mov 0x1022, w2  (INW1)
		  
		  --verificare RAM
        x"888001", -- 2  (PC=04): mov w1, 0x1000
        x"888012", -- 3  (PC=06): mov w2, 0x1002
        x"808007", -- 4  (PC=08): mov 0x1000, w7
        x"808018", -- 5  (PC=0A): mov 0x1002, w8
		  
		  --verificare SETM (nu mofifica flag-urile)
        x"408181", -- 6  (PC=0C): add w1, w1, w3
        x"EB8200", -- 7  (PC=0E): setm w4
		  
		  --verificare RLC
        x"D20281", -- 8  (PC=10): rlc w1, w5 
        x"D20285", -- 9  (PC=12): rlc w5, w5
        x"D20301", -- 10 (PC=14): rlc w1, w6
        x"D20204", -- 11 (PC=16): rlc w4, w4
		  
		  --verificare SUBB pentru sticky Z (ramane tot 0)
        x"5904E5", -- 12 (PC=18): subb w2, #5, w9
		  
		  --verificare BTSTS.Z (modifica doae Z)
        x"A43002", -- 13 (PC=1A): btsts.z w2, #3
        x"A43002", -- 14 (PC=1C): btsts.z w2, #3
        x"A4F002", -- 15 (PC=1E): btsts.z w2, #15
		  
		  --verificare SUBB pt imprumut
        x"5C0565", -- 16 (PC=20): subb w8, #5, w10
        x"5A85E4", -- 17 (PC=22): subb w5, #4, w11
        x"5C0664", -- 18 (PC=24): subb w8, #4, w12
        x"5886E1", -- 19 (PC=26): subb w1, #1, w13
		  
		  --verificare OUTW0
        x"888127", -- 20 (PC=28): mov w7, 0x1024
        x"888128", -- 21 (PC=2A): mov w8, 0x1024
        x"888124", -- 22 (PC=2C): mov w4, 0x1024
        x"888122", -- 23 (PC=2E): mov w2, 0x1024
        x"88812B", -- 24 (PC=30): mov w11, 0x1024
        x"88812C", -- 25 (PC=32): mov w12, 0x1024
        x"37FFE5", -- 26 (PC=34): bra LOOP
        x"000000", -- 27
        x"000000", -- 28
        x"000000", -- 29
        x"000000", -- 30
        x"000000"  -- 31
    );





begin
Data<= ROM(conv_integer(Addr));

end Behavioral;

