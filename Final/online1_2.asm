.MODEL SMALL
.STACK 100H

.DATA
MSG1 DB "Enter a lowercase letter: $"    
MSG2 DB 0AH, 0DH, "Enter a lowercase letter: $"

.CODE
MAIN PROC
    MOV AX, @DATA
    MOV DS, AX
    
    MOV AH,9
    LEA DX, MSG1
    INT 21H
    
    MOV AH,1
    INT 21H
    
    SUB AL, 20H
    MOV BL,AL
    
    MOV AH,9
    LEA DX, MSG2
    INT 21H
    
    MOV DL, BL     
    MOV AH,2
    INT 21H   

MAIN ENDP    
END MAIN