--------------------------------------------------------------------------------
-- Copyright (c) 1995-2007 Xilinx, Inc.  All rights reserved.
--------------------------------------------------------------------------------
--   ____  ____ 
--  /   /\/   / 
-- /___/  \  /    Vendor: Xilinx 
-- \   \   \/     Version : 9.2.04i
--  \   \         Application : sch2vhdl
--  /   /         Filename : PIC24.vhf
-- /___/   /\     Timestamp : 12/11/2026 21:25:20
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
          INW0   : in    std_logic_vector (15 downto 0); 
          INW1   : in    std_logic_vector (15 downto 0); 
          Instr  : out   std_logic_vector (23 downto 0); 
          OUTW0  : out   std_logic_vector (15 downto 0); 
          PC_Out : out   std_logic_vector (5 downto 0));
end PIC24;

architecture BEHAVIORAL of PIC24 is
   signal XLXN_11      : std_logic_vector (3 downto 0);
   signal XLXN_24      : std_logic_vector (5 downto 0);
   signal XLXN_45      : std_logic;
   signal XLXN_47      : std_logic;
   signal XLXN_48      : std_logic;
   signal XLXN_49      : std_logic_vector (2 downto 0);
   signal XLXN_50      : std_logic;
   signal XLXN_51      : std_logic;
   signal XLXN_52      : std_logic_vector (2 downto 0);
   signal XLXN_53      : std_logic;
   signal XLXN_54      : std_logic;
   signal XLXN_55      : std_logic;
   signal XLXN_56      : std_logic;
   signal XLXN_57      : std_logic_vector (15 downto 0);
   signal XLXN_58      : std_logic_vector (15 downto 0);
   signal XLXN_61      : std_logic_vector (15 downto 0);
   signal XLXN_62      : std_logic_vector (15 downto 0);
   signal XLXN_63      : std_logic_vector (15 downto 0);
   signal XLXN_64      : std_logic;
   signal XLXN_65      : std_logic;
   signal XLXN_66      : std_logic;
   signal XLXN_67      : std_logic;
   signal PC_Out_DUMMY : std_logic_vector (5 downto 0);
   signal Instr_DUMMY  : std_logic_vector (23 downto 0);
   component ProgCnt
      port ( Clk    : in    std_logic; 
             New_PC : in    std_logic_vector (5 downto 0); 
             PC     : out   std_logic_vector (5 downto 0));
   end component;
   
   component ROM32x24
      port ( Addr : in    std_logic_vector (4 downto 0); 
             Data : out   std_logic_vector (23 downto 0));
   end component;
   
   component MUX2V4
      port ( Sel : in    std_logic; 
             I0  : in    std_logic_vector (3 downto 0); 
             I1  : in    std_logic_vector (3 downto 0); 
             Y   : out   std_logic_vector (3 downto 0));
   end component;
   
   component File_Regs
      port ( Clk     : in    std_logic; 
             WrEn    : in    std_logic; 
             RdReg1  : in    std_logic_vector (3 downto 0); 
             RdReg2  : in    std_logic_vector (3 downto 0); 
             WrReg   : in    std_logic_vector (3 downto 0); 
             WrData  : in    std_logic_vector (15 downto 0); 
             RdData1 : out   std_logic_vector (15 downto 0); 
             RdData2 : out   std_logic_vector (15 downto 0));
   end component;
   
   component PC_Update
      port ( OV     : in    std_logic; 
             C      : in    std_logic; 
             N      : in    std_logic; 
             Z      : in    std_logic; 
             PC     : in    std_logic_vector (5 downto 0); 
             Offset : in    std_logic_vector (4 downto 0); 
             Branch : in    std_logic_vector (2 downto 0); 
             New_PC : out   std_logic_vector (5 downto 0));
   end component;
   
   component ALU
      port ( ALUSrc  : in    std_logic; 
             RdData1 : in    std_logic_vector (15 downto 0); 
             RdData2 : in    std_logic_vector (15 downto 0); 
             ALUOP   : in    std_logic_vector (2 downto 0); 
             Y       : out   std_logic_vector (15 downto 0); 
             Clk     : in    std_logic; 
             OV_CE   : in    std_logic; 
             C_CE    : in    std_logic; 
             N_CE    : in    std_logic; 
             Z_CE    : in    std_logic; 
             Lit5    : in    std_logic_vector (4 downto 0); 
             Bit4    : in    std_logic_vector (3 downto 0); 
             OV      : out   std_logic; 
             C       : out   std_logic; 
             N       : out   std_logic; 
             Z       : out   std_logic);
   end component;
   
   component ctrl
      port ( OP      : in    std_logic_vector (7 downto 0); 
             RegDest : out   std_logic; 
             RegWr   : out   std_logic; 
             ALUSrc  : out   std_logic; 
             MemWr   : out   std_logic; 
             Mem2Reg : out   std_logic; 
             ALUOP   : out   std_logic_vector (2 downto 0); 
             OV_CE   : out   std_logic; 
             C_CE    : out   std_logic; 
             N_CE    : out   std_logic; 
             Z_CE    : out   std_logic; 
             Branch  : out   std_logic_vector (2 downto 0));
   end component;
   
   component DataMem
      port ( Clk     : in    std_logic; 
             Wr      : in    std_logic; 
             INW0    : in    std_logic_vector (15 downto 0); 
             INW1    : in    std_logic_vector (15 downto 0); 
             Addr    : in    std_logic_vector (4 downto 0); 
             DataIn  : in    std_logic_vector (15 downto 0); 
             OUTW0   : out   std_logic_vector (15 downto 0); 
             DataOut : out   std_logic_vector (15 downto 0));
   end component;
   
   component MUX2V16
      port ( S  : in    std_logic; 
             I0 : in    std_logic_vector (15 downto 0); 
             I1 : in    std_logic_vector (15 downto 0); 
             Y  : out   std_logic_vector (15 downto 0));
   end component;
   
