#include <stdio.h>
#include <stdint.h>     //necesario para uint32_t 

//prototipos
extern uint32_t NotBit32b (uint32_t dato, uint8_t numbit);
extern int str_cnt_chr(char* str, char letra);

int main(){

    //funcion 1
    uint32_t dato = 0x00123456;
    uint8_t numBit = 0x06;
    uint32_t resultado = NotBit32b(dato,numBit);
    printf("El numero resultante al invertir el bit %x es: %x", numBit, resultado);

    //funcion 2
    char str[]= "Hola mundo";
    char letra = "o";
    int total = str_cnt_chr(str, letra);
    printf("El total de veces que aparece la letra %d en la cadena %s es: $d", letra, str, total);

return 0;
}
