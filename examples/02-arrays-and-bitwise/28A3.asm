org 0x100
jmp start
n: dw 39321
count: dw 0
info: db 0
warning: db 0
critical: db 0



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
    mov ax, 'I' | 0x0700   
    mov [es:di], ax
    add di, 2
    mov ax, 'n' | 0x0700
    mov [es:di], ax
    add di, 2
    mov ax, 'f' | 0x0700
    mov [es:di], ax
    add di, 2
    mov ax, 'o' | 0x0700
    mov [es:di], ax
    add di, 2
    mov ax, ':' | 0x0700
    mov [es:di], ax
    add di, 2
    mov ax, ' ' | 0x0700
    mov [es:di], ax
    add di, 2

    mov al, [info]
    add al, '0'           
    mov ah, 0x07
    mov [es:di], ax

    mov di, 160           
    mov ax, 'W' | 0x0700
    mov [es:di], ax
    add di, 2
    mov ax, 'a' | 0x0700
    mov [es:di], ax
    add di, 2
    mov ax, 'r' | 0x0700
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

    mov al, [warning]
    add al, '0'           
    mov ah, 0x07
    mov [es:di], ax

    mov di, 320          
    mov ax, 'C' | 0x0700
    mov [es:di], ax
    add di, 2
    mov ax, 'r' | 0x0700
    mov [es:di], ax
    add di, 2
    mov ax, 'i' | 0x0700
    mov [es:di], ax
    add di, 2
    mov ax, 't' | 0x0700
    mov [es:di], ax
    add di, 2
    mov ax, ':' | 0x0700
    mov [es:di], ax
    add di, 2
    mov ax, ' ' | 0x0700
    mov [es:di], ax
    add di, 2

    mov al, [critical]
    add al, '0'           
    mov ah, 0x07
    mov [es:di], ax

    ret



categorize_alerts:
mov ax,[n]
mov cl,16
l2:
cmp cl,8
jg i_alert
cmp cl,4
jg w_alert
cmp cl,0
jg c_alert

i_alert:
shr ax,1
jnc next
add byte[info],1
jmp next

w_alert:
shr ax,1
jnc next
add byte[warning],1
jmp next

c_alert:
shr ax,1
jnc next
add byte[critical],1
jmp next

next:
loop l2
ret



count_ones:
mov ax,[n]
mov cx,16
l1:
shr ax,1
jnc skip
add word[count],1
skip:
loop l1
ret



start:
call count_ones
call categorize_alerts
call show

mov ax,0x4c00
int 0x21