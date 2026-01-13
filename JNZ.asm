.MODEL SMALL
.STACK 100h

.DATA
    msg1 DB 'CX is not Zero$'
    msg2 DB 'CX is Zero$'

.CODE
MAIN PROC
    MOV AX, @DATA      ; Initialize Data Segment
    MOV DS, AX

    MOV CX, 7          ; Initialize CX with non-zero value

    CMP CX, 0
    JNZ not_zero       ; Jump if CX != 0

    ; ---- CX == 0 ----
    MOV AH, 09h
    LEA DX, msg2
    INT 21h
    JMP done

not_zero:
    ; ---- CX != 0 ----
    MOV AH, 09h
    LEA DX, msg1
    INT 21h

done:
    MOV AH, 4Ch        ; Exit program
    INT 21h

MAIN ENDP
END MAIN
