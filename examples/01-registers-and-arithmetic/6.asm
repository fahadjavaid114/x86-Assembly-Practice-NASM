[org 0x0100]

mov bx, num1
mov ax, [bx]
inc ax
mov [bx], ax

mov bx, num2
mov bx, [bx]
dec bx
mov [num2], bx

mov bx, num1
mov ax, [bx]
mov bx, num2
mov bx, [bx]
mov [num1], bx
mov [num2], ax

mov bx, num1
mov ax, [bx]
mov bx, num2
mov bx, [bx]

mov ax, 0x4c00
int 0x21

num1: dw 5
num2: dw 8
