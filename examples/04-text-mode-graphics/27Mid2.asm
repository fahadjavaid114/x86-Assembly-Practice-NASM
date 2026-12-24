org 0x100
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



draw:
push bp
mov bp,sp
push ax
push bx
push cx
push dx
push es
push si
push di

mov ax,[bp+4]
mov dx,[bp+6]
mov cl,80
mul cl
add ax,dx
mov cl,2
mul cl

mov di,ax
mov di,350
mov ax,0xb800
mov es,ax
mov cx,0
mov bx,0
mov dl,0x31

outer:
inc cx
mov si,0

inner:
mov al,dl
mov ah,0x07
mov word[es:di],ax
add di,2
add si,1
cmp si,cx
jb inner

add di,158
sub di,bx
add bx,2
inc dl
cmp cx,5
jb outer


pop di
pop si
pop es
pop dx
pop cx
pop bx
pop ax
pop bp

ret 4



start:
call clear
mov ax,15
push ax
mov ax,2
push ax
call draw

mov ax,0x4c00
int 0x21
