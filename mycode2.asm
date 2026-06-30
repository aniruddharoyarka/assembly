.MODEL SMALL  
.STACK 100H

.DATA

MSG1 DB "ENTER FIRST NUMBER: $" 
MSG2 DB 0AH,0DH, "ENTER SECOND NUMBER: $"
MSG3 DB 0AH,0DH, "SUM: $"

.CODE    

MAIN PROC 
    MOV AX, @DATA
    MOV DS, AX  
    
    MOV AH,9
    LEA DX, MSG1
    INT 21H
     
    MOV AH,1
    INT 21H
    MOV BL,AL
    
    MOV AH,9
    LEA DX, MSG2
    INT 21H    
    
    MOV AH,1
    INT 21H
    MOV CL,AL
    
    ADD BL,CL
    SUB BL,30H
    
    MOV AH,9
    LEA DX, MSG3
    INT 21H   
    
    MOV AH,2
    MOV DL,BL
    INT 21H  
    
    MOV AH, 4CH
    INT 21H
 
    
MAIN ENDP
END MAIN