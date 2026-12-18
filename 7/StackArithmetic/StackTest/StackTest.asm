// CodeWriter Hack assembly output file StackTest.asm


//push constant 17
@17
D=A
@SP
A=M
M=D
@SP
M=M+1

//push constant 17
@17
D=A
@SP
A=M
M=D
@SP
M=M+1

//eq
@SP
AM=M-1
D=M
A=A-1
D=M-D
@CMP_eq_0_TRUE
D;JEQ
@SP
A=M-1
M=0
@CMP_eq_0_DONE
0;JMP
(CMP_eq_0_TRUE)
@SP
A=M-1
M=-1
(CMP_eq_0_DONE)

//push constant 17
@17
D=A
@SP
A=M
M=D
@SP
M=M+1

//push constant 16
@16
D=A
@SP
A=M
M=D
@SP
M=M+1

//eq
@SP
AM=M-1
D=M
A=A-1
D=M-D
@CMP_eq_1_TRUE
D;JEQ
@SP
A=M-1
M=0
@CMP_eq_1_DONE
0;JMP
(CMP_eq_1_TRUE)
@SP
A=M-1
M=-1
(CMP_eq_1_DONE)

//push constant 16
@16
D=A
@SP
A=M
M=D
@SP
M=M+1

//push constant 17
@17
D=A
@SP
A=M
M=D
@SP
M=M+1

//eq
@SP
AM=M-1
D=M
A=A-1
D=M-D
@CMP_eq_2_TRUE
D;JEQ
@SP
A=M-1
M=0
@CMP_eq_2_DONE
0;JMP
(CMP_eq_2_TRUE)
@SP
A=M-1
M=-1
(CMP_eq_2_DONE)

//push constant 892
@892
D=A
@SP
A=M
M=D
@SP
M=M+1

//push constant 891
@891
D=A
@SP
A=M
M=D
@SP
M=M+1

//lt
@SP
AM=M-1
D=M
A=A-1
D=M-D
@CMP_lt_0_TRUE
D;JLT
@SP
A=M-1
M=0
@CMP_lt_0_DONE
0;JMP
(CMP_lt_0_TRUE)
@SP
A=M-1
M=-1
(CMP_lt_0_DONE)

//push constant 891
@891
D=A
@SP
A=M
M=D
@SP
M=M+1

//push constant 892
@892
D=A
@SP
A=M
M=D
@SP
M=M+1

//lt
@SP
AM=M-1
D=M
A=A-1
D=M-D
@CMP_lt_1_TRUE
D;JLT
@SP
A=M-1
M=0
@CMP_lt_1_DONE
0;JMP
(CMP_lt_1_TRUE)
@SP
A=M-1
M=-1
(CMP_lt_1_DONE)

//push constant 891
@891
D=A
@SP
A=M
M=D
@SP
M=M+1

//push constant 891
@891
D=A
@SP
A=M
M=D
@SP
M=M+1

//lt
@SP
AM=M-1
D=M
A=A-1
D=M-D
@CMP_lt_2_TRUE
D;JLT
@SP
A=M-1
M=0
@CMP_lt_2_DONE
0;JMP
(CMP_lt_2_TRUE)
@SP
A=M-1
M=-1
(CMP_lt_2_DONE)

//push constant 32767
@32767
D=A
@SP
A=M
M=D
@SP
M=M+1

//push constant 32766
@32766
D=A
@SP
A=M
M=D
@SP
M=M+1

//gt
@SP
AM=M-1
D=M
A=A-1
D=M-D
@CMP_gt_0_TRUE
D;JGT
@SP
A=M-1
M=0
@CMP_gt_0_DONE
0;JMP
(CMP_gt_0_TRUE)
@SP
A=M-1
M=-1
(CMP_gt_0_DONE)

//push constant 32766
@32766
D=A
@SP
A=M
M=D
@SP
M=M+1

//push constant 32767
@32767
D=A
@SP
A=M
M=D
@SP
M=M+1

//gt
@SP
AM=M-1
D=M
A=A-1
D=M-D
@CMP_gt_1_TRUE
D;JGT
@SP
A=M-1
M=0
@CMP_gt_1_DONE
0;JMP
(CMP_gt_1_TRUE)
@SP
A=M-1
M=-1
(CMP_gt_1_DONE)

//push constant 32766
@32766
D=A
@SP
A=M
M=D
@SP
M=M+1

//push constant 32766
@32766
D=A
@SP
A=M
M=D
@SP
M=M+1

//gt
@SP
AM=M-1
D=M
A=A-1
D=M-D
@CMP_gt_2_TRUE
D;JGT
@SP
A=M-1
M=0
@CMP_gt_2_DONE
0;JMP
(CMP_gt_2_TRUE)
@SP
A=M-1
M=-1
(CMP_gt_2_DONE)

//push constant 57
@57
D=A
@SP
A=M
M=D
@SP
M=M+1

//push constant 31
@31
D=A
@SP
A=M
M=D
@SP
M=M+1

//push constant 53
@53
D=A
@SP
A=M
M=D
@SP
M=M+1

//add
@SP
AM=M-1
D=M
A=A-1
M=D+M

//push constant 112
@112
D=A
@SP
A=M
M=D
@SP
M=M+1

//sub
@SP
AM=M-1
D=M
A=A-1
M=M-D

//neg
@SP
A=M-1
M=-M

//and
@SP
AM=M-1
D=M
A=A-1
M=D&M

//push constant 82
@82
D=A
@SP
A=M
M=D
@SP
M=M+1

//or
@SP
AM=M-1
D=M
A=A-1
M=D|M

//not
@SP
A=M-1
M=!M
(END)
@END
0;JMP

//VMTranslator: finished translation.
