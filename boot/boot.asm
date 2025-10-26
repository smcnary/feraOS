; boot/boot.asm
; Multiboot2 compliant bootloader entry point for x86_64

section .multiboot
align 8
multiboot_header_start:
    dd 0xe85250d6                ; magic number
    dd 0                         ; architecture (0 = i386)
    dd multiboot_header_end - multiboot_header_start
    dd -(0xe85250d6 + (multiboot_header_end - multiboot_header_start))
    
    ; end tag
    dw 0
    dw 0
    dd 8
multiboot_header_end:

section .bss
align 16
stack_bottom:
    resb 16384                   ; 16 KB stack
stack_top:

section .text
global _start
extern kmain

_start:
    ; Set up stack
    mov esp, stack_top
    mov ebp, esp
    
    ; Save multiboot info
    push ebx                     ; multiboot info structure
    push eax                     ; multiboot magic number
    
    ; Call kernel main
    call kmain
    
    ; Halt if kernel returns
.hang:
    cli
    hlt
    jmp .hang

