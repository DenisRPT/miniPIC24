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
        END BRANCH
        IOMARKER 1632 832 Instr(23:0) R0 28
        IOMARKER 1024 896 PC_Out(5:0) R180 28
    END SHEET
END SCHEMATIC
