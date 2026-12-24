org 0x100
jmp start
arr: db 1,3,2,6,7,8,4,7
size: dw 8
swap: db 0
duplicate: db 0
missing: db 0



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

        mov di, 0             
        mov ax, 'M' | 0x0700   
        mov [es:di], ax
        add di, 2
        mov ax, 'i' | 0x0700
        mov [es:di], ax
        add di, 2
        mov ax, 's' | 0x0700
        mov [es:di], ax
        add di, 2
        mov ax, 's' | 0x0700
        mov [es:di], ax
        add di, 2
        mov ax, 'i' | 0x0700
        mov [es:di], ax
        add di, 2
        mov ax, 'n' | 0x0700
        mov [es:di], ax
        add di, 2
        mov ax, 'g' | 0x0700
        mov [es:di], ax
        add di, 2
        mov ax, ':' | 0x0700
        mov [es:di], ax
        add di, 2
        mov ax, ' ' | 0x0700
        mov [es:di], ax
        add di, 2

        mov al, [missing]
        add al, '0'           
        mov ah, 0x07
        mov [es:di], ax

        ret



sortAscending:
mov bx,0
mov byte[swap],0
mov dx,[size]
dec dx
l1:
mov al,[arr+bx]
cmp al,[arr+bx+1]
jle noswap
xchg al,[arr+bx+1]
mov [arr+bx],al
mov byte[swap],1
noswap:
add bx,1
cmp bx,dx
jl l1
cmp byte[swap],1
je sortAscending
ret


removeIt:
push bp
mov bp,sp
push bx
push ax
mov bx,[bp+4]
l3:
mov al,[arr+bx+1]
mov [arr+bx],al
add bx,1
cmp bx,dx
jl l3
mov byte[arr+bx],0
mov ax,[size]
dec ax
mov [size],ax
pop ax
pop bx
pop bp
ret 2


removeDuplicates:
mov bx,0
mov byte[duplicate],0
mov dx,[size]
dec dx
l2:
mov al,[arr+bx]
cmp al,[arr+bx+1]
jne skip
push bx
call removeIt
skip:
add bx,1
cmp bx,dx
jl l2
cmp byte[duplicate],1
je removeDuplicates
ret


findMissing:
    mov bx,0
    mov si,[size]
    dec si
    l4:
        mov al,[arr+bx]
        mov dl,[arr+bx+1]
        dec dl
        cmp al,dl
        je chknext
        mov [missing],dl
        jmp exit
    chknext:
        add bx,1
        cmp bx,si
    jl l4
    exit:
        ret


start:
call sortAscending
call removeDuplicates
call findMissing
call show

mov ax,0x4c00
int 21h