org 0x0100
jmp start
num1: dw 1,1,2,2,3,3,4,5,3,2,4

update:
mov dx,[num1+bx+2]
jmp notless

start:
mov bx, 0

l1:
mov ax,[num1+bx]
cmp ax,[num1+bx+2]
jg update

notless:
add bx,2
cmp bx,20
jne l1

mov ax,dx

mov ax,0x4c00
int 0x21