begin
   Instr(23 downto 0) <= Instr_DUMMY(23 downto 0);
   PC_Out(5 downto 0) <= PC_Out_DUMMY(5 downto 0);
   XLXI_2 : ProgCnt
      port map (Clk=>CLK,
                New_PC(5 downto 0)=>XLXN_24(5 downto 0),
                PC(5 downto 0)=>PC_Out_DUMMY(5 downto 0));
   
   XLXI_5 : ROM32x24
      port map (Addr(4 downto 0)=>PC_Out_DUMMY(5 downto 1),
                Data(23 downto 0)=>Instr_DUMMY(23 downto 0));
   
   XLXI_6 : MUX2V4
      port map (I0(3 downto 0)=>Instr_DUMMY(3 downto 0),
                I1(3 downto 0)=>Instr_DUMMY(10 downto 7),
                Sel=>XLXN_45,
                Y(3 downto 0)=>XLXN_11(3 downto 0));
   
   XLXI_7 : File_Regs
      port map (Clk=>CLK,
                RdReg1(3 downto 0)=>Instr_DUMMY(18 downto 15),
                RdReg2(3 downto 0)=>Instr_DUMMY(3 downto 0),
                WrData(15 downto 0)=>XLXN_63(15 downto 0),
                WrEn=>XLXN_47,
                WrReg(3 downto 0)=>XLXN_11(3 downto 0),
                RdData1(15 downto 0)=>XLXN_57(15 downto 0),
                RdData2(15 downto 0)=>XLXN_58(15 downto 0));
   
   XLXI_8 : PC_Update
      port map (Branch(2 downto 0)=>XLXN_52(2 downto 0),
                C=>XLXN_65,
                N=>XLXN_66,
                Offset(4 downto 0)=>Instr_DUMMY(4 downto 0),
                OV=>XLXN_64,
                PC(5 downto 0)=>PC_Out_DUMMY(5 downto 0),
                Z=>XLXN_67,
                New_PC(5 downto 0)=>XLXN_24(5 downto 0));
   
   XLXI_9 : ALU
      port map (ALUOP(2 downto 0)=>XLXN_49(2 downto 0),
                ALUSrc=>XLXN_48,
                Bit4(3 downto 0)=>Instr_DUMMY(15 downto 12),
                Clk=>CLK,
                C_CE=>XLXN_54,
                Lit5(4 downto 0)=>Instr_DUMMY(4 downto 0),
                N_CE=>XLXN_55,
                OV_CE=>XLXN_53,
                RdData1(15 downto 0)=>XLXN_57(15 downto 0),
                RdData2(15 downto 0)=>XLXN_58(15 downto 0),
                Z_CE=>XLXN_56,
                C=>XLXN_65,
                N=>XLXN_66,
                OV=>XLXN_64,
                Y(15 downto 0)=>XLXN_61(15 downto 0),
                Z=>XLXN_67);
   
   XLXI_10 : ctrl
      port map (OP(7 downto 0)=>Instr_DUMMY(23 downto 16),
                ALUOP(2 downto 0)=>XLXN_49(2 downto 0),
                ALUSrc=>XLXN_48,
                Branch(2 downto 0)=>XLXN_52(2 downto 0),
                C_CE=>XLXN_54,
                MemWr=>XLXN_50,
                Mem2Reg=>XLXN_51,
                N_CE=>XLXN_55,
                OV_CE=>XLXN_53,
                RegDest=>XLXN_45,
                RegWr=>XLXN_47,
                Z_CE=>XLXN_56);
   
   XLXI_11 : DataMem
      port map (Addr(4 downto 0)=>Instr_DUMMY(8 downto 4),
                Clk=>CLK,
                DataIn(15 downto 0)=>XLXN_58(15 downto 0),
                INW0(15 downto 0)=>INW0(15 downto 0),
                INW1(15 downto 0)=>INW1(15 downto 0),
                Wr=>XLXN_50,
                DataOut(15 downto 0)=>XLXN_62(15 downto 0),
                OUTW0(15 downto 0)=>OUTW0(15 downto 0));
   
   XLXI_12 : MUX2V16
      port map (I0(15 downto 0)=>XLXN_61(15 downto 0),
                I1(15 downto 0)=>XLXN_62(15 downto 0),
                S=>XLXN_51,
                Y(15 downto 0)=>XLXN_63(15 downto 0));
   
end BEHAVIORAL;


