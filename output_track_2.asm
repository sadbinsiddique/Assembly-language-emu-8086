.MODEL SMALL
.STACK 100H
.DATA
    msg1 DB 'Output:', 0DH, 0AH,'$'
    newline DB 0DH, 0AH, '$'
    num DB 2

.CODE
MAIN PROC
    MOV AX, @DATA
    MOV DS, AX

    ; Print "Output:"
    MOV AH, 9
    LEA DX, msg1
    INT 21H

    MOV CX, 5      ; Loop 5 times

print_loop:
    MOV AL, num
    SHL AL, 1      ; Multiply by 2 (2->4, 3->6, etc.)
    
    CMP AL, 10
    JE Print_DD1   ; If 10, jump to manual handler
    
    CMP AL, 12
    JE Print_DD2   ; If 12, jump to manual handler

    ; Handle Single Digit (0-9)
    ADD AL, '0'    ; Convert number to ASCII
    MOV DL, AL     
    MOV AH, 2      ; [FIXED] Separated from previous line
    INT 21H
    JMP skip_print

Print_DD1:         ; Handle "10"
    MOV DL, '1'
    MOV AH, 2
    INT 21H
    MOV DL, '0'
    MOV AH, 2
    INT 21H
    JMP skip_print

Print_DD2:         ; Handle "12"
    MOV DL, '1'
    MOV AH, 2
    INT 21H
    MOV DL, '2'
    MOV AH, 2
    INT 21H

skip_print:
    MOV AH, 9
    LEA DX, newline
    INT 21H

    ADD num, 1     
    LOOP print_loop ; [FIXED] Separated from ADD instruction

    ; Exit
    MOV AH, 4CH
    INT 21H
MAIN ENDP
END MAIN