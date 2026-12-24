org 0x100
jmp start

string1 db 'a', 0
string2 db 'b', 0
result  db 0         

compareStrings:
    push bp
    mov bp, sp
    push si
    push di

    les di, [bp+4]    
    lds si, [bp+6]     

compareLoop:
    mov al, [es:di]
    mov dl, [ds:si]

    cmp al, dl         
    jne not_equal
    cmp al, 0          
    je equal           
    inc di
    inc si
    jmp compareLoop

not_equal:
    jl less_than       
    mov byte [result], 1 
    jmp end_compare

less_than:
    mov byte [result], -1 
    jmp end_compare

equal:
    mov byte [result], 0  

end_compare:
    pop di
    pop si
    pop bp
    ret 4                

start:
    mov ax, string1
    push ax
    mov ax, string2
    push ax
    call compareStrings

    mov ah, 4ch
    int 21h
