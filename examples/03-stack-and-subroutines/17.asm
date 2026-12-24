org 0x100
jmp start

fun:
mov dx,4
mov cx,5
ret

fun1:
push dx
push cx
mov dx,1
mov cx,2
pop cx
pop dx
ret

fun2:
push dx
push cx
mov dx,2
mov cx,3
pop dx
pop cx
ret

fun3:
push dx
push cx
mov dx,7
mov cx,8
pop ax
pop dx
ret

fun4:
push ax
push cx
push dx
pop cx
pop dx
pop ax
ret

start:
mov dx,2
mov cx,3

call fun

call fun1

call fun2

call fun3

call fun4
mov bx,1

mov ax,0x4c00
int 0x21