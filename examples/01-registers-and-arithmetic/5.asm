[org 0x0100]

x: dw 1,2,1,2,1,2,1,2,1,2
result: dw 0

mov ax, 0
mov cx, 10
mov bx, x

loop_1:
add ax, [bx]
add bx,2
sub cx, 1
jnz loop_1

mov [result], ax

mov ax, 0x4c00
int 0x21
