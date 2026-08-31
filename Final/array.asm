.MODEL SMALL
.STACK 100H

.DATA
    ARR DB 3,5,1,9,4
    LINE DB 0AH, 0DH, "$"
    SUM DB 0
    MAX DB -100
    MIN DB 100

.CODE
MAIN PROC 
    MOV AX, @DATA
    MOV DS, AX
    
    MOV CX, 5
    LEA SI,ARR
    
    ;print
    PRINT:
        XOR AX, AX
        MOV AL,ARR[SI]
        CALL OUTDEC
        INC SI
        LOOP PRINT
    
    
    MOV AH, 9
    LEA DX, LINE
    INT 21H
    
    ;sum
    MOV CX, 5
    LEA SI,ARR
    
    SUM_OF_ARRAY:
        XOR AX, AX
        MOV AL,ARR[SI]
        ADD SUM, AL
        INC SI
        LOOP SUM_OF_ARRAY          
           
    XOR AX, AX
    MOV AL,SUM
    CALL OUTDEC
    
    MOV AH, 9
    LEA DX, LINE
    INT 21H
    
    ;max
    MOV CX, 5
    LEA SI,ARR
    
    MAXIMUM:
        XOR AX, AX
        MOV AL,ARR[SI]
        INC SI
        CMP AL,MAX
        JG MAX_INC
        JMP _SKIP_MAX    
    
    MAX_INC:
        MOV MAX, AL
    
    _SKIP_MAX:
        LOOP MAXIMUM
    
    XOR AX, AX
    MOV AL,MAX
    CALL OUTDEC
    
    MOV AH, 9
    LEA DX, LINE
    INT 21H
    
    ;min
    MOV CX, 5
    LEA SI,ARR
    
    MINIMUM:
        XOR AX, AX
        MOV AL,ARR[SI]
        INC SI
        CMP AL,MIN
        JL MIN_INC
        JMP _SKIP_MIN    
    
    MIN_INC:
        MOV MIN, AL
    
    _SKIP_MIN:
        LOOP MINIMUM
    
    XOR AX, AX
    MOV AL,MIN
    CALL OUTDEC
    
    END_:
    MOV AH, 4CH
    INT 21H 
    
MAIN ENDP
INCLUDE INDEC.ASM
INCLUDE OUTDEC.ASM
END MAIN