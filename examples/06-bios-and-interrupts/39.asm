; print string using bios service
[org 0x0100]
jmp start
message: db 'Hello World'
message2: db 'Hello 12344'
message3: db 'Hello 00000'

clear:
    push ax
    push es
    push cx
    push di

    mov ax,0xb800
    mov es,ax
    mov di,0
    mov cx,2000

    mov ax,0720h
    rep stosw

    pop di
    pop cx
    pop es
    pop ax

    ret

start:    
    call clear

    mov ah, 0x13 ; service 13 - print string
    mov al, 1 ; subservice 01 – update cursor
    mov bh, 0 ; output on page 0
    mov bl, 27 ; attribute

    mov dx, 0x0A03 ; row 10 column 3
    mov cx, 11 ; length of string
    push cs
    pop es
    mov bp, message ; offset of string
    int 0x10 ; call BIOS video service

    mov dx, 0x0B03 ; row 10 column 3
    mov cx, 11 ; length of string
    push cs
    pop es
    mov bp, message2 ; offset of string
    int 0x10 ; call BIOS video service

    mov dx, 0x0C03 ; row 10 column 3
    mov cx, 11 ; length of string
    push cs
    pop es
    mov bp, message3 ; offset of string
    int 0x10 ; call BIOS video service


mov ax, 0x4c00 ; terminate program
int 0x21