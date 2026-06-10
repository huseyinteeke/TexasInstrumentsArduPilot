/* tm4c123g.ld */

MEMORY
{
    FLASH (rx) : ORIGIN = 0x00000000 , LENGTH = 256K
    SRAM (rwx) : ORIGIN = 0x20000000 , LENGTH = 32K 
}

_estack = ORIGIN(SRAM) + LENGTH(SRAM); /* Stack Start Address */

SECTIONS
{
    /* Flash section (For code) */
    .text :
    {
        . = ALIGN(4);
        KEEP(*(.isr_vector))  /* Vector table */
        *(.text*)             /* C/C++ and ASM code */
        *(.rodata*)           /* Read-only data (constants, strings) */
        
        KEEP(*(.init))
        KEEP(*(.fini))
        
        . = ALIGN(4);
        _etext = .;           /* Define a global symbol at the end of code/flash data */
    } > FLASH

    .init_array :
    {
        . = ALIGN(4);
        __init_array_start = .;
        KEEP (*(SORT(.init_array.*)))
        KEEP (*(.init_array))
        __init_array_end = .;
    } > FLASH


    .data : AT(_etext)      /* Assigned globals */
    {
        . = ALIGN(4);
        _sdata = .; 
        *(.data*)
        . = ALIGN(4);
        _edata = .;
    } > SRAM

    .bss :                  /* Unassigned globals */
    {
        . = ALIGN(4);
        _sbss = .;
        __bss_start__ = _sbss;
        *(.bss*)
        *(COMMON)
        . = ALIGN(4);
        _ebss = .;
        __bss_end__ = _ebss;
    } > SRAM

    PROVIDE(end = .);
    PROVIDE(_end = .);
}