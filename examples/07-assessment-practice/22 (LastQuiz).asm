[org 0x0100]
jmp start
smile: db 0x01
smile_color: db 0x07


clrscr:
    push es
    push ax
    push di
    mov ax, 0xb800
    mov es, ax
    mov di, 0
nextloc:
    mov word [es:di], 0x0720
    add di, 2
    cmp di, 4000
    jne nextloc

    pop di
    pop ax
    pop es
    ret


draw_triangle:
mov cx,24
mov di,162
mov si,316
mov dx,8
jmp next

first_row:
    mov al, [smile]
    mov ah, smile_color
    
    mov [es:di], ax
add di,4
cmp di,316
jl first_row
mov cx,24
mov di,162
jmp l1

next:
    mov ax, 0xb800
    mov es, ax

    mov al, [smile]
    mov ah, smile_color
    
    mov [es:di], ax
    cmp di,162
je first_row
l1:
    add di,164

    mov [es:si], ax
    add si,156

cmp di,si
jge exit

loop next
    ret


start:
    call clrscr
    call draw_triangle
exit:
    mov ax, 0x4c00
    int 0x21