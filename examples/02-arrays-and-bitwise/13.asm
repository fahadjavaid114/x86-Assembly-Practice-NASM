org 0x100
m1: db 7

mov cx,8

l1:
shr byte[m1],1
dec cx
jne l1

mov ax,0x4c00
int 0x21
