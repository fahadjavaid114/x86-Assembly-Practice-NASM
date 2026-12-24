;an idea of al, ah & ax
org 0x100
m1: dw 0

mov al,2
mov dx,ax
mov ah,4
mov dx,ax
mov [m1],al
mov [m1],ah
mov [m1],ax
mov [m1],dx

mov ax,0x4c00
int 0x21