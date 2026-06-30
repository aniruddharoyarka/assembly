.MODEL SMALL

.STACK 100H

.DATA 

MSG1 DB "LENGTH: $"
MSG2 DB 0AH,0DH, "WIDTH: $"  
MSG3 DB 0AH,0DH, "PERIMETER: $"

.CODE
MAIN PROC
    MOV AX, @DATA
    MOV DS, AX
    
    MOV AH, 9
    LEA DX, MSG1
    INT 21H
       
    MOV AH,1
    INT 21H
    SUB AL,30H
    MOV BL,AL
    
    MOV AH, 9
    LEA DX, MSG2
    INT 21H 
    
    MOV AH,1
    INT 21H
    SUB AL,30H
    MOV CL,AL
    
    ADD BL,CL
    ADD BL,BL
    ADD BL,30H
    
    MOV AH, 9
    LEA DX, MSG3
    INT 21H
    
    MOV AH,2
    MOV DL, BL
    INT 21H
    
MAIN ENDP
END MAIN