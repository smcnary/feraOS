# FeraOS

A modern, lightweight operating system built in Fera.

## Overview

FeraOS is a minimalist, modular operating system written primarily in **Fera**, a low-level systems programming language designed for precision, speed, and control. It serves as both a research kernel and a reference implementation for Fera's system-level capabilities in bare-metal environments.

## Vision & Goals

### Core Objectives
- **Minimalist kernel:** Small, understandable, and hackable codebase
- **High performance:** Low interrupt latency, fast context switching, zero runtime overhead
- **Memory safety:** Optional debug-time bounds checks, static analysis, and sanitizers
- **Portability:** Targets x86_64, aarch64, and riscv64 architectures
- **Extensibility:** Clean kernel interfaces for drivers and user space

### Non-goals (v1)
- Full POSIX compatibility
- Advanced GUI stack
- SMP scheduling (planned for v2)

## Architecture

FeraOS follows a modular, layered architecture designed for clarity and performance:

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

For detailed architectural information, see [FERA_OS_SPEC.md](FERA_OS_SPEC.md).

## Current Status

🚧 **Early Development** - FeraOS is in active development.

### Milestones

- **M0 — Bootstrap** (Weeks 1–3): Bootloader, kernel entry, console output
- **M1 — Memory Core** (Weeks 4–6): PMM, VMM, heap allocator
- **M2 — Scheduler** (Weeks 7–9): Task switching, syscalls
- **M3 — VFS + RAMFS** (Weeks 10–12): File I/O and mounts
- **M4 — User Mode** (Weeks 13–16): ELF loader, libc, shell
- **M5 — Debug & Docs** (Weeks 17–20): Serial logs, panic handler, docs
- **M6 — Portability** (Weeks 21–24): ARM64 and RISC-V ports

## Build Targets

| Target | Architecture | Boot | Platform |
|--------|--------------|------|----------|
| feraos-x86_64 | x86_64 | Multiboot2 | QEMU, bare metal |
| feraos-aarch64 | ARM64 | UEFI | Raspberry Pi 4 |
| feraos-riscv64 | RISC-V | SBI | QEMU virt board |

## Getting Started

### Prerequisites

- Fera compiler (with LLVM backend)
- NASM (x86_64) or GNU assembler (AArch64)
- LLD or GNU ld linker
- QEMU for testing

### Building

```bash
fera build --target x86_64-feraos kernel/main.fera -o build/feraos.elf
grub-mkrescue -o build/feraos.iso build/
qemu-system-x86_64 -cdrom build/feraos.iso
```

## Directory Structure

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

## Contributing

FeraOS is a research and educational project. Contributions, feedback, and experimentation are welcome.

## Documentation

- [Full Specification](FERA_OS_SPEC.md) - Detailed system specification and design documents

## License

MIT License © 2025 The Fera Project  
Maintained by the Fera Systems Team

---

**Note:** FeraOS is designed to showcase Fera's capabilities in systems programming and serves as a practical testbed for language features and low-level abstractions.

