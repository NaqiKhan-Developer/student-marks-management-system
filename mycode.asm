                                   .MODEL SMALL
.STACK 100h
.DATA
msg1 db "Enter Marks 1: $"
msg2 db 13,10,"Enter Marks 2: $"
msg3 db 13,10,"Enter Marks 3: $"
msg4 db 13,10,"Grade: $"
gradeA db "A$"
gradeB db "B$"
gradeC db "C$"
gradeF db "F$"

.CODE
MAIN PROC
MOV AX,@DATA
MOV DS,AX

; Input marks 1
LEA DX,msg1
MOV AH,09
INT 21h
MOV AH,01
INT 21h
SUB AL,30h
MOV BL,AL

; Input marks 2
LEA DX,msg2
MOV AH,09
INT 21h
MOV AH,01
INT 21h
SUB AL,30h
MOV CL,AL

; Input marks 3
LEA DX,msg3
MOV AH,09
INT 21h
MOV AH,01
INT 21h
SUB AL,30h
MOV DL,AL

; Total
MOV AL,BL
ADD AL,CL
ADD AL,DL

; Grade
LEA DX,msg4
MOV AH,09
INT 21h

CMP AL,24
JGE A
CMP AL,18
JGE B
CMP AL,12
JGE C
JMP F

A: LEA DX,gradeA
JMP PRINT
B: LEA DX,gradeB
JMP PRINT
C: LEA DX,gradeC
JMP PRINT
F: LEA DX,gradeF

PRINT:
MOV AH,09
INT 21h

MOV AH,4Ch
INT 21h
MAIN ENDP
END MAIN