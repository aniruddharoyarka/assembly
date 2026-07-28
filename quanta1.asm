.MODEL SMALL
.STACK 100H

.DATA
COUNT DB 0

.CODE
MAIN PROC
    MOV AX, @DATA
    MOV DS, AX
    
    MOV BH, 128d
    XOR BH, 10101010b
    
    MOV CX, 8
    
    FUNC:
        ROL BH,1
        JNC ADD_ZERO
        JMP _SKIP
    
    ADD_ZERO:
        INC COUNT
    
    _SKIP:
        LOOP FUNC
    
    
    END_:
        MOV DL, COUNT
        ADD DL, '0'
        MOV AH,2
        INT 21H
        MOV AH, 4CH
        INT 21H 
    
MAIN ENDP
END MAIN