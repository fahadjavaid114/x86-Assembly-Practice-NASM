org 0x100
jmp start

message: db '12345'
smiley: db 0x01

start:
    call clear
    call draw
    jmp exit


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
    mov cx, 12
    mov di, 164
    mov ax, 0xb800
    mov es, ax

L1:
    mov al, [smiley]
    mov ah, 0x02
    mov word [es:di], ax
    add di, 174
    loop L1

sub di,174
    mov al, [smiley]
    mov ah, 0x01
    mov word [es:di], ax

    mov cx, 11
L2:
    add di, 146
    mov al, [smiley]
    mov ah, 0x01
    mov word [es:di], ax
    loop L2

    mov cx, 5
    mov di, 640
mov si,2
L3:
    mov dx, 0
mov bx,0
L4:
    mov al, [message + bx]
    mov ah, 0x01
    mov word [es:di], ax
    add di, 2
    add dx, 1
    add bx, 1
    cmp dx, cx
    jne L4
    add di, 150
add di,si
add si,2
jle L4

    loop L3
ret


exit:
    mov ax, 0x4C00
    int 0x21