.MODEL SMALL
.STACK 100H

.DATA
MSG0 DB "ENTER DIGITS: $"

NEW_LINE DB 0AH,0DH,"$"  

ODD_COUNT DB 0AH,0DH,"ODD: $"  
EVEN_COUNT DB 0AH,0DH,"EVEN: $"

ODD DB 0
EVEN DB 0 

.CODE

MAIN PROC
    MOV AX, @DATA
    MOV DS,AX
    
    MOV AH,9
    LEA DX,MSG0
    INT 21H
    
    MOV AH,1
    INT 21H
    
    SUB AL, '0'
    
    MOV AH,0
    MOV CX,AX
    
    _LOOP:
        JCXZ _END
        
        MOV AH,1
        INT 21H
        
        AND AL, 01H
        
        JZ _EVEN
        ;if doesnot jump then its odd
        
        INC ODD
        JMP _NXT       
    

    _EVEN:
        INC EVEN
        JMP _NXT
    
    _NXT:
        DEC CX
        JMP _LOOP
    
    _END:
        MOV AH,9
        LEA DX,ODD_COUNT
        INT 21H
        
        MOV DL,ODD
        ADD DL, '0'
        MOV AH,2
        INT 21H
        
        MOV AH,9
        LEA DX,EVEN_COUNT
        INT 21H
        
        MOV DL,EVEN
        ADD DL, '0'
        MOV AH,2
        INT 21H
        
        MOV AH,4CH
        INT 21H
        
MAIN ENDP
END MAIN





ret




