.MODEL SMALL
.STACK 100H    

.DATA       
MSG1 DB "Enter a lowercase letter: $" 
MSG2 DB "Corresponding uppercase letter: $"

.CODE
MAIN PROC
    ;initializing data    
    MOV AX, @DATA
    MOV DS,AX
    
    ;printing msg1
    MOV AH,9
    LEA DX, MSG1
    INT 21H  
    
    ;taking input
    MOV AH, 1
    INT 21H
    
    ;converting from upper to lower case and storing
    SUB AL,20H 
    MOV BL,AL 
    
    ;new line and deleting space
    MOV AH,2
    MOV DL,0AH  
    INT 21H         
    MOV DL,0DH
    INT 21H
    
    ;printing msg1
    MOV AH,9
    LEA DX, MSG2
    INT 21H
    
    ;printing uppercase
    MOV AH,2 
    MOV DL,BL
    INT 21H  
    
    ;giving program control to OS
    MOV AH, 4CH
    INT 21H

MAIN ENDP 

END MAIN