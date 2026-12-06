VERSION 6
BEGIN SCHEMATIC
    BEGIN ATTR DeviceFamilyName "spartan3"
        DELETE all:0
        EDITNAME all:0
        EDITTRAIT all:0
    END ATTR
    BEGIN NETLIST
        SIGNAL New_PC(5:0)
        SIGNAL PC_Out(5:0)
        SIGNAL PC_Out(5:1)
        SIGNAL CLK
        SIGNAL Instr(23:0)
        SIGNAL Instr(18:15)
        SIGNAL Instr(3:0)
        SIGNAL XLXN_7(3:0)
        SIGNAL XLXN_8(3:0)
        SIGNAL XLXN_9(3:0)
        SIGNAL Instr(10:7)
        SIGNAL XLXN_11(3:0)
        PORT Output PC_Out(5:0)
        PORT Input CLK
        PORT Output Instr(23:0)
        BEGIN BLOCKDEF PC_Update
            TIMESTAMP 2026 12 6 11 24 57
            RECTANGLE N 24 -204 316 -36 
            LINE N -48 -176 24 -176 
            RECTANGLE N -40 -184 24 -168 
            RECTANGLE N 316 -72 372 -56 
            LINE N 316 -64 384 -64 
        END BLOCKDEF
        BEGIN BLOCKDEF ProgCnt
            TIMESTAMP 2026 12 6 11 25 4
            RECTANGLE N 64 -128 320 0 
            LINE N 64 -96 0 -96 
            RECTANGLE N 0 -44 64 -20 
            LINE N 64 -32 0 -32 
            RECTANGLE N 320 -108 384 -84 
            LINE N 320 -96 384 -96 
        END BLOCKDEF
        BEGIN BLOCKDEF ROM32x24
            TIMESTAMP 2026 12 6 11 25 12
            RECTANGLE N 64 -64 320 0 
            RECTANGLE N 0 -44 64 -20 
            LINE N 64 -32 0 -32 
            RECTANGLE N 320 -44 384 -20 
            LINE N 320 -32 384 -32 
        END BLOCKDEF
        BEGIN BLOCKDEF MUX2V4
            TIMESTAMP 2026 12 6 19 54 11
            RECTANGLE N 64 -232 320 0 
            RECTANGLE N 320 -172 384 -148 
            LINE N 320 -160 384 -160 
            LINE N 68 -192 0 -192 
            RECTANGLE N 4 -200 68 -184 
            LINE N 64 -128 0 -128 
            RECTANGLE N 4 -136 64 -120 
            LINE N 0 -48 64 -48 
        END BLOCKDEF
        BEGIN BLOCKDEF File_Regs
            TIMESTAMP 2026 12 6 20 6 31
            LINE N 64 -416 0 -416 
            RECTANGLE N 0 -236 64 -212 
            LINE N 64 -224 0 -224 
            RECTANGLE N 0 -172 64 -148 
            LINE N 64 -160 0 -160 
            RECTANGLE N 416 -428 480 -404 
            LINE N 416 -416 480 -416 
            RECTANGLE N 0 -12 64 12 
            LINE N 64 0 0 0 
            RECTANGLE N 416 -364 480 -340 
            LINE N 416 -352 480 -352 
            RECTANGLE N 0 84 64 108 
            LINE N 64 96 0 96 
            RECTANGLE N 64 -448 416 132 
            LINE N 64 -352 0 -352 
        END BLOCKDEF
        BEGIN BLOCK XLXI_1 PC_Update
            PIN PC(5:0) PC_Out(5:0)
            PIN New_PC(5:0) New_PC(5:0)
        END BLOCK
        BEGIN BLOCK XLXI_2 ProgCnt
            PIN Clk CLK
            PIN New_PC(5:0) New_PC(5:0)
            PIN PC(5:0) PC_Out(5:0)
        END BLOCK
        BEGIN BLOCK XLXI_5 ROM32x24
            PIN Addr(4:0) PC_Out(5:1)
            PIN Data(23:0) Instr(23:0)
        END BLOCK
        BEGIN BLOCK XLXI_6 MUX2V4
            PIN Sel
            PIN I0(3:0) Instr(3:0)
            PIN I1(3:0) Instr(10:7)
            PIN Y(3:0) XLXN_11(3:0)
        END BLOCK
        BEGIN BLOCK XLXI_7 File_Regs
            PIN Clk CLK
            PIN WrEn
            PIN RdReg1(3:0) Instr(18:15)
            PIN RdReg2(3:0) Instr(3:0)
            PIN WrReg(3:0) XLXN_11(3:0)
            PIN WrData(15:0)
            PIN RdData1(15:0)
            PIN RdData2(15:0)
        END BLOCK
    END NETLIST
    BEGIN SHEET 1 3520 2720
        BEGIN INSTANCE XLXI_1 560 464 R0
        END INSTANCE
        BEGIN INSTANCE XLXI_2 560 752 R0
        END INSTANCE
        BEGIN BRANCH New_PC(5:0)
            WIRE 496 288 512 288
            WIRE 496 288 496 544
            WIRE 496 544 496 720
            WIRE 496 720 560 720
            BEGIN DISPLAY 496 544 ATTR Name
                ALIGNMENT SOFT-TVCENTER
            END DISPLAY
        END BRANCH
        BEGIN INSTANCE XLXI_5 1216 864 R0
        END INSTANCE
        BEGIN BRANCH PC_Out(5:0)
            WIRE 944 400 1040 400
            WIRE 1040 400 1040 528
            WIRE 1040 528 1040 656
            WIRE 1040 656 1040 832
            WIRE 1040 832 1040 896
            WIRE 944 656 1040 656
            WIRE 1024 896 1040 896
            BEGIN DISPLAY 1040 528 ATTR Name
                ALIGNMENT SOFT-TVCENTER
            END DISPLAY
        END BRANCH
        BUSTAP 1040 832 1136 832
        BEGIN BRANCH PC_Out(5:1)
            WIRE 1136 832 1168 832
            WIRE 1168 832 1216 832
            BEGIN DISPLAY 1168 832 ATTR Name
                ALIGNMENT SOFT-BCENTER
            END DISPLAY
        END BRANCH
        BEGIN BRANCH CLK
            WIRE 384 656 544 656
            WIRE 544 656 560 656
        END BRANCH
        IOMARKER 384 656 CLK R180 28
        BEGIN BRANCH Instr(23:0)
            WIRE 1600 832 1632 832
            WIRE 1632 304 1632 544
            WIRE 1632 544 1632 576
            WIRE 1632 576 1632 640
            WIRE 1632 640 1632 768
            WIRE 1632 768 1632 800
            WIRE 1632 800 1632 832
            BEGIN DISPLAY 1632 544 ATTR Name
                ALIGNMENT SOFT-TVCENTER
            END DISPLAY
        END BRANCH
        IOMARKER 1024 896 PC_Out(5:0) R180 28
        BUSTAP 1632 576 1728 576
        BEGIN BRANCH Instr(18:15)
            WIRE 1728 576 1904 576
            WIRE 1904 576 2336 576
            BEGIN DISPLAY 1904 576 ATTR Name
                ALIGNMENT SOFT-BCENTER
            END DISPLAY
        END BRANCH
        IOMARKER 1632 304 Instr(23:0) R270 28
        BUSTAP 1632 640 1728 640
        BEGIN BRANCH Instr(3:0)
            WIRE 1728 640 1840 640
            WIRE 1840 640 1872 640
            WIRE 1872 640 2336 640
            WIRE 1840 640 1840 736
            WIRE 1840 736 1856 736
            BEGIN DISPLAY 1872 640 ATTR Name
                ALIGNMENT SOFT-BCENTER
            END DISPLAY
        END BRANCH
        BEGIN INSTANCE XLXI_7 2336 800 R0
        END INSTANCE
        BEGIN INSTANCE XLXI_6 1856 928 R0
        END INSTANCE
        BUSTAP 1632 800 1728 800
        BEGIN BRANCH Instr(10:7)
            WIRE 1728 800 1792 800
            WIRE 1792 800 1856 800
            BEGIN DISPLAY 1792 800 ATTR Name
                ALIGNMENT SOFT-BCENTER
            END DISPLAY
        END BRANCH
        BEGIN BRANCH XLXN_11(3:0)
            WIRE 2240 768 2288 768
            WIRE 2288 768 2288 800
            WIRE 2288 800 2336 800
        END BRANCH
        BEGIN BRANCH CLK
            WIRE 2208 368 2208 384
            WIRE 2208 384 2240 384
            WIRE 2240 384 2336 384
            BEGIN DISPLAY 2240 384 ATTR Name
                ALIGNMENT SOFT-BCENTER
            END DISPLAY
        END BRANCH
    END SHEET
END SCHEMATIC
