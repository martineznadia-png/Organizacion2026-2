%include "../LIB/pc_io.inc"

section .bss 

section .data 

section .text 
    global _NotBit32b
    global _XchgBits
    global _str_cnt_chr
    global _isPrime
    global _shr_s

_NotBit32b: push ebx
mov ebx, [esp+8]    ;mueve lo que hay en la direccion esp+8 a ebx (el dato que ingreso)
mov ecx, [esp+12]    ;mueve lo que hay en la direccion esp+12 a ecx (el numero de bit a modificar)
mov edx, 1      ;pasamos el valor de 1 a edx
shl edx, ecx    ;agregamos 0 por la izquierda la candidad de veces que diga cl para poner el 1 en el bit que querramos
xor ebx,edx     ;invertimos edx con ebx para invertir solo el bit que queremos
mov eax,ebx 
pop ebx 
ret 

_XchgBits: push ebx     ;guardamos ebx en la pila para no modificar el valor original
mov eax, [esp+8]        ;guardamos el primer dato en eax
mov ecx, [esp+12]       ;guardamos el primer numero de bit en ecx
mov edx, [esp+16]       ;se guard el 2do numero de _NotBit32b
mov ebx, eax            ;guardamos el dato en ebx
shr ebx,cl              ;en cl se guarda el numero de bit que queremos asi que se meten 0's esa cantidad de veces para dejar el bit que queremos a la derecha 
and ebx,1               ;ahora cambiamos todos los bit MENOS el bit que queremos (el que quedo al ultimo a la derecha)
mov ecx,edx 
mov edx,eax 
shr edx,cl
and edx,1
push esi                ;como ya usamos los registros principales usamos ahora esi 
mov esi,1
shl esi,cl              ;en cl esta el valor del 2do dato asi que metemos esa cantidad de 0's para recorrer el numero 1 a la derecha (metiendo 0's por la izquierda)
not esi                 ;invierte todos los bits haciendo ina mascara de 1's y dejando el bit que queremos en 0 
and eax,esi             ;pone en 0 el bit que queremos y por la m ascara de 1's protege los demas bits dejandolos igual 
mov ecx,[esp+16]        ;volvemos a pasar el valor del primer dato a ecx
mov esi,1 
shl esi,cl 
not esi 
and eax,esi 
shl edx,cl              ;en edx se guarda el valor del bit que selecciono el primer dato, en cl se encuentra el numero de bit del primer dato asi que se mueve a la izquierda el bit de edx para posicionarlo donde corresponde 
or eax,edx              ;asiendo OR pasan todos los 1's dejando el resto de los bits iguales menos el que cambiamos 
mov ecx,[esp+20]        ;Como push esi movio esp 4 bytes, el segundo dato ahora esta en [esp+20]
shl ebx,cl 
or eax,ebx 
pop esi
pop ebx
ret

_str_cnt_chr:push ebx
mov esi, [esp+12]        ;se pasa una copia del tope de la direccion de la cadena
push esi
mov ebx, [esp+12]    ;se mueve una copia del dato que entro a ebx
mov edx, [esp+16]   ;se mueve una copia del la letra que entro a edx
mov ecx, 0
mov eax,0
repetir: mov bl, [esi+ecx]  ;se mueve una copia del primer caracter de la cadena a bx
cmp bl,0 
je finCadena
inc ecx
cmp bl, dl 
je sumar1 
jmp repetir
sumar1: inc eax
jmp repetir 
finCadena: pop esi
pop ebx
ret

_isPrime:push ebx
mov esi, [esp+8]
mov eax,esi
mov ebx,2 
div ebx 
cmp edx, 0 
je noPrimo 
mov ecx, eax 
mov ebx,3 
.repetir: mov eax,esi
xor edx,edx 
div ebx 
add ebx,2
cmp edx,0
je noPrimo
cmp ebx, ecx
jle .repetir
mov eax,1
jmp fin 
noPrimo: mov eax,0
fin: pop ebx
ret

_shr_s: mov eax,[esp+4]
sar eax,1 
ret


mov eax,1
int 0x80