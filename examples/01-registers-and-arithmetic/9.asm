org 0x100
result: dw 0         

mov ax, 1            
mov cx, 5           

l1:
mul cx               
dec cx               
jnz l1               

mov [result], ax 

mov ax, 0x4c00       
int 0x21             
