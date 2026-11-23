#include <stdio.h>
#include <stdint.h>     //necesario para uint32_t 

//prototipos
extern uint32_t NotBit32b (uint32_t dato, uint8_t numbit);

int main(){

    //variables
    uint32_t dato = 0x00123456;
    uint8_t numBit = 0x06;
    uint32_t resultado = NotBit32b(dato,numBit);
    printf("El numero resultante al invertir el bit %x es: %x", numBit, resultado);

return 0;
}
