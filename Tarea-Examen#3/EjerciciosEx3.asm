%include "../LIB/pc_io.inc"

section .bss 

section .data 

section .text 
    global _NotBit32b

_NotBit32b: push ebx
mov ebx, [esp+8]    ;mueve lo que hay en la direccion esp+8 a ebx (el dato que ingreso)
mov ecx, [esp+12]    ;mueve lo que hay en la direccion esp+12 a ecx (el numero de bit a modificar)
mov edx, 1      ;pasamos el valor de 1 a edx
shl edx, ecx    ;agregamos 0 por la izquierda la candidad de veces que diga cl para poner el 1 en el bit que querramos
xor ebx,edx     ;invertimos edx con ebx para invertir solo el bit que queremos
mov eax,ebx 
pop ebx 
ret 

XchgBits: 




mov eax,1
int 0x80