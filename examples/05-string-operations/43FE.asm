org 0x100
jmp start
str1: db 'My Name is Khan'
length: dw 15


fun:
    push bp
    mov bp,sp
    mov ax,0xb800
    mov es,ax

    mov ah,0x07
    mov cx,[bp+4]
    mov si,[bp+6]
    add si,cx
    inc cx
    l1:
        lodsb
        sub si,2
        stosw
        loop l1
    pop bp
ret 4


start:
    mov ax,str1
    push ax
    push word[length]
    call fun

mov ax,0x4c00
int 0x21