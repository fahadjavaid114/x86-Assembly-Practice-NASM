;Mid-1 question

org 0x100
jmp start
Income_data: dw 100,10,9,50,49,55,90,60,34,-50,34,-50,-50,300,139
Vulnerable_families: dw 0,0,0,0,0
Taxable_families: dw 0,0,0,0,0
swap: dw 0

start:
mov bx,0
mov word[swap],0
l1:
mov ax,[Income_data+bx]
cmp ax,[Income_data+bx+2]
jle noswap
mov dx,[Income_data+bx+2]
mov [Income_data+bx+2],ax
mov [Income_data+bx],dx
mov word[swap],1
noswap:
add bx,2
cmp bx,28
jne l1
cmp word[swap],1
je start

mov bx,0
l2:
mov ax,[Income_data+bx]
mov [Vulnerable_families+bx],ax
add bx,2
cmp bx,10
jne l2

mov bx,0
l3:
mov ax,[Income_data+bx+20]
mov [Taxable_families+bx],ax
add bx,2
cmp bx,10
jne l3

mov bx,0
l4:
mov ax,[Taxable_families+bx]
sub ax,30
mov [Taxable_families+bx],ax
mov ax,[Vulnerable_families+bx]
add ax,30
mov [Vulnerable_families+bx],ax
add bx,2
cmp bx,10
jne l4

mov ax,0x4c00
int 0x21
