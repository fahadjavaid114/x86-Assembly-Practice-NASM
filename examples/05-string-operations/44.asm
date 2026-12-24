org 0x100
jmp start

str1: db 'My Name is Khan'
length: dw 15

fun:
    push bp
    mov bp, sp
    
    mov ax, 0xb800    
    mov es, ax
    mov di, 0      
    
    mov si, [bp+6]   
    mov cx, [bp+4]    
    add si, cx       
    dec si            
    mov ah, 0x07     
    
reverse_loop:
    std               
    lodsb            
    push si           
    cld               
    stosw             
    pop si             
    loop reverse_loop
    
    pop bp
    ret 4

start:
    mov ax, str1
    push ax
    push word[length]
    call fun
    
    mov ax, 0x4c00
    int 0x21