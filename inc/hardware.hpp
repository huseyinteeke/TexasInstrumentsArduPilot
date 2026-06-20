#include <stdint.h>



#define AHB_GPIOA_BASEADDR 0x40058000
#define AHB_GPIOB_BASEADDR 0x40059000
#define AHB_GPIOC_BASEADDR 0x4005A000
#define AHB_GPIOD_BASEADDR 0x4005B000
#define AHB_GPIOE_BASEADDR 0x4005C000
#define AHB_GPIOF_BASEADDR 0x4005D000




#define APB_GPIOA_BASEADDR 0x40004000
#define APB_GPIOB_BASEADDR 0x40005000
#define APB_GPIOC_BASEADDR 0x40006000
#define APB_GPIOD_BASEADDR 0x40007000
#define APB_GPIOE_BASEADDR 0x40024000
#define APB_GPIOF_BASEADDR 0x40025000




typedef struct {
    volatile uint32_t DATA[256];
    volatile uint32_t DIR;
    volatile uint32_t IS;
    volatile uint32_t IBE;
    volatile uint32_t IEV;
    volatile uint32_t IM;
    volatile uint32_t RIS;
    volatile uint32_t MIS;
    volatile uint32_t AFSEL;
    volatile uint32_t DR2R;
    volatile uint32_t DR4R;
    volatile uint32_t DR8R;
    volatile uint32_t ODR;
    volatile uint32_t PUR;
    volatile uint32_t PDR;
    volatile uint32_t SLR;
    volatile uint32_t DEN;
    volatile uint32_t LOCK;
    volatile uint32_t CR;
    volatile uint32_t AMSEL;
    volatile uint32_t PCTL;
    volatile uint32_t ADCCTL;
    volatile uint32_t DMACTL;
    volatile uint32_t PeriphID4;
    volatile uint32_t PeriphID5;
    volatile uint32_t PeriphID6;
    volatile uint32_t PeriphID7;
    volatile uint32_t PeriphID0;
    volatile uint32_t PeriphID1;
    volatile uint32_t PeriphID2;
    volatile uint32_t PeriphID3;
    volatile uint32_t CellID0;
    volatile uint32_t CellID1;
    volatile uint32_t CellID2;
    volatile uint32_t CellID3;
} GPIO_RegDef_t;