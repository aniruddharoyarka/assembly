.MODEL SMALL
.STACK 100H

.DATA 

A EQU 4

B DB ?
C DB 2

MSG1 DB "ENTER VALUE OF B: $"
MSG2 DB 0AH,0DH, "VALUE OF C: $"

.CODE
MAIN PROC
    MOV AX,@DATA
    MOV DS, AX
    
    MOV AH, 9
    LEA DX, MSG1
    INT 21H
    
    MOV AH, 1
    INT 21H
    SUB AL, 30H
    MOV B,AL
    
    MOV AL, A
    MOV BL, B
    ADD AL,BL
    
    ADD BL,BL
    
    SUB AL,BL
    
    MOV CL,C
    ADD CL,C
    ADD CL,C
    
    ADD AL,CL
    ADD AL,30H
    MOV C,AL
    
    MOV AH, 9
    LEA DX, MSG2
    INT 21H
    
    MOV AH,2
    MOV DL,C
    INT 21H 
    
    MOV AH,4CH
    INT 21H
    
    
MAIN ENDP
END MAIN