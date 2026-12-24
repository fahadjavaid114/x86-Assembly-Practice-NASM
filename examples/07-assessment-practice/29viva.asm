org 0x100
jmp start
x: db '23F0000'


start:
clear:
    mov ax, 0xb800 
    mov es, ax 
    mov di, 0 
nextchar:
    mov word [es:di], 0x0720 
    add di, 2 
    cmp di, 4000 
    jne nextchar

mov ax,0xb800
mov es,ax
mov bx,0
mov di,0
l1:
mov al,[x+bx]
mov ah,0x07
mov word[es:di],ax
add di,2
add bx,1
cmp bx,7
jl l1

mov ax,0x4c00
int 0x21