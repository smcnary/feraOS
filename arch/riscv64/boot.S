// arch/riscv64/boot.S
// RISC-V 64-bit boot entry point

.section .text.boot
.global _start

_start:
    // Set up stack pointer
    la sp, stack_top
    
    // Clear BSS
    la a0, __bss_start
    la a1, __bss_end
    sub a1, a1, a0
    call memzero
    
    // Jump to kernel main
    call kmain
    
    // Hang if kernel returns
hang:
    wfi
    j hang

// memzero(void* dest, size_t len)
memzero:
    sd zero, 0(a0)
    addi a0, a0, 8
    addi a1, a1, -8
    bgtz a1, memzero
    ret

.section .bss
.align 16
stack_bottom:
    .skip 16384
stack_top:

