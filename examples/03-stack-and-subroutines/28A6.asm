org 0x0100
jmp start


fun:
push ax
push bx
push cx
push si
push di


sub sp,10
mov word[bp-10],1
mov word[bp-12],3
mov word[bp-14],2
mov word[bp-16],4
mov word[bp-18],5

add sp,10

pop di
pop si
pop cx
pop bx
pop ax
ret



clear:
mov ax,0xb800
mov es,ax
mov di,0
l1:
mov word[es:di],0x0720
add di,2
cmp di,4000
jne l1
ret



show:
call clear
mov di,0
add ax,'0'
mov ah,0x07
mov word[es:di],ax

mov ax,bx
add di,16
add ax,'0'
mov ah,0x07
mov word[es:di],ax

mov ax,cx
add di,16
add ax,'0'
mov ah,0x07
mov word[es:di],ax

ret



start:
mov ax,0
push ax
mov ax,6
push ax
mov ax,8
push ax
mov ax,3
push ax
mov ax,1
push ax
mov ax,2
push ax
mov ax,3
push ax

call fun

pop ax
pop ax
pop ax
pop ax
pop cx
pop bx
pop ax

call show

mov ax,0x4c00
int 0x21