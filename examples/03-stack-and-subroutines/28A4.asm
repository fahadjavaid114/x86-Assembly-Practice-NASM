org 0x100
jmp start
n: dw 6
result: dw 0


show:
clear:
    mov ax, 0xb800 
    mov es, ax 
    mov di, 0 
nextchar:
    mov word [es:di], 0x0720 
    add di, 2 
    cmp di, 4000 
    jne nextchar

	mov ax,[result]
	mov  bx,10
	mov cx,0

next_digit
	mov dx,0
	div bx
	add dl, '0'
	push dx
	inc cx
	cmp ax,0
	jnz next_digit

mov di,0
    mov ax, 'R' | 0x0700
    mov [es:di], ax
    add di, 2
    mov ax, 'e' | 0x0700
    mov [es:di], ax
    add di, 2
    mov ax, 's' | 0x0700
    mov [es:di], ax
    add di, 2
    mov ax, ':' | 0x0700
    mov [es:di], ax
    add di, 2
    mov ax, ' ' | 0x0700
    mov [es:di], ax
    add di, 2

next_position:
	pop  dx 
	mov dh, 0x07
	mov [es:di],dx
	add di,2
	loop next_position

ret


calculating:
mov cx,0
mov ax,cx
l1:
inc cx
mov ax,cx
mul cx
add [result],ax
cmp cx,si
jl l1
ret


start:
mov si,[n]
add si,5
call calculating
call show

mov ax,0x4c00
int 0x21