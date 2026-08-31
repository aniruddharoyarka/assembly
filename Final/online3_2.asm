.MODEL SMALL
.STACK 100H
.DATA
X DW ?
Y DW ?
LINE DB 0AH, 0DH, "$"

.CODE
MAIN PROC 
    MOV AX, @DATA
    MOV DS, AX
    
    CALL INDEC
    MOV X, AX
    
    MOV AH, 9
    LEA DX, LINE
    INT 21H
    
    CALL INDEC
    MOV Y, AX
    
    MOV AH, 9
    LEA DX, LINE
    INT 21H
    
    MOV AX, X
    MOV BX, Y
    
    GCD:
        XOR DX,DX
        DIV BX
        
        CMP DX, 0
        JZ END_
        
        MOV AX, BX
        MOV BX, DX
        JMP GCD 
        
    END_:
    MOV AX, BX
    CALL OUTDEC
    MOV AH, 4CH
    INT 21H 
    
MAIN ENDP
INCLUDE INDEC.ASM
INCLUDE OUTDEC.ASM
END MAIN