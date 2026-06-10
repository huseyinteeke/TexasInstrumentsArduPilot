#include <stdint.h>


extern uint32_t _etext;
extern uint32_t _sdata;
extern uint32_t _edata;
extern uint32_t _sbss;
extern uint32_t _ebss;
extern uint32_t _estack;


extern int main(void);

//This Reset handler is the one runs first on power
void Reset_Handler(void) {
    uint32_t *src, *dest;

    /* Flah -> RAM*/
    src = &_etext;
    for (dest = &_sdata; dest < &_edata;) {
        *dest++ = *src++;
    }

    /* (.bss) -> ZERO  */
    for (dest = &_sbss; dest < &_ebss;) {
        *dest++ = 0;
    }

    main();
    
    while (1); 
}



//HardFault etc. will fall here
void Default_Handler(void) {
    while (1);
}


__attribute__((section(".isr_vector")))
const void * g_pfnVectors[] = {
    &_estack,
    (void *)Reset_Handler,
    (void *)Default_Handler,
    (void *)Default_Handler
};