VERSION 6
BEGIN SCHEMATIC
    BEGIN ATTR DeviceFamilyName "spartan3"
        DELETE all:0
        EDITNAME all:0
        EDITTRAIT all:0
    END ATTR
    BEGIN NETLIST
        SIGNAL PC_Out(5:0)
        SIGNAL PC_Out(5:1)
        SIGNAL CLK
        SIGNAL Instr(23:0)
        SIGNAL Instr(18:15)
        SIGNAL Instr(3:0)
        SIGNAL Instr(10:7)
        SIGNAL XLXN_11(3:0)
        SIGNAL XLXN_24(5:0)
        SIGNAL XLXN_36(4:0)
        SIGNAL XLXN_37(4:0)
        SIGNAL Instr(23:16)
        SIGNAL Instr(15:12)
        SIGNAL Instr(8:4)
        SIGNAL Instr(4:0)
        SIGNAL XLXN_44(4:0)
        SIGNAL XLXN_45
        SIGNAL XLXN_47
        SIGNAL XLXN_48
        SIGNAL XLXN_49(2:0)
        SIGNAL XLXN_50
        SIGNAL XLXN_51
        SIGNAL XLXN_52(2:0)
        SIGNAL XLXN_53
        SIGNAL XLXN_54
        SIGNAL XLXN_55
        SIGNAL XLXN_56
        SIGNAL XLXN_57(15:0)
        SIGNAL XLXN_58(15:0)
        SIGNAL XLXN_59(15:0)
        SIGNAL XLXN_61(15:0)
        SIGNAL XLXN_62(15:0)
        SIGNAL XLXN_63(15:0)
        SIGNAL XLXN_64
        SIGNAL XLXN_65
        SIGNAL XLXN_66
        SIGNAL XLXN_67
        SIGNAL INW0(15:0)
        SIGNAL INW1(15:0)
        SIGNAL OUTW0(15:0)
        PORT Output PC_Out(5:0)
        PORT Input CLK
        PORT Output Instr(23:0)
        PORT Input INW0(15:0)
        PORT Input INW1(15:0)
        PORT Output OUTW0(15:0)
        BEGIN BLOCKDEF PC_Update
            TIMESTAMP 2026 12 10 20 30 55
            LINE N 24 0 -48 0 
            LINE N 24 64 -48 64 
            LINE N 24 128 -48 128 
            LINE N 24 192 -48 192 
            RECTANGLE N -48 244 24 268 
            LINE N 24 256 -48 256 
            RECTANGLE N -48 308 24 332 
            LINE N 24 320 -48 320 
            LINE N -48 -176 24 -176 
            RECTANGLE N -40 -184 24 -168 
            RECTANGLE N 316 -72 372 -56 
            LINE N 316 -64 384 -64 
            RECTANGLE N 24 -204 316 348 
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
            TIMESTAMP 2026 12 10 20 4 36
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
        BEGIN BLOCKDEF ALU
            TIMESTAMP 2026 12 8 20 52 43
            LINE N 64 32 0 32 
            LINE N 64 96 0 96 
            LINE N 64 160 0 160 
            LINE N 64 224 0 224 
            LINE N 64 288 0 288 
            RECTANGLE N 0 340 64 364 
            LINE N 64 352 0 352 
            RECTANGLE N 0 404 64 428 
            LINE N 64 416 0 416 
            LINE N 320 32 384 32 
            LINE N 320 96 384 96 
            LINE N 320 160 384 160 
            LINE N 320 224 384 224 
            RECTANGLE N 0 -284 64 -260 
            LINE N 64 -272 0 -272 
            RECTANGLE N 0 -220 64 -196 
            LINE N 64 -208 0 -208 
            RECTANGLE N 0 -92 64 -68 
            LINE N 64 -80 0 -80 
            LINE N 64 -32 0 -32 
            RECTANGLE N 320 -60 384 -36 
            LINE N 320 -48 384 -48 
            RECTANGLE N 64 -320 320 448 
        END BLOCKDEF
        BEGIN BLOCKDEF ctrl
            TIMESTAMP 2026 12 10 21 8 46
            LINE N 320 32 384 32 
            LINE N 320 96 384 96 
            LINE N 320 160 384 160 
            LINE N 320 224 384 224 
            RECTANGLE N 320 276 384 300 
            LINE N 320 288 384 288 
            RECTANGLE N 0 -364 64 -340 
            LINE N 64 -352 0 -352 
            LINE N 320 -352 384 -352 
            LINE N 320 -288 384 -288 
            LINE N 320 -224 384 -224 
            LINE N 320 -160 384 -160 
            LINE N 320 -96 384 -96 
            RECTANGLE N 320 -44 384 -20 
            LINE N 320 -32 384 -32 
            RECTANGLE N 64 -384 320 320 
        END BLOCKDEF
        BEGIN BLOCKDEF DataMem
            TIMESTAMP 2026 12 10 19 43 30
            RECTANGLE N 0 68 64 92 
            LINE N 64 80 0 80 
            RECTANGLE N 0 132 64 156 
            LINE N 64 144 0 144 
            RECTANGLE N 384 132 448 156 
            LINE N 384 144 448 144 
            LINE N 64 16 0 16 
            RECTANGLE N 64 -240 384 188 
            LINE N 64 -208 0 -208 
            RECTANGLE N 0 -156 64 -132 
            LINE N 64 -144 0 -144 
            RECTANGLE N 384 -156 448 -132 
            LINE N 384 -144 448 -144 
            RECTANGLE N 0 -92 64 -68 
            LINE N 64 -80 0 -80 
        END BLOCKDEF
        BEGIN BLOCKDEF MUX2V16
            TIMESTAMP 2026 12 10 20 2 7
            RECTANGLE N 64 -192 320 0 
            LINE N 64 -160 0 -160 
            RECTANGLE N 320 -172 384 -148 
            LINE N 320 -160 384 -160 
            RECTANGLE N 0 -108 64 -84 
            LINE N 64 -96 0 -96 
            RECTANGLE N 0 -60 64 -36 
            LINE N 64 -48 0 -48 
        END BLOCKDEF
        BEGIN BLOCK XLXI_2 ProgCnt
            PIN Clk CLK
            PIN New_PC(5:0) XLXN_24(5:0)
            PIN PC(5:0) PC_Out(5:0)
        END BLOCK
        BEGIN BLOCK XLXI_5 ROM32x24
            PIN Addr(4:0) PC_Out(5:1)
            PIN Data(23:0) Instr(23:0)
        END BLOCK
        BEGIN BLOCK XLXI_6 MUX2V4
            PIN Sel XLXN_45
            PIN I0(3:0) Instr(3:0)
            PIN I1(3:0) Instr(10:7)
            PIN Y(3:0) XLXN_11(3:0)
        END BLOCK
        BEGIN BLOCK XLXI_7 File_Regs
            PIN Clk CLK
            PIN WrEn XLXN_47
            PIN RdReg1(3:0) Instr(18:15)
            PIN RdReg2(3:0) Instr(3:0)
            PIN WrReg(3:0) XLXN_11(3:0)
            PIN WrData(15:0) XLXN_63(15:0)
            PIN RdData1(15:0) XLXN_57(15:0)
            PIN RdData2(15:0) XLXN_58(15:0)
        END BLOCK
        BEGIN BLOCK XLXI_8 PC_Update
            PIN OV XLXN_64
            PIN C XLXN_65
            PIN N XLXN_66
            PIN Z XLXN_67
            PIN PC(5:0) PC_Out(5:0)
            PIN Offset(4:0) Instr(4:0)
            PIN Branch(2:0) XLXN_52(2:0)
            PIN New_PC(5:0) XLXN_24(5:0)
        END BLOCK
        BEGIN BLOCK XLXI_9 ALU
            PIN ALUSrc XLXN_48
            PIN RdData1(15:0) XLXN_57(15:0)
            PIN RdData2(15:0) XLXN_58(15:0)
            PIN ALUOP(2:0) XLXN_49(2:0)
            PIN Y(15:0) XLXN_61(15:0)
            PIN Clk CLK
            PIN OV_CE XLXN_53
            PIN C_CE XLXN_54
            PIN N_CE XLXN_55
            PIN Z_CE XLXN_56
            PIN Lit5(4:0) Instr(4:0)
            PIN Bit4(3:0) Instr(15:12)
            PIN OV XLXN_64
            PIN C XLXN_65
            PIN N XLXN_66
            PIN Z XLXN_67
        END BLOCK
        BEGIN BLOCK XLXI_10 ctrl
            PIN OP(7:0) Instr(23:16)
            PIN RegDest XLXN_45
            PIN RegWr XLXN_47
            PIN ALUSrc XLXN_48
            PIN MemWr XLXN_50
            PIN Mem2Reg XLXN_51
            PIN ALUOP(2:0) XLXN_49(2:0)
            PIN OV_CE XLXN_53
            PIN C_CE XLXN_54
            PIN N_CE XLXN_55
            PIN Z_CE XLXN_56
            PIN Branch(2:0) XLXN_52(2:0)
        END BLOCK
        BEGIN BLOCK XLXI_11 DataMem
            PIN Clk CLK
            PIN Wr XLXN_50
            PIN INW0(15:0) INW0(15:0)
            PIN INW1(15:0) INW1(15:0)
            PIN Addr(4:0) Instr(8:4)
            PIN DataIn(15:0) XLXN_58(15:0)
            PIN OUTW0(15:0) OUTW0(15:0)
            PIN DataOut(15:0) XLXN_62(15:0)
        END BLOCK
        BEGIN BLOCK XLXI_12 MUX2V16
            PIN S XLXN_51
            PIN I0(15:0) XLXN_61(15:0)
            PIN I1(15:0) XLXN_62(15:0)
            PIN Y(15:0) XLXN_63(15:0)
        END BLOCK
    END NETLIST
    BEGIN SHEET 1 3520 2720
        BUSTAP 1040 832 1136 832
        BEGIN BRANCH CLK
            WIRE 464 512 560 512
        END BRANCH
        BUSTAP 1632 576 1728 576
        BEGIN BRANCH Instr(18:15)
            WIRE 1728 576 1904 576
            WIRE 1904 576 2336 576
            BEGIN DISPLAY 1904 576 ATTR Name
                ALIGNMENT SOFT-BCENTER
            END DISPLAY
        END BRANCH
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
        BEGIN INSTANCE XLXI_2 560 608 R0
        END INSTANCE
        IOMARKER 464 512 CLK R180 28
        BEGIN BRANCH XLXN_24(5:0)
            WIRE 496 576 496 816
            WIRE 496 816 512 816
            WIRE 496 576 560 576
        END BRANCH
        BEGIN BRANCH PC_Out(5:0)
            WIRE 944 512 1040 512
            WIRE 1040 512 1040 528
            WIRE 1040 528 1040 832
            WIRE 1040 832 1040 928
            WIRE 1040 928 1040 1024
            WIRE 944 928 1040 928
            WIRE 1040 384 1040 512
            BEGIN DISPLAY 1040 528 ATTR Name
                ALIGNMENT SOFT-TVCENTER
            END DISPLAY
        END BRANCH
        IOMARKER 1040 1024 PC_Out(5:0) R90 28
        BEGIN INSTANCE XLXI_8 560 992 R0
        END INSTANCE
        BEGIN BRANCH PC_Out(5:1)
            WIRE 1136 832 1168 832
            WIRE 1168 832 1168 1376
            WIRE 1168 1376 1232 1376
            BEGIN DISPLAY 1168 832 ATTR Name
                ALIGNMENT SOFT-BCENTER
            END DISPLAY
        END BRANCH
        IOMARKER 1632 304 Instr(23:0) R270 28
        BEGIN INSTANCE XLXI_5 1232 1408 R0
        END INSTANCE
        BEGIN INSTANCE XLXI_10 1792 1488 R0
        END INSTANCE
        BEGIN INSTANCE XLXI_9 2720 1408 R0
        END INSTANCE
        BEGIN BRANCH Instr(23:0)
            WIRE 1616 1376 1632 1376
            WIRE 1632 304 1632 544
            WIRE 1632 544 1632 576
            WIRE 1632 576 1632 640
            WIRE 1632 640 1632 800
            WIRE 1632 800 1632 992
            WIRE 1632 992 1632 1056
            WIRE 1632 1056 1632 1136
            WIRE 1632 1136 1632 1232
            WIRE 1632 1232 1632 1376
            BEGIN DISPLAY 1632 544 ATTR Name
                ALIGNMENT SOFT-TVCENTER
            END DISPLAY
        END BRANCH
        BUSTAP 1632 1136 1728 1136
        BEGIN BRANCH Instr(23:16)
            WIRE 1728 1136 1744 1136
            WIRE 1744 1136 1792 1136
            BEGIN DISPLAY 1744 1136 ATTR Name
                ALIGNMENT SOFT-BCENTER
            END DISPLAY
        END BRANCH
        BUSTAP 1632 1056 1728 1056
        BEGIN BRANCH Instr(15:12)
            WIRE 1728 1056 2224 1056
            WIRE 2224 1056 2224 1824
            WIRE 2224 1824 2496 1824
            WIRE 2496 1824 2720 1824
            BEGIN DISPLAY 2496 1824 ATTR Name
                ALIGNMENT SOFT-BCENTER
            END DISPLAY
        END BRANCH
        BEGIN INSTANCE XLXI_11 1792 2224 R0
        END INSTANCE
        BUSTAP 1632 1232 1728 1232
        BEGIN BRANCH Instr(8:4)
            WIRE 1728 1232 1760 1232
            WIRE 1760 1232 1760 1904
            WIRE 1760 1904 1760 2304
            WIRE 1760 2304 1792 2304
            BEGIN DISPLAY 1760 1904 ATTR Name
                ALIGNMENT SOFT-TVCENTER
            END DISPLAY
        END BRANCH
        BUSTAP 1632 992 1728 992
        BEGIN BRANCH Instr(4:0)
            WIRE 432 1248 512 1248
            WIRE 432 1248 432 2624
            WIRE 432 2624 2624 2624
            WIRE 1728 992 2240 992
            WIRE 2240 992 2240 1760
            WIRE 2240 1760 2464 1760
            WIRE 2464 1760 2624 1760
            WIRE 2624 1760 2720 1760
            WIRE 2624 1760 2624 2624
            BEGIN DISPLAY 2464 1760 ATTR Name
                ALIGNMENT SOFT-BCENTER
            END DISPLAY
        END BRANCH
        BEGIN BRANCH XLXN_45
            WIRE 1792 880 1856 880
            WIRE 1792 880 1792 1008
            WIRE 1792 1008 2256 1008
            WIRE 2256 1008 2256 1392
            WIRE 2176 1392 2256 1392
        END BRANCH
        BEGIN BRANCH XLXN_47
            WIRE 2176 1328 2272 1328
            WIRE 2272 448 2272 1328
            WIRE 2272 448 2336 448
        END BRANCH
        BEGIN BRANCH XLXN_48
            WIRE 2176 1136 2448 1136
            WIRE 2448 1136 2448 1376
            WIRE 2448 1376 2720 1376
        END BRANCH
        BEGIN BRANCH XLXN_49(2:0)
            WIRE 2176 1456 2432 1456
            WIRE 2432 1328 2432 1456
            WIRE 2432 1328 2720 1328
        END BRANCH
        BEGIN BRANCH XLXN_50
            WIRE 1728 2240 1792 2240
            WIRE 1728 2240 1728 2480
            WIRE 1728 2480 2336 2480
            WIRE 2176 1200 2336 1200
            WIRE 2336 1200 2336 2480
        END BRANCH
        BEGIN INSTANCE XLXI_12 2896 2256 R0
        END INSTANCE
        BEGIN BRANCH XLXN_51
            WIRE 2176 1264 2528 1264
            WIRE 2528 1264 2528 2096
            WIRE 2528 2096 2896 2096
        END BRANCH
        BEGIN BRANCH XLXN_52(2:0)
            WIRE 448 1312 512 1312
            WIRE 448 1312 448 1872
            WIRE 448 1872 2208 1872
            WIRE 2176 1776 2208 1776
            WIRE 2208 1776 2208 1872
        END BRANCH
        BEGIN BRANCH XLXN_53
            WIRE 2176 1520 2448 1520
            WIRE 2448 1504 2448 1520
            WIRE 2448 1504 2720 1504
        END BRANCH
        BEGIN BRANCH XLXN_54
            WIRE 2176 1584 2448 1584
            WIRE 2448 1568 2448 1584
            WIRE 2448 1568 2720 1568
        END BRANCH
        BEGIN BRANCH XLXN_55
            WIRE 2176 1648 2448 1648
            WIRE 2448 1632 2448 1648
            WIRE 2448 1632 2720 1632
        END BRANCH
        BEGIN BRANCH XLXN_56
            WIRE 2176 1712 2448 1712
            WIRE 2448 1696 2448 1712
            WIRE 2448 1696 2720 1696
        END BRANCH
        BEGIN BRANCH XLXN_57(15:0)
            WIRE 2656 1008 3184 1008
            WIRE 2656 1008 2656 1136
            WIRE 2656 1136 2720 1136
            WIRE 2816 384 3184 384
            WIRE 3184 384 3184 1008
        END BRANCH
        BEGIN BRANCH XLXN_58(15:0)
            WIRE 1776 1024 1776 2368
            WIRE 1776 2368 1792 2368
            WIRE 1776 1024 3104 1024
            WIRE 2640 976 2640 1200
            WIRE 2640 1200 2720 1200
            WIRE 2640 976 3104 976
            WIRE 3104 976 3168 976
            WIRE 3104 976 3104 1024
            WIRE 2816 448 3168 448
            WIRE 3168 448 3168 976
        END BRANCH
        BEGIN BRANCH XLXN_61(15:0)
            WIRE 2816 2016 2816 2208
            WIRE 2816 2208 2896 2208
            WIRE 2816 2016 3184 2016
            WIRE 3104 1360 3184 1360
            WIRE 3184 1360 3184 2016
        END BRANCH
        BEGIN BRANCH XLXN_62(15:0)
            WIRE 2240 2368 2560 2368
            WIRE 2560 2160 2560 2368
            WIRE 2560 2160 2896 2160
        END BRANCH
        BEGIN BRANCH XLXN_63(15:0)
            WIRE 2320 272 2320 896
            WIRE 2320 896 2336 896
            WIRE 2320 272 3344 272
            WIRE 3344 272 3344 2096
            WIRE 3280 2096 3344 2096
        END BRANCH
        BEGIN BRANCH XLXN_64
            WIRE 496 992 512 992
            WIRE 496 992 496 1968
            WIRE 496 1968 3168 1968
            WIRE 3104 1440 3168 1440
            WIRE 3168 1440 3168 1968
        END BRANCH
        BEGIN BRANCH XLXN_65
            WIRE 480 1056 512 1056
            WIRE 480 1056 480 1936
            WIRE 480 1936 3152 1936
            WIRE 3104 1504 3152 1504
            WIRE 3152 1504 3152 1936
        END BRANCH
        BEGIN BRANCH XLXN_66
            WIRE 464 1120 512 1120
            WIRE 464 1120 464 1920
            WIRE 464 1920 3136 1920
            WIRE 3104 1568 3136 1568
            WIRE 3136 1568 3136 1920
        END BRANCH
        BEGIN BRANCH XLXN_67
            WIRE 368 1184 512 1184
            WIRE 368 1184 368 1952
            WIRE 368 1952 3120 1952
            WIRE 3104 1632 3120 1632
            WIRE 3120 1632 3120 1952
        END BRANCH
        BEGIN BRANCH CLK
            WIRE 2592 1440 2640 1440
            WIRE 2640 1440 2688 1440
            WIRE 2688 1440 2720 1440
            BEGIN DISPLAY 2640 1440 ATTR Name
                ALIGNMENT SOFT-BCENTER
            END DISPLAY
        END BRANCH
        BEGIN BRANCH CLK
            WIRE 1600 2016 1664 2016
            WIRE 1664 2016 1792 2016
            BEGIN DISPLAY 1664 2016 ATTR Name
                ALIGNMENT SOFT-BCENTER
            END DISPLAY
        END BRANCH
        BEGIN BRANCH INW0(15:0)
            WIRE 1616 2080 1792 2080
        END BRANCH
        BEGIN BRANCH INW1(15:0)
            WIRE 1616 2144 1792 2144
        END BRANCH
        IOMARKER 1616 2080 INW0(15:0) R180 28
        IOMARKER 1616 2144 INW1(15:0) R180 28
        BEGIN BRANCH OUTW0(15:0)
            WIRE 2240 2080 2272 2080
        END BRANCH
        IOMARKER 2272 2080 OUTW0(15:0) R0 28
    END SHEET
END SCHEMATIC
