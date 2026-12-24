[org 0x0100]
jmp start


m1:dd 5,3,9,1
m2:db 4,2,8,6
swap: db 0
result: dd 0

start:
mov bx,0
mov byte[swap],0

sort:
mov eax,[m1+bx]
cmp eax,[m1+bx+4]
jbe skip
mov edx,[m1+bx+4]
mov [m1+bx+4],eax
mov [m1+bx],edx
mov byte[swap],1

skip:
add bx,4
cmp bx,12
jne sort

cmp byte[swap],1
je start


start2:
mov bx,0
mov byte[swap],0

sort2:
mov al,[m2+bx]
cmp al,[m2+bx+1]
jbe skip2
mov dl,[m2+bx+1]
mov [m2+bx+1],al
mov [m2+bx],dl
mov byte[swap],1

skip2:
add bx,1
cmp bx,3
jne  sort2
cmp byte[swap],1
je start2


mov eax,1
mov edx,[m1+12]
mul edx
mov dl,[m2]
mul dl

mov [result],eax


mov ax,0x4c00
int 0x21 
