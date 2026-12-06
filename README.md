# miniPIC24
miniPIC24 processor project in ISE9.2

configuration:
-6 bit PC
-32x24 memory
-16 regs (W0-W15)
-Data mem 16x16+3

instructions:
ADD Wb, Ws, Wd
SUB Wb, Ws, Wd
AND Wb, Ws, Wd
IOR Wb, Ws, Wd
MOV Wns,f
MOV f, Wnd
BRA Expr
BTSTS.Z Ws,#bit4
SUBB Wb,#lit5,Wd
SETM Wd
RLC Ws,Wd
BRA OV,Expr
BRA C,Expr
BRA N,Expr
BRA Z,Expr

flags:
OV, N, Z, C
