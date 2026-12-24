    org 0x100                                             
    jmp start
    array: dw 5, 4, -8, 7, 9, 14, -2, 12, 12, -1  
    min: dw 0                                     
    max: dw 0                                      

start:
    mov bx, array   
    mov ax, [bx]    
    mov [min], ax
    mov [max], ax
    mov cx, 10   
    add bx,2     
check_min:
    mov ax, [bx]       
    cmp ax, [min] 
    jg check_max       
    mov [min], ax
check_max:
    cmp ax, [max] 
    jl next_element    
    mov [max], ax
next_element:
    add bx,2
    dec cx
    jnz check_min

    mov ax, 0x4c00      
    int 0x21            
