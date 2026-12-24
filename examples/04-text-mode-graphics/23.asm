org 100h
b: db 0x01

clrscr:
    push es
    push ax
    push di
    mov ax, 0xb800
    mov es, ax
    mov di, 0
nextloc:
    mov word [es:di], 0x0720
    add di, 2
    cmp di, 4000
    jne nextloc

    pop di
    pop ax
    pop es

mov ax,0xb800
mov es,ax
mov ah,0x07
mov al,1h
mov [es:0],ax

mov ax,0x4c00
int 0x21