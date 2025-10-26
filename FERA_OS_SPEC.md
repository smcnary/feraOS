# FeraOS — A Modern, Lightweight Operating System Built in Fera

## 1) Vision & Goals
**Intent:**  
FeraOS is a lightweight, modular operating system written primarily in **Fera**, the low-level systems programming language designed for precision, speed, and control.  
It aims to demonstrate Fera's capabilities in **bare-metal environments**, serving both as a **research kernel** and a **reference implementation** for Fera's system-level libraries.

**Core Goals:**
- **Minimalist kernel:** small, understandable, hackable codebase.
- **High performance:** low interrupt latency, fast context switching, zero runtime overhead.
- **Memory safety levers:** optional debug-time bounds checks, static analysis, and sanitizers.
- **Portability:** target x86_64, aarch64, and riscv64.
- **Extensibility:** clean kernel interfaces for drivers and user space.

**Non-goals (v1):**
- Full POSIX compatibility.
- Advanced GUI stack.
- SMP scheduling (v2 target).

---

## 2) Architecture Overview
### 2.1 System Layers

```
+———————————————————––+
| User Space (apps, shell, libc)                              |
+———————————————————––+
| System Services (FS, drivers, IPC, networking)              |
+———————————————————––+
| Kernel (scheduler, VM, syscalls, interrupts, drivers)       |
+———————————————————––+
| Hardware Abstraction Layer (HAL, bootloader, arch modules)  |
+———————————————————––+
| Hardware (CPU, MMU, memory, devices)                        |
+———————————————————––+
```

### 2.2 Design Philosophy
- **Monolithic microcore hybrid:** simple kernel core with modular drivers and services in kernel space.
- **Statically linked kernel image:** for simplicity and performance.
- **Fera-first:** all core logic written in Fera, with C/asm shims for boot and architecture-specific code.

---

## 3) Kernel Subsystems

### 3.1 Boot Process
- **Bootloader:** multiboot2-compliant (GRUB2 for x86_64, UEFI stub for AArch64).
- **Stages:**
  1. Firmware/bootloader loads kernel ELF into memory.
  2. Fera runtime initializes (`_start`, `crt0`).
  3. Early memory map + stack setup.
  4. Initialize global descriptor tables (GDT/IDT), interrupt vectors.
  5. Setup paging (identity map kernel + map higher half).
  6. Jump to `kmain()`.

### 3.2 Memory Management
- **Physical Memory Manager (PMM):**
  - Bitmap-based allocator (`pmm_alloc_page`, `pmm_free_page`).
  - Detects memory from bootloader E820 map.
- **Virtual Memory Manager (VMM):**
  - 4-level paging (x86_64), Sv39 (RISC-V), 4KB page granularity.
  - Map/unmap functions: `vmm_map(vaddr, paddr, flags)`.
  - Kernel heap via `kheap_alloc`, `kheap_free` (buddy allocator or slab in v2).
- **Address Space Isolation (v2):**
  - Per-process page tables and copy-on-write support.

### 3.3 Scheduler
- **v1:** Cooperative, round-robin task switching.
- **v2:** Preemptive, tick-based (APIC timer / ARM GIC timer).
- **Tasks:** Each task has stack, registers, PID, state, and context block.
- **Syscalls:** yield(), sleep(), exit(), spawn().

### 3.4 Interrupts & Exceptions
- **IDT setup (x86_64):** 256 vectors with Fera handlers.
- **Interrupt descriptor wrappers:** written in inline asm; call Fera ISR stubs.
- **Error handling:** panic with register dump, stack trace, and message.
- **Programmable Interrupt Controller (PIC/APIC) support:**
  - Remap PIC.
  - Mask/unmask IRQ lines.

### 3.5 File System
- **v1:** Virtual file system (VFS) layer with simple RAMFS backend.
- **VFS API:**
  - `vfs_open(path)`, `vfs_read(fd, buf, len)`, `vfs_write(fd, buf, len)`, `vfs_close(fd)`.
- **Mount points:** `/dev`, `/tmp`, `/proc` (pseudo-filesystems).
- **v2:** Disk-based filesystem (FAT32 or FeraFS custom).

### 3.6 Device Drivers
- **Driver Model:** each driver = module exposing init(), read(), write(), ioctl().
- **Driver Types:**
  - Console (text output via VGA or serial)
  - Timer
  - Keyboard (PS/2)
  - Storage (RAM disk, AHCI later)
  - Network (loopback in v1, Intel e1000e in v2)
- **Driver Table:**
  ```c
  struct driver {
      const char* name;
      int (*init)();
      int (*read)(void*, size_t);
      int (*write)(const void*, size_t);
  };
  ```
- **Dynamic loading:** not supported in v1 (static linking only).

### 3.7 System Calls
- **Mechanism:** interrupt gate (int 0x80 / syscall / ecall).
- **Syscall Table Example:**

