.MODEL SMALL
.STACK 100H

.DATA

.CODE
MAIN PROC
    MOV BH, 128d
    XOR BH, 10101010b
    
    MOV CL, 8
    MOV BL, BH
    MOV DL, 0
    
    _LOOP:
        CMP CL,0
        JLE _END
        TEST BL, 10000000b
        JNZ _NEXT
        
        INC DL
    
    _NEXT:
        DEC CL
        SHL BL,1
        JMP _LOOP
    
    _END:
        
        ADD DL, '0'
        MOV AH,2
        INT 21H
        MOV AH, 4CH
        INT 21H
    
MAIN ENDP
END MAIN