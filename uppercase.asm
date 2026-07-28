.MODEL SMALL
.STACK 100H

.DATA
MSG0 DB "ENTER CHAR: $"
MSG1 DB 0AH,0DH, "CHAR IS UPPERCASE$"

.CODE

MAIN PROC
    MOV AX, @DATA
    MOV DS,AX
    
    MOV AH,9
    LEA DX,MSG0
    INT 21H
    
    MOV AH,1
    INT 21H
    MOV BL,AL
    
    CMP BL, 'A'
    JL _END
    CMP BL, 'Z'
    JG _END
    
    MOV AH,9
    LEA DX,MSG1
    INT 21H
    JMP _END
       
    _END:
        MOV AH,4CH
        INT 21H
        
MAIN ENDP
END MAIN



