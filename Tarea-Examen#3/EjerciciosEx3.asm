%include "../LIB/pc_io.inc"

section .bss 

section .data 

section .text 
    global _NotBit32b
    ;global _XchBits
    global _str_cnt_cht

_NotBit32b: push ebx
mov ebx, [esp+8]    ;mueve lo que hay en la direccion esp+8 a ebx (el dato que ingreso)
mov ecx, [esp+12]    ;mueve lo que hay en la direccion esp+12 a ecx (el numero de bit a modificar)
mov edx, 1      ;pasamos el valor de 1 a edx
shl edx, ecx    ;agregamos 0 por la izquierda la candidad de veces que diga cl para poner el 1 en el bit que querramos
xor ebx,edx     ;invertimos edx con ebx para invertir solo el bit que queremos
mov eax,ebx 
pop ebx 
ret 

;_XchgBits: push ebx     ;guardamos ebx en la pila para no modificar el valor original
;mov eax, [esp+8]        ;guardamos el primer dato en eax
;mov ecx, [esp+12]       ;guardamos el primer numero de bit en ecx
;mov edx, [esp+16]       ;se guard el 2do numero de _NotBit32b
;mov ebx, eax            ;guardamos el dato en ebx
;shr 
;ret

str_cnt_chr:push esi
mov ecx, 0
mov eax,0
mov esi, [esp+8]    ;guardamos la cadena en esi 
mov ebx, [esp+12]   ;guardamos la letra en ebx
repetir: inc ecx 
mov esi, [esi+ecx]  ;pasamos el elemento de la cadena que este en la posicion esi+ecx a esi
cmp esi, ebx        ;comparamos si el elemento de la cadena es igual a la letra 
je esIgual 
jmp verificarFin 
esIgual: inc eax 
verificarFin: cmp esi, 0 
je finCadena
jmp repetir
finCadena:pop esi
ret

mov eax,1
int 0x80