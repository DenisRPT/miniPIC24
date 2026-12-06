--------------------------------------------------------------------------------
-- Copyright (c) 1995-2007 Xilinx, Inc.  All rights reserved.
--------------------------------------------------------------------------------
--   ____  ____ 
--  /   /\/   / 
-- /___/  \  /    Vendor: Xilinx 
-- \   \   \/     Version : 9.2.04i
--  \   \         Application : sch2vhdl
--  /   /         Filename : PIC24.vhf
-- /___/   /\     Timestamp : 12/06/2026 14:39:48
-- \   \  /  \ 
--  \___\/\___\ 
--
--Command: C:\Xilinx92i\bin\nt\sch2vhdl.exe -intstyle ise -family spartan3 -flat -suppress -w C:/Users/Virtual/Desktop/pic24/PIC24/PIC24.sch PIC24.vhf
--Design Name: PIC24
--Device: spartan3
--Purpose:
--    This vhdl netlist is translated from an ECS schematic. It can be 
--    synthesis and simulted, but it should not be modified. 
--

library ieee;
use ieee.std_logic_1164.ALL;
use ieee.numeric_std.ALL;
library UNISIM;
use UNISIM.Vcomponents.ALL;

entity PIC24 is
   port ( CLK    : in    std_logic; 
          Instr  : out   std_logic_vector (23 downto 0); 
          PC_Out : out   std_logic_vector (5 downto 0));
end PIC24;

architecture BEHAVIORAL of PIC24 is
   signal New_PC       : std_logic_vector (5 downto 0);
   signal PC_Out_DUMMY : std_logic_vector (5 downto 0);
   component PC_Update
      port ( PC     : in    std_logic_vector (5 downto 0); 
             New_PC : out   std_logic_vector (5 downto 0));
   end component;
   
   component ProgCnt
      port ( Clk    : in    std_logic; 
             New_PC : in    std_logic_vector (5 downto 0); 
             PC     : out   std_logic_vector (5 downto 0));
   end component;
   
   component ROM32x24
      port ( Addr : in    std_logic_vector (4 downto 0); 
             Data : out   std_logic_vector (23 downto 0));
   end component;
   
begin
   PC_Out(5 downto 0) <= PC_Out_DUMMY(5 downto 0);
   XLXI_1 : PC_Update
      port map (PC(5 downto 0)=>PC_Out_DUMMY(5 downto 0),
                New_PC(5 downto 0)=>New_PC(5 downto 0));
   
   XLXI_2 : ProgCnt
      port map (Clk=>CLK,
                New_PC(5 downto 0)=>New_PC(5 downto 0),
                PC(5 downto 0)=>PC_Out_DUMMY(5 downto 0));
   
   XLXI_5 : ROM32x24
      port map (Addr(4 downto 0)=>PC_Out_DUMMY(5 downto 1),
                Data(23 downto 0)=>Instr(23 downto 0));
   
end BEHAVIORAL;


