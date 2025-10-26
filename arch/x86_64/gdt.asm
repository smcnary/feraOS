; arch/x86_64/gdt.asm
; Global Descriptor Table setup for x86_64

section .data
align 8

gdt_start:
    ; Null descriptor
    dq 0x0000000000000000

gdt_code:
    ; Code segment descriptor
    dq 0x00AF9A000000FFFF

gdt_data:
    ; Data segment descriptor
    dq 0x00AF92000000FFFF

gdt_end:

gdt_descriptor:
    dw gdt_end - gdt_start - 1  ; Size
    dq gdt_start                ; Offset

section .text
global gdt_load

gdt_load:
    lgdt [gdt_descriptor]
    
    ; Load data segments
    mov ax, 0x10
    mov ds, ax
    mov es, ax
    mov fs, ax
    mov gs, ax
    mov ss, ax
    
    ; Far jump to load code segment
    push 0x08
    lea rax, [rel .flush]
    push rax
    retfq

.flush:
    ret

