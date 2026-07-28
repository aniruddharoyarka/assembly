.MODEL SMALL
.STACK 100H

.DATA

COUNT DB 0

.CODE
MAIN PROC
    MOV AX, @DATA
    MOV DS, AX
    
    MOV CX,15
    INPUT:
        MOV AH, 1
        INT 21H
        
        CMP AL, 'f'
        JE _END
        INC COUNT
        LOOP INPUT
 
    _END:
        MOV DL, COUNT
        ADD DL, '0'
        MOV AH, 2
        
        INT 21H
        
        MOV AH, 4CH
        INT 21H
    
MAIN ENDP
END MAIN