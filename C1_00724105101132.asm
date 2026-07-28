.MODEL SMALL
.STACK 100H

.DATA

.CODE
MAIN PROC
    
    ; question 1
    MOV AX, 8000H
    NEG AX

    ; question 2
    MOV AX, 7FFFH
    MOV BX, 0001H
    ADD AX, BX

    ; question 3
    MOV AX, 0FFFFH
    INC AX

    MOV AH, 4CH
    INT 21H

MAIN ENDP
END MAIN
