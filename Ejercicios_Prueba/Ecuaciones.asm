#include "../LIB/pc_io.inc"

section .text 
    global _start

_start: 
//ecuacion y=ax^2+8
call getche
mov ebx,eax     ;entra "a" y se mueve a ebx

mov eax,10 
call puts 

call getche 
mov ecx, eax    ;entra "x" y se mueve a edx 

mul ecx 
mov eax, ebx 
mul ecx 

add ecx, 8
mov eax,ecx 
call putchar 

mov eax,1 
int 0x80