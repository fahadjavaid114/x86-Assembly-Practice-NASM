org 100h
jmp start

clrscr:
    push es
    push ax
    push di
    push cx

    mov ax, 0xb800       ; Video memory segment
    mov es, ax           ; Load video segment to ES
    xor di, di           ; Start from offset 0
    mov ax, 0x0720       ; Attribute (white on black) and space
    mov cx, 2000         ; Total number of words (80x25 screen)
    
    rep stosw            ; Fill screen with `ax` value

    pop cx
    pop di
    pop ax
    pop es
    ret

start:
    call clrscr           ; Clear the screen

    mov ax, 0x4c00       ; Exit program
    int 0x21
