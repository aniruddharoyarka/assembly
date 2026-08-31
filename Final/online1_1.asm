.MODEL SMALL
.STACK 100H

.DATA
A DB ?
B DB 3
C EQU 1
MSG1 DB "ENTER VALUE OF A: $" 
MSG2 DB 0AH, 0DH, "B: $"

.CODE
MAIN PROC
    MOV AX, @DATA
    MOV DS, AX
    
    ;print msg1
    MOV AH,9
    LEA DX, MSG1
    INT 21H
    
    ;A
    MOV AH, 1
    INT 21H
    
    SUB AL, 30H
    MOV A, AL
    
    ADD AL,A
    ADD AL,A
    
    MOV BL,AL
    
    ;C
    MOV AL, C
    ADD AL, AL
    
    SUB BL,B
    ADD BL,AL
    
    ;answer
    MOV AH,9
    LEA DX, MSG2
    INT 21H
    
    ADD BL, 30H
    MOV DL, BL
    MOV AH, 2
    INT 21H
     
    
MAIN ENDP
END MAIN