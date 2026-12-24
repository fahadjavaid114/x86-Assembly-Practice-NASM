    org 0x100
    jmp start
    arr: dw 19, 29, 25, 4
    arrnew: dd 0                 
    bitcheck: dw 216              

start:
    mov cx, [bitcheck]
    shr cx,6
    jnc sort
    call multiply_first_last
    jmp done

multiply_first_last:
    push word [arr]       
    push word [arr + 6]   

    call multiply

    pop dx                
    pop ax
    mov [arrnew], eax      
    ret

multiply:
    push bp
    mov bp, sp

    mov ax, [bp + 4]       
    mov dx, [bp + 6]       

    imul dx                

    push dx
    push ax
    pop bp
    ret 4                  

sort_descending:
    push bp                    
    mov bp, sp                 
    sub sp, 4                  

    mov cx, 3                  

outer_loop:
    mov bx, 0                  

inner_loop:
    mov ax, [arr + bx]         
    push ax                    

    mov ax, [arr + bx + 2]     
    cmp [bp-2], ax             
    jae no_swap                

    mov dx, [arr + bx + 2]     
    push dx                    

    mov ax, [bp-2]            
    mov [arr + bx + 2], ax    
    pop dx                     
    mov [arr + bx], dx         

no_swap:
    add bx, 2                  
    cmp bx, 6                  
    jl inner_loop              

    dec cx                     
    jnz outer_loop             

    add sp, 4                  
    pop bp                     
    ret                        

sort:
    call sort_descending
    mov dx,0

done:
    mov ax, 0x4c00             
    int 0x21
