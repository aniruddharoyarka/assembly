.MODEL SMALL
.STACK 100H

.DATA

.CODE
MAIN PROC
    MOV DH, 128D
    XOR DH, 10101010B
    
    MOV CX, 8
    
    PRINT:
        ROR DH,1
        JC PRINT_ONE
        MOV AH, 2
        MOV DL, '0'
        INT 21H
        JMP SKIP
        
    PRINT_ONE:
        MOV AH, 2
        MOV DL, '1'
        INT 21H
    SKIP:
        LOOP PRINT
    
    _END:
        MOV AH, 4CH
        INT 21H
    
MAIN ENDP
END MAIN