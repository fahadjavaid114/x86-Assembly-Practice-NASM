org 0x100
even: db 0
odd: db 0

mov ah,1h
int 0x21

shr al,1
jnc evenchk
mov byte[odd],1
jmp exit

evenchk:
mov byte[even],1

exit:
mov ax,0x4c00
int 0x21