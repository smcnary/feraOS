// arch/aarch64/boot.S
// ARM64 boot entry point

.section .text.boot
.global _start

_start:
    // Set up stack pointer
    ldr x0, =stack_top
    mov sp, x0
    
    // Clear BSS
    ldr x0, =__bss_start
    ldr x1, =__bss_end
    sub x1, x1, x0
    bl memzero
    
    // Jump to kernel main
    bl kmain
    
    // Hang if kernel returns
hang:
    wfe
    b hang

// memzero(void* dest, size_t len)
memzero:
    str xzr, [x0], #8
    subs x1, x1, #8
    b.gt memzero
    ret

.section .bss
.align 16
stack_bottom:
    .skip 16384
stack_top:

