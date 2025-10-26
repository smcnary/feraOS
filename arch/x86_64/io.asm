; arch/x86_64/io.asm
; I/O port operations for x86_64

section .text

; void outb(u16 port, u8 value)
global outb
outb:
    mov dx, di      ; port
    mov al, si      ; value
    out dx, al
    ret

; u8 inb(u16 port)
global inb
inb:
    mov dx, di      ; port
    in al, dx
    ret

; void outw(u16 port, u16 value)
global outw
outw:
    mov dx, di      ; port
    mov ax, si      ; value
    out dx, ax
    ret

; u16 inw(u16 port)
global inw
inw:
    mov dx, di      ; port
    in ax, dx
    ret

; void outl(u16 port, u32 value)
global outl
outl:
    mov dx, di      ; port
    mov eax, esi    ; value
    out dx, eax
    ret

; u32 inl(u16 port)
global inl
inl:
    mov dx, di      ; port
    in eax, dx
    ret