| ID | Name | Description |
|----|------|-------------|
| 0 | sys_exit | Terminate process |
| 1 | sys_write | Write to fd |
| 2 | sys_read | Read from fd |
| 3 | sys_time | Get system time |
| 4 | sys_yield | Yield CPU |
| 5 | sys_fork | Clone current process (v2) |

- **User/kernel mode:** separated by privilege rings (R0/R3 on x86_64).

### 3.8 IPC (v2)
- Message queues and shared memory via mapped pages.
- Named pipes `/ipc/<pid>/<pipe>` namespace.

---

## 4) Build & Toolchain

### 4.1 Toolchain Components
- **Compiler:** fera (LLVM backend)
- **Assembler:** nasm (x86_64), as (AArch64)
- **Linker:** lld or ld
- **Image builder:** fera-mkimage
- **Emulator target:** QEMU for testing

### 4.2 Build Targets

| Target | Architecture | Boot | Platform |
|--------|--------------|------|----------|
| feraos-x86_64 | x86_64 | Multiboot2 | QEMU, bare metal |
| feraos-aarch64 | ARM64 | UEFI | Raspberry Pi 4 |
| feraos-riscv64 | RISC-V | SBI | QEMU virt board |

### 4.3 Directory Structure

```
feraos/
├─ boot/          # bootloader and startup code
├─ kernel/        # core kernel (sched, mm, syscalls)
├─ drivers/       # device drivers
├─ fs/            # filesystems
├─ libc/          # minimal libc for user-space
├─ user/          # test apps and shell
├─ arch/          # arch-specific code (x86_64, arm64)
├─ include/       # public headers
└─ build/         # build artifacts
```

### 4.4 Example Build Command

```bash
fera build --target x86_64-feraos kernel/main.fera -o build/feraos.elf
grub-mkrescue -o build/feraos.iso build/
qemu-system-x86_64 -cdrom build/feraos.iso
```

---

## 5) Example Fera Kernel Code

```c
// kernel/main.fera
#include "console.h"
#include "mm.h"

export void kmain() {
    console_init();
    mm_init();
    console_write("Welcome to FeraOS!\n");
    while (1) {
        asm("hlt");
    }
}
```

```c
// kernel/mm.fera
#include "pmm.h"

static u8* kernel_heap = 0;

export void mm_init() {
    pmm_init();
    kernel_heap = vmm_map_heap(0xFFFF800000000000, 0x100000);
}
```

---

## 6) Debugging & Diagnostics
- **Serial output:** COM1 115200 baud.
- **Kernel panic handler:** dumps registers, stack trace, page faults.
- **fera debug CLI:** attach to QEMU via GDB stub.
- **Logging levels:** TRACE, INFO, WARN, ERROR, PANIC.

---

## 7) Security Model
- **Ring separation:** kernel (ring 0) vs user (ring 3).
- **Memory protection:** per-process page tables.
- **Syscall validation:** argument sanity checks.
- **Future:** capabilities-based security and sandboxing.

---

## 8) File System Example (RAMFS)

```c
struct file_node {
    char name[32];
    u8* data;
    size_t size;
    struct file_node* next;
};

export void ramfs_init() {
    // Create root directory
    fs_root = create_dir("/");
}
```

---

## 9) Networking (v2)
- **Network Stack:** minimal IPv4/UDP stack.
- **Driver:** e1000e PCI-based.
- **Sockets API:** socket(), bind(), sendto(), recvfrom().

---

## 10) User Space
- **ELF loader:** maps executable, sets up stack, jumps to entry point.
- **Minimal libc (feraclibc):**
  - printf, malloc, free, exit, write, read.
- **Shell (user/shell.fera):**

```bash
> ls
/bin /dev /proc /tmp
> echo "hello"
hello
```

---

## 11) Build & Release Milestones

| Milestone | Duration | Deliverables |
|-----------|----------|--------------|
| M0 — Bootstrap | Weeks 1–3 | Bootloader, kernel entry, console output |
| M1 — Memory Core | Weeks 4–6 | PMM, VMM, heap allocator |
| M2 — Scheduler | Weeks 7–9 | Task switching, syscalls |
| M3 — VFS + RAMFS | Weeks 10–12 | File I/O and mounts |
| M4 — User Mode | Weeks 13–16 | ELF loader, libc, shell |
| M5 — Debug & Docs | Weeks 17–20 | Serial logs, panic handler, docs |
| M6 — Portability | Weeks 21–24 | ARM64 and RISC-V ports |

---

## 12) Deliverables
- `feraos.elf` kernel image
- `feraclibc.a` and `libferacore.a`
- Bootable ISO/IMG
- Developer guide and architecture manual
- Example userland programs

---

## 13) License

MIT License © 2025 The Fera Project  
Maintained by the Fera Systems Team

