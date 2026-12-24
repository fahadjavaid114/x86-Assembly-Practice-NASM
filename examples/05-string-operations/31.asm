org 0x100
jmp start

message db 'Hello, World!', 0
length db 0

calculateLength:
    push bp
    mov bp, sp
    push si
    mov si, [bp+4]
    xor cx, cx

countLoop:
    mov al, [si]
    cmp al, 0
    je doneCounting
    inc si
    inc cx
    jmp countLoop

doneCounting:
    mov [length], cl
    pop si
    pop bp
    ret 2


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
    mov ax, message
    push ax
    call calculateLength

    mov si, message
    mov cx, [length]

print_message:
    lodsb
    cmp al, 0
    je done_printing
    mov ah, 0x07
    stosw
    loop print_message

done_printing:
    ; No numeric digits are displayed
    ret

start:
    mov ax, message
    push ax
    call calculateLength
    call show
    mov ah, 4Ch
    int 21h
