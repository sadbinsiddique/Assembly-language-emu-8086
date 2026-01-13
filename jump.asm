.model
.stack 100
.data
.code
MAIN PROC
    mov AH, 2
    mov CX, 256
    mov DL, 0
    
    print_loop:
        int 21H
        inc DL
        jnz print_loop
    
    mov AH, 4CH
    int 21H
MAIN ENDP
END MAIN