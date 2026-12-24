[org 0x0100]

mov bx, Quiz2
mov ax, 0
mov cx, 7

add_loop:
add ax, [bx]
add bx, 2
sub ax, [bx]
add bx, 2
sub cx, 1
jnz add_loop
mov [MARKS], ax

mov ax, 0x4c00
int 0x21

Quiz2: dw 2,3,4,5,6,7,8,9,10,11,12,13,14,20
MARKS: dw 0
