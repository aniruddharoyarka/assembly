.MODEL SMALL
.STACK 100H

.DATA
MSG DB 0DH, 0AH, "Even Digits: $"
COUNT DB 0

.CODE
MAIN PROC
    MOV AX, @DATA
    MOV DS, AX
    
    MOV CX, 10
    
    L1:
        MOV AH, 1
        INT 21H
        
        TEST AL, 1
        JNZ IS_ODD
        
        INC COUNT
        
        MOV DL,AL
        MOV AH, 2
        INT 21H
        
    IS_ODD:
        LOOP L1    

    ; Exit Program
    MOV AH, 9
    LEA DX, MSG
    INT 21H
    
    MOV AH, 2
    MOV DL, COUNT
    ADD DL, 30H
    INT 21H
    
    
    MOV AH, 4CH
    INT 21H
MAIN ENDP
END MAIN