# FeraOS Architecture Guide

This document provides an architectural overview of FeraOS internals.

## System Architecture

### Layer Model

```
┌─────────────────────────────────────────┐
│        User Space Programs              │
│    (shell, apps, utilities)             │
├─────────────────────────────────────────┤
│          System Services                │
│  (VFS, drivers, IPC, networking)        │
├─────────────────────────────────────────┤
│          Kernel Core                    │
│  (scheduler, memory, syscalls, IRQs)    │
├─────────────────────────────────────────┤
│   Hardware Abstraction Layer (HAL)      │
│  (bootloader, arch-specific code)       │
├─────────────────────────────────────────┤
│           Hardware                      │
│  (CPU, MMU, memory, devices)            │
└─────────────────────────────────────────┘
```

## Boot Sequence

### 1. Firmware/Bootloader Stage
- **x86_64**: BIOS → GRUB2 (Multiboot2)
- **AArch64**: UEFI → Kernel stub
- **RISC-V**: OpenSBI → Kernel

### 2. Boot Entry (`boot/boot.asm`)
```
_start:
  ├─ Set up stack
  ├─ Save multiboot info
  └─ Call kmain()
```

### 3. Kernel Initialization (`kernel/main.fera`)
```
kmain():
  ├─ console_init()      # VGA text mode
  ├─ mm_init()           # Memory management
  │   ├─ pmm_init()      # Physical memory
  │   └─ vmm_init()      # Virtual memory
  ├─ sched_init()        # Scheduler
  ├─ vfs_init()          # File system
  └─ idle_loop()         # Main loop
```

## Memory Management

### Physical Memory Manager (PMM)

**Location**: `kernel/mm/pmm.fera`

```
Memory Map (from bootloader)
    ↓
Bitmap Allocator
    ↓
Page Allocation (4KB pages)
```

**Functions**:
- `pmm_init()` - Parse memory map, initialize bitmap
- `pmm_alloc_page()` - Allocate a physical page
- `pmm_free_page()` - Free a physical page

### Virtual Memory Manager (VMM)

**Location**: `kernel/mm/vmm.fera`

```
Virtual Address Space:
0x0000000000000000 - User space start
0x00007FFFFFFFFFFF - User space end
0xFFFF800000000000 - Kernel space start
0xFFFFFFFFFFFFFFFF - Kernel space end
```

**Page Table Structure** (x86_64):
```
PML4 → PDPT → PD → PT → Physical Page
```

**Functions**:
- `vmm_init()` - Set up page tables
- `vmm_map()` - Map virtual → physical
- `vmm_unmap()` - Unmap virtual address
- `kheap_alloc()` - Kernel heap allocation

## Process Management

### Task Structure

```fera
struct task {
    u32 pid;           // Process ID
    u32 state;         // RUNNING, READY, BLOCKED, TERMINATED
    u64 stack_ptr;     // Stack pointer
    u64 entry_point;   // Program entry
    struct task* next; // Next task in queue
};
```

### Scheduler (v1: Cooperative)

**Location**: `kernel/sched/sched.fera`

```
Round-Robin Queue:
[Task 1] → [Task 2] → [Task 3] → [Task 1] ...
```

**Context Switch**:
1. Save current task state
2. Select next task (round-robin)
3. Restore next task state
4. Jump to task

### Scheduler (v2: Preemptive)

Uses timer interrupts for preemption:
```
Timer IRQ → scheduler_tick() → context_switch()
```

## Interrupt Handling

### Interrupt Descriptor Table (IDT)

**Location**: `arch/x86_64/idt.asm`

```
IDT Entry:
  [0-31]   CPU Exceptions
  [32-47]  IRQ (PIC/APIC)
  [48-255] Software interrupts
```

### Interrupt Flow

```
Hardware IRQ
    ↓
CPU → IDT Entry
    ↓
ISR Stub (asm)
    ↓
IRQ Handler (fera)
    ↓
EOI (End of Interrupt)
```

**Example** (Timer):
```
PIT → IRQ0 → idt[32] → pit_handler() → system_ticks++
```

## System Calls

### System Call Interface

**Location**: `kernel/syscall/syscall.fera`

### x86_64 Syscall Mechanism
```
User: int 0x80
    ↓
IDT[128] → syscall_handler()
    ↓
Dispatch by syscall number
    ↓
Execute syscall
    ↓
Return to user
```

### Syscall Table
| Number | Name | Description |
|--------|------|-------------|
| 0 | sys_exit | Terminate process |
| 1 | sys_write | Write to file descriptor |
| 2 | sys_read | Read from file descriptor |
| 3 | sys_time | Get system time |
| 4 | sys_yield | Yield CPU |
| 5 | sys_fork | Clone process (v2) |

### Calling Convention (x86_64)
- `rax` - Syscall number
- `rdi` - arg1
- `rsi` - arg2
- `rdx` - arg3
- Return value in `rax`

## File System

### Virtual File System (VFS)

**Location**: `fs/vfs/vfs.fera`

```
VFS Layer (unified interface)
    ↓
┌─────────┬─────────┬─────────┐
│ RAMFS   │ FAT32   │ Proc    │
└─────────┴─────────┴─────────┘
```

