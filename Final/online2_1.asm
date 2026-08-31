.MODEL SMALL
.STACK 100H

.DATA
LINE DB 0AH,0DH, "$"

.CODE
MAIN PROC

    MOV AX, @DATA
    MOV DS, AX

    ; Take input N
    MOV AH, 1
    INT 21H

    ; Convert ASCII to number
    ; Example: '5' = 35H
    ; 35H - 30H = 05H
    SUB AL, 30H

    ; BL = N
    ; BL controls the number of rows
    MOV BL, AL
    
    MOV AH, 9
    LEA DX, LINE
    INT 21H

OUTER:
    ; Start every row from N
    ; Example: N = 5, AL = 5
    MOV AL, BL

    ; BH = number of digits to print in this row
    ; First row  = 5 digits
    ; Second row = 4 digits
    ; Third row  = 3 digits
    MOV BH, BL


INNER:
    ; Convert number to ASCII
    ; Example: 5 -> '5'
    MOV DL, AL
    ADD DL, 30H

    ; Save AX because INT 21H can change AL
    PUSH AX

    ; Print character in DL
    MOV AH, 2
    INT 21H

    ; Restore AL
    POP AX

    ; Go to the next smaller number
    ; 5 -> 4 -> 3 -> 2 -> 1
    DEC AL

    ; One number has been printed
    DEC BH

    ; If BH is not zero, print another number
    JNZ INNER

    ; Move to the next line
    MOV AH, 9
    LEA DX, LINE
    INT 21H

    ; Reduce the number of digits for the next row
    ; 5 -> 4 -> 3 -> 2 -> 1
    DEC BL

    ; If BL is not zero, print another row
    JNZ OUTER

    ; Exit
    MOV AH, 4CH
    INT 21H

MAIN ENDP
END MAIN