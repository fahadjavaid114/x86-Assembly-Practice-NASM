org 0x100
jmp start

message: db '12345'   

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
    mov cx, 1          
    mov di, 16
    mov si,0          

l1:
    mov bx, 0          
    mov dx, 0  
    add si,4        

l2:
    add di, 4         
    mov ah, 0x07      
    mov al, [message + bx] 
    mov word [es:di], ax 

    add bx, 1         
    inc dx            
    cmp dx, cx         
    jl l2             

    add di, 158
    sub di,si       
    inc cx            
    cmp cx, 6         
    jb l1            

    ret



start:
    call clear         
    call draw          

    mov ax, 0x4c00     
    int 0x21