### VFS Operations
```fera
vfs_open()  → Open file, return fd
vfs_read()  → Read from fd
vfs_write() → Write to fd
vfs_close() → Close fd
```

### RAMFS Structure

**Location**: `fs/ramfs/ramfs.fera`

```
In-Memory File Tree:
/
├── dev/     (devices)
├── tmp/     (temporary)
├── proc/    (process info)
└── bin/     (programs)
```

## Device Drivers

### Driver Model

Each driver implements:
```fera
driver_init()    // Initialize hardware
driver_read()    // Read from device
driver_write()   // Write to device
driver_ioctl()   // Device-specific control
```

### Console Driver (VGA)

**Location**: `kernel/console.fera`

- VGA buffer at `0xB8000`
- 80x25 text mode
- 16 colors (4-bit)
- Character format: `[color:8][char:8]`

### Timer Driver (PIT)

**Location**: `drivers/timer/pit.fera`

- Programmable Interval Timer
- Default: 1000 Hz (1ms tick)
- IRQ0 interrupt
- System tick counter

### Keyboard Driver (PS/2)

**Location**: `drivers/keyboard/ps2.fera`

- PS/2 keyboard controller
- Scancode Set 1
- IRQ1 interrupt
- Circular key buffer

## Architecture Support

### x86_64

**Files**: `arch/x86_64/`

- **boot.asm** - Boot entry
- **io.asm** - I/O port operations
- **gdt.asm** - Global Descriptor Table
- **idt.asm** - Interrupt Descriptor Table

**Key Features**:
- 4-level paging (PML4)
- Ring 0 (kernel) / Ring 3 (user)
- Multiboot2 boot protocol

### AArch64

**Files**: `arch/aarch64/`

- **boot.S** - Boot entry
- Memory management via MMU
- GIC interrupt controller
- UEFI boot

### RISC-V 64

**Files**: `arch/riscv64/`

- **boot.S** - Boot entry
- Sv39 paging
- PLIC interrupt controller
- SBI interface

## Build System

### Build Process

```
Source Files (.fera, .asm)
    ↓
Compilation
    ↓
Object Files (.o)
    ↓
Linking (linker.ld)
    ↓
Kernel ELF (feraos.elf)
    ↓
ISO Image (feraos.iso)
```

### Makefile Targets

- `make` - Build kernel ELF
- `make iso` - Build bootable ISO
- `make run` - Run in QEMU
- `make debug` - Run with GDB
- `make clean` - Clean build

## Memory Map (x86_64)

```
0x0000000000000000  ┌─────────────────┐
                    │   User Space    │
0x00007FFFFFFFFFFF  ├─────────────────┤
                    │   (Unmapped)    │
0xFFFF800000000000  ├─────────────────┤
                    │  Kernel Heap    │
                    ├─────────────────┤
                    │  Kernel Code    │
0x0000000000100000  │  (starts at 1M) │
                    ├─────────────────┤
                    │  Kernel Stack   │
                    ├─────────────────┤
                    │   Page Tables   │
                    └─────────────────┘
```

## Control Flow

### Kernel Mode
```
kmain() → subsystem_init() → idle_loop()
   ↑                              ↓
   └──────── IRQ Handler ←────────┘
```

### User Mode (Future)
```
User Process → Syscall → Kernel → Return to User
              ↑                ↓
              └── IRQ Handler ─┘
```

## Data Structures

### Key Structures

```fera
// Task Control Block
struct task {
    u32 pid;
    u32 state;
    u64 stack_ptr;
    u64 entry_point;
    struct task* next;
};

// File Descriptor
struct file_descriptor {
    u32 fd;
    void* node;
    u32 offset;
    u32 flags;
};

// File Node
struct file_node {
    char name[256];
    u32 inode;
    u32 size;
    u32 flags;
    void* data;
};
```

## Debugging

### Serial Output
- COM1 port (0x3F8)
- 115200 baud
- Kernel debug messages

### QEMU + GDB
```bash
# Terminal 1
make debug

# Terminal 2
gdb build/feraos.elf
(gdb) target remote localhost:1234
(gdb) break kmain
(gdb) continue
```

### Panic Handler
On fatal error:
1. Dump CPU registers
2. Print stack trace
3. Print error message
4. Halt system

## Security Model

### Privilege Levels
- **Ring 0**: Kernel mode (full access)
- **Ring 3**: User mode (restricted)

### Memory Protection
- Separate address spaces per process
- NX (No Execute) bit on data pages
- Read-only kernel code sections

### System Call Validation
- Check pointer validity
- Validate buffer lengths
- Check file descriptor bounds

## Performance Considerations

### Current Design
- Simple bitmap allocator (fast for small allocations)
- Round-robin scheduler (fair but not optimal)
- Bump heap allocator (fast but no free)

### Future Optimizations
- Slab allocator for kernel objects
- Priority-based scheduling
- Buddy allocator for heap
- Page cache for file I/O

---

For more details, see [FERA_OS_SPEC.md](FERA_OS_SPEC.md).

