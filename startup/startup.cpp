#include <stdint.h>


extern uint32_t _etext;
extern uint32_t _sdata;
extern uint32_t _edata;
extern uint32_t _sbss;
extern uint32_t _ebss;
extern uint32_t _estack;

typedef void (*pFunc)(void);
extern pFunc __init_array_start[];
extern pFunc __init_array_end[];

extern int main(void);

extern "C" void Default_Handler(void) {
    while (1);
}
//This Reset handler is the one runs first on power
extern "C" void Reset_Handler(void);
extern "C" void NMI_Handler(void)          __attribute__ ((weak, alias("Default_Handler")));
extern "C" void HardFault_Handler(void)    __attribute__ ((weak, alias("Default_Handler")));
extern "C" void SVC_Handler(void)          __attribute__ ((weak, alias("Default_Handler")));
extern "C" void PendSV_Handler(void)       __attribute__ ((weak, alias("Default_Handler")));
extern "C" void SysTick_Handler(void)      __attribute__ ((weak, alias("Default_Handler")));



__attribute__ ((section(".isr_vector")))
pFunc g_pfnVectors[] = {
    (pFunc)(0x20008000),        // Top of Stack (32KB SRAM sonu)
    Reset_Handler,              // Reset Handler
    NMI_Handler,                // NMI Handler
    HardFault_Handler,          // Hard Fault Handler
    0, 0, 0, 0, 0, 0, 0,       
    SVC_Handler,                
    0, 0,
    PendSV_Handler,             
    SysTick_Handler,            
};




extern "C" void Reset_Handler(void) {
    uint32_t *pSrc = &_etext;
    uint32_t *pDest = &_sdata;
    while (pDest < &_edata) {
        *pDest++ = *pSrc++;
    }

    pDest = &_sbss;
    while (pDest < &_ebss) {
        *pDest++ = 0;
    }

    uint32_t count = __init_array_end - __init_array_start;
    for (uint32_t i = 0; i < count; i++) {
        __init_array_start[i]();
    }

    main();

    while (1);
}