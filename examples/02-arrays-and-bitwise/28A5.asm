org 0x100
jmp start
arr: db 7,6,5,1,3,4,2
size: dw 7
swap: db 0
min: db 0
max: db 0
median: db 0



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
    mov ax, 'n' | 0x0700
    mov [es:di], ax
    add di, 2
    mov ax, ':' | 0x0700
    mov [es:di], ax
    add di, 2
    mov ax, ' ' | 0x0700
    mov [es:di], ax
    add di, 2

    mov al, [min]
    add al, '0'           
    mov ah, 0x07
    mov [es:di], ax

    mov di, 160           
    mov ax, 'M' | 0x0700
    mov [es:di], ax
    add di, 2
    mov ax, 'a' | 0x0700
    mov [es:di], ax
    add di, 2
    mov ax, 'x' | 0x0700
    mov [es:di], ax
    add di, 2
    mov ax, ':' | 0x0700
    mov [es:di], ax
    add di, 2
    mov ax, ' ' | 0x0700
    mov [es:di], ax
    add di, 2

    mov al, [max]
    add al, '0'           
    mov ah, 0x07
    mov [es:di], ax

    mov di, 320          
    mov ax, 'M' | 0x0700
    mov [es:di], ax
    add di, 2
    mov ax, 'e' | 0x0700
    mov [es:di], ax
    add di, 2
    mov ax, 'd' | 0x0700
    mov [es:di], ax
    add di, 2
    mov ax, 'i' | 0x0700
    mov [es:di], ax
    add di, 2
    mov ax, 'a' | 0x0700
    mov [es:di], ax
    add di, 2
    mov ax, 'n' | 0x0700
    mov [es:di], ax
    add di, 2
    mov ax, ':' | 0x0700
    mov [es:di], ax
    add di, 2
    mov ax, ' ' | 0x0700
    mov [es:di], ax
    add di, 2

    mov al, [median]
    add al, '0'           
    mov ah, 0x07
    mov [es:di], ax

    ret



sortAscending:
push bp
mov bp,sp
push si
push dx
push bx
mov si,[bp+6]
mov dx,[bp+4]
dec dx

outer:
mov bx,0
mov byte[swap],0

l1:
mov al,[si+bx]
cmp al,[si+bx+1]
jle noswap
xchg al,[si+bx+1]
mov [si+bx],al
mov byte[swap],1
noswap:
add bx,1
cmp bx,dx
jl l1

cmp byte[swap],1
je outer

pop bx
pop dx
pop si
pop bp
ret 4



findMedian:
push bp
mov bp,sp
push bx
push si
mov si,[bp+6]
mov bx,[bp+4]
dec bx
shr bx,1
jnc odd
mov cl,[si+bx]
add cl,[si+bx+1]
shr cl,1
mov [median],cl
jmp exit
odd:
mov cl,[si+bx]
mov [median],cl

exit:
pop si
pop bx
pop bp
ret 4



statsOfArray:
push bp
mov bp,sp
push si

mov si,[bp+6]
push si
push word[bp+4]
call sortAscending

mov si,[bp+6]
push si
push word[bp+4]
call findMedian

mov si,[bp+6]
mov bx,[bp+4]
dec bx
mov al,[si]
mov bl,[si+bx]
mov cl,[median]

pop si
pop bp
ret 4



start:
mov si,arr
push si
push word[size]
call statsOfArray
mov [min],al
mov [max],bl
call show

mov ax,0x4c00
int 0x21