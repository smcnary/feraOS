; arch/x86_64/idt.asm
; Interrupt Descriptor Table setup for x86_64

section .bss
align 16
idt_table:
    resb 256 * 16  ; 256 entries, 16 bytes each

section .data
align 8
idt_descriptor:
    dw 256 * 16 - 1     ; Size
    dq idt_table        ; Offset

section .text
global idt_load
global idt_set_gate

; Load IDT
idt_load:
    lidt [idt_descriptor]
    ret

; Set an IDT gate
; void idt_set_gate(u8 num, u64 base, u16 selector, u8 flags)
idt_set_gate:
    ; rdi = num, rsi = base, rdx = selector, rcx = flags
    push rbx
    
    ; Calculate entry address
    mov rax, rdi
    shl rax, 4              ; multiply by 16
    lea rbx, [idt_table]
    add rbx, rax
    
    ; Set offset low
    mov ax, si
    mov [rbx], ax
    
    ; Set selector
    mov ax, dx
    mov [rbx + 2], ax
    
    ; Set flags
    mov al, cl
    mov [rbx + 5], al
    
    ; Set offset middle
    shr rsi, 16
    mov ax, si
    mov [rbx + 6], ax
    
    ; Set offset high
    shr rsi, 16
    mov eax, esi
    mov [rbx + 8], eax
    
    pop rbx
    ret

