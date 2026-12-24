org 0x0100
mov ax, 0xb800 
mov es, ax                
mov di, 0                 

nextchar: 
mov word [es:di], 0x0761    
add di, 2                   
cmp di, 1000                
jne nextchar 

nextchar2: 
mov word [es:di], 0662h    
add di, 2                   
cmp di, 2000                
jne nextchar2 

nextchar3: 
mov word [es:di], 0521h   
add di, 2                   
cmp di, 3000                
jne nextchar3 

nextchar4: 
mov word [es:di], 0x0422    
add di, 2                   
cmp di, 4000                
jne nextchar4 

mov ax, 0x4c00
int 0x21