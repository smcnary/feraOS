/* boot/linker.ld
 * Linker script for FeraOS kernel
 */

ENTRY(_start)

SECTIONS
{
    /* Kernel starts at 1MB */
    . = 1M;
    
    kernel_start = .;
    
    /* Multiboot header */
    .multiboot : ALIGN(4K)
    {
        *(.multiboot)
    }
    
    /* Text section */
    .text : ALIGN(4K)
    {
        *(.text*)
    }
    
    /* Read-only data */
    .rodata : ALIGN(4K)
    {
        *(.rodata*)
    }
    
    /* Initialized data */
    .data : ALIGN(4K)
    {
        *(.data*)
    }
    
    /* Uninitialized data */
    .bss : ALIGN(4K)
    {
        *(COMMON)
        *(.bss*)
    }
    
    kernel_end = .;
}

