; swapping two arrays
[org 0x100]

jmp start
num1: dw 0,1,2,5,6,7,-1,-3
num2: dw 0,1,2,3,4,5,6,7

start:
mov bx,0

l1:
mov ax, [num1+bx]
mov dx, [num2+bx]
mov [num1+bx],dx
mov [num2+bx],ax

add bx ,2
cmp bx, 16
jne l1

mov ax,0x4c00
int 0x21