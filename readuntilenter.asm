.MODEL SMALL
.STACK 100H

.DATA
MSG0 DB "ENTER CHARACTERS: $"
NEW_LINE DB 0AH,0DH,"$"
  
NUM_COUNT DB 0AH,0DH,"TOTAL DIGITS: $"  
CHAR_COUNT DB 0AH,0DH,"TOTAL CHARACTERS: $"

NUM DB 0
CHAR DB 0 

.CODE

MAIN PROC
    MOV AX, @DATA
    MOV DS,AX
    
    MOV AH,9
    LEA DX, MSG0
    INT 21H
    
    _INPUT:
        MOV AH, 1
        INT 21H
        
        CMP AL, 0DH
        JE _END
        
        ;MOV AH,9
        ;LEA DX, NEW_LINE
        ;INT 21H
        
        CMP AL,'0'
        JL _CHAR
        
        CMP AL,'9'
        JG _CHAR
        
        INC NUM
        JMP _INPUT

       
    
    _CHAR:
        INC CHAR
        JMP _INPUT
    
    _END:
        MOV AH,9
        LEA DX, NUM_COUNT
        INT 21H
        
        MOV DL,NUM
        ADD DL, '0'
        MOV AH, 2
        INT 21H
        
        MOV AH,9
        LEA DX, CHAR_COUNT
        INT 21H
        
        MOV DL,CHAR
        ADD DL, '0'
        MOV AH, 2
        INT 21H
        
        
        MOV AH,4CH
        INT 21H
        
MAIN ENDP
END MAIN



