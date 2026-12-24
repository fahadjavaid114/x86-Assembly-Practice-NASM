org 0x100
a: db '123456789'
jmp start



clear:
mov ax, 0xb800 
mov es, ax 
mov di, 0 

nextchar:
mov word [es:di], 0x0720 
add di, 2 
cmp di, 4000 
jne nextchar

ret



displayEvenIndexValue:
mov di,0
mov cx,5
mov bx,0

l1:
mov ax,0xb800
mov es,ax
mov ah,0x01
mov al,[a+bx]
mov word[es:di],ax
add di,2
add bx,2
loop l1

ret



start:
call clear
call displayEvenIndexValue

mov ax,0x4c00
int 0x21
