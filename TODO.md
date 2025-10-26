# FeraOS TODO List

This document tracks the development tasks for FeraOS.

## Milestone 0: Bootstrap (Weeks 1-3) ✓

- [x] Project structure and documentation
- [x] Basic bootloader (Multiboot2)
- [x] Kernel entry point
- [x] VGA text mode console
- [ ] Serial output driver
- [ ] Boot message and kernel banner

## Milestone 1: Memory Core (Weeks 4-6)

### Physical Memory Manager
- [x] PMM structure and initialization
- [ ] Parse multiboot memory map
- [ ] Bitmap allocator implementation
- [ ] Page allocation/deallocation
- [ ] Memory statistics

### Virtual Memory Manager
- [ ] Page table structure
- [ ] Identity mapping for kernel
- [ ] Higher half kernel mapping
- [ ] vmm_map/vmm_unmap implementation
- [ ] Page fault handler
- [ ] Kernel heap allocator (bump allocator → buddy/slab)

## Milestone 2: Scheduler (Weeks 7-9)

### Task Management
- [ ] Task structure and TCB
- [ ] Task creation and initialization
- [ ] Stack allocation per task
- [ ] Task state management

### Context Switching
- [ ] Save/restore CPU context
- [ ] Assembly context switch routine
- [ ] Round-robin scheduler
- [ ] Cooperative yielding

### System Calls
- [ ] Syscall entry point (int 0x80 / syscall)
- [ ] Syscall table and dispatcher
- [ ] Basic syscalls: exit, yield, write, read
- [ ] User/kernel mode separation

## Milestone 3: Interrupts & Exceptions (Weeks 7-9)

### IDT Setup
- [x] IDT structure
- [ ] IDT initialization
- [ ] ISR stubs (assembly wrappers)
- [ ] Exception handlers (0-31)

### IRQ Handling
- [ ] PIC initialization and remapping
- [ ] IRQ handlers (32-47)
- [ ] Interrupt masking
- [ ] Timer interrupt (IRQ0)
- [ ] Keyboard interrupt (IRQ1)

### Exception Handling
- [ ] Page fault handler
- [ ] General protection fault
- [ ] Divide by zero
- [ ] Kernel panic with register dump

## Milestone 4: VFS + RAMFS (Weeks 10-12)

### VFS Layer
- [x] VFS structure
- [ ] File descriptor table
- [ ] Path resolution
- [ ] Open/read/write/close operations
- [ ] Mount point management

### RAMFS
- [ ] In-memory file nodes
- [ ] Directory structure
- [ ] File creation/deletion
- [ ] Read/write operations
- [ ] Initial file system (/dev, /tmp, /proc)

## Milestone 5: Device Drivers (Weeks 10-12)

### Console Driver
- [x] VGA text mode (80x25)
- [ ] Scrolling
- [ ] Color support
- [ ] Cursor management

### Timer Driver
- [x] PIT structure
- [ ] PIT initialization
- [ ] Timer interrupt handler
- [ ] System tick counter
- [ ] Sleep/delay functions

### Keyboard Driver
- [x] PS/2 keyboard structure
- [ ] Scancode handling
- [ ] Key buffer
- [ ] Keyboard interrupt handler
- [ ] Key mapping (scancode → ASCII)

### Serial Driver
- [ ] UART initialization
- [ ] Serial read/write
- [ ] Serial interrupt handler
- [ ] Debug output via COM1

## Milestone 6: User Mode (Weeks 13-16)

### ELF Loader
- [ ] ELF header parsing
- [ ] Program header loading
- [ ] Memory mapping for user space
- [ ] Entry point setup
- [ ] Stack initialization

### Minimal libc
- [x] String functions (strlen, strcmp, strcpy, etc.)
- [x] Memory functions (memset, memcpy, memcmp)
- [ ] printf/sprintf implementation
- [ ] Dynamic memory (malloc/free)
- [ ] System call wrappers

### Shell
- [x] Shell structure
- [ ] Command parsing
- [ ] Built-in commands (ls, echo, help, exit)
- [ ] User input handling
- [ ] Command execution

### Test Programs
- [ ] Hello world
- [ ] Process test
- [ ] File I/O test
- [ ] System call test

## Milestone 7: Debug & Docs (Weeks 17-20)

### Debugging
- [ ] GDB support
- [ ] Stack trace generation
- [ ] Memory dump utilities
- [ ] Logging system (TRACE, INFO, WARN, ERROR, PANIC)
- [ ] Assertion framework

### Documentation
- [x] README.md
- [x] FERA_OS_SPEC.md
- [x] BUILDING.md
- [x] CONTRIBUTING.md
- [ ] Architecture documentation
- [ ] API documentation
- [ ] Developer guide

## Milestone 8: Portability (Weeks 21-24)

### ARM64 (AArch64)
- [x] Boot entry point
- [ ] MMU setup
- [ ] GIC interrupt controller
- [ ] ARM Generic Timer
- [ ] UART driver (PL011)
- [ ] Testing on Raspberry Pi 4

### RISC-V 64
- [x] Boot entry point
- [ ] Sv39 paging
- [ ] PLIC interrupt controller
- [ ] Timer (SBI or CLINT)
- [ ] UART driver (16550)
- [ ] Testing on QEMU virt

## Future (Version 2)

### Advanced Features
- [ ] SMP support (multi-core)
- [ ] Preemptive scheduling
- [ ] Process priorities
- [ ] IPC (message queues, shared memory)
- [ ] Copy-on-write for fork()
- [ ] Disk-based file system (FAT32 or custom)
- [ ] Network stack (IPv4/UDP)
- [ ] Network driver (e1000e)
- [ ] GUI framework
- [ ] More user space programs

### Security
- [ ] Capabilities-based security
- [ ] Process sandboxing
- [ ] Access control lists
- [ ] Secure boot

### Optimization
- [ ] Slab allocator for kernel heap
- [ ] Page cache
- [ ] I/O scheduling
- [ ] Performance profiling

---

## Legend
- [x] Completed
- [ ] Not started
- [~] In progress
- [-] Blocked/Deferred

Last updated: 2025-10-26

