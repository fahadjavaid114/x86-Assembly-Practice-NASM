org 0x100
jmp start
arr: dw 1,3,15,6,255,8,4,7
size: dw 8



count_zeroes:
push dx
mov ax,[arr+bx]
mov cx,16
mov dx,0
l2:
shr ax,1
jc skip1
inc dx
skip1:
loop l2
mov [arr+bx],dx
pop dx
ret



count_ones:
push dx
mov ax,[arr+bx]
mov cx,16
mov dx,0
l3:
shr ax,1
jnc skip2
inc dx
skip2:
loop l3
mov [arr+bx],dx
pop dx
ret



count_bits:
shr ax,1
jc odd
call count_zeroes
jmp done
odd:
call count_ones
done:
ret



process_word:
mov dx,[size]
shl dx,1
mov bx,0
l1:
mov ax,[arr+bx]
call count_bits
add bx,2
cmp bx,dx
jl l1
ret



start:
call process_word

mov ax,0x4c00
int 0x21