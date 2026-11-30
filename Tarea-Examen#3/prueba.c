#include <stdio.h>
#include <stdint.h>     //necesario para uint32_t 

//prototipos
extern uint32_t NotBit32b (uint32_t dato, uint8_t numbit);
extern uint32_t XchgBits(uint32_t dato, uint8_t numBit1, uint8_t numBit2);
extern int str_cnt_chr(char* str, char letra);
extern uint8_t isPrime(uint32_t dato);
extern int shr_s(int dato);

int main(){

    //funcion 1
    uint32_t dato = 0x00123456;
    uint8_t numBit = 0x01;
    uint32_t resultado = NotBit32b(dato,numBit);
    printf("\nEl numero resultante al invertir el bit %x es: %x", numBit, resultado);

    //funcion 2
    uint32_t x= 0x00123456;
    uint8_t numBit1 = 0x01;
    uint8_t numBit2 = 0x03;
    uint32_t x2 =XchgBits(x, numBit1, numBit2);
    printf("\nEl numero resultante al intercambiar los bits %x y %x es: %x", numBit1, numBit2, x2);

    //funcion 3
    char str[]= "Hola mundo";
    char letra = 'o';
    int total = str_cnt_chr(str, letra);
    printf("\nEl total de veces que aparece la letra %c en la cadena %s es: %d", letra, str, total);

    //funcion 4
    uint32_t num= 13;
    uint8_t resulPrimo = isPrime(num);
    printf("\nEl resultado es: %d 1 Es primo / 0 No es primo", resulPrimo);

    //funcion 5 
    int a = -126;
    int b= shr_s(a);
    printf("\nEl resultado del corrimiento a %d es: %d",a, b);

return 0;
}
