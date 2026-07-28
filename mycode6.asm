.MODEL SMALL
.STACK 100H

.DATA

.CODE
MAIN PROC
    MOV BH, 127
    AND BH, 10101010B
    
    MOV CX, 8
    
    _LOOP:
        ROR BH, 1
        JC _ONE
        MOV AH, 2
        MOV DL, '0'
        INT 21H
        JMP _SKIP
 
    _ONE:
        MOV AH, 2
        MOV DL, '1'
        INT 21H
        
    _SKIP:
        LOOP _LOOP
    
    _END:
        MOV AH, 4CH
        INT 21H
    
MAIN ENDP
END MAIN