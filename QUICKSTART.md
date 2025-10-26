# FeraOS Quick Start Guide

Get up and running with FeraOS in 5 minutes!

## Prerequisites

You'll need:
- A Unix-like system (Linux, macOS, or WSL2)
- NASM assembler
- QEMU emulator
- GRUB bootloader tools
- Basic build tools (make, ld)

## Installation

### Linux (Ubuntu/Debian)
```bash
sudo apt update
sudo apt install nasm build-essential grub-pc-bin xorriso qemu-system-x86
```

### macOS
```bash
brew install nasm qemu grub
```

### Arch Linux
```bash
sudo pacman -S nasm grub qemu
```

## Build & Run

### 1. Clone the Repository
```bash
git clone https://github.com/fera-project/feraos.git
cd feraos
```

### 2. Build the Kernel
```bash
make
```

This creates `build/feraos.elf`

### 3. Create Bootable ISO
```bash
make iso
```

This creates `build/feraos.iso`

### 4. Run in QEMU
```bash
make run
```

You should see the FeraOS boot screen!

## What You Should See

```
FeraOS v0.1.0
Copyright (c) 2025 The Fera Project
-----------------------------------
[INFO] Multiboot magic verified
[INFO] Initializing memory manager...
[PMM] Initializing physical memory manager...
[VMM] Initializing virtual memory manager...
[INFO] Memory manager initialized
[INFO] Initializing scheduler...
[SCHED] Initializing scheduler...
[INFO] Scheduler initialized
[INFO] Initializing VFS...
[VFS] Initializing virtual file system...
[RAMFS] Initializing RAM file system...
[INFO] VFS initialized
[OK] Kernel initialization complete!
FeraOS is running. Entering idle loop...
```

## Troubleshooting

### "fera: command not found"
The Fera compiler is still in development. The current build system uses placeholder objects. Once the Fera compiler is available, update the `CC` variable in the Makefile.

### "grub-mkrescue: command not found"
Install GRUB tools for your platform (see Installation above).

### "Kernel doesn't boot"
- Check QEMU output for error messages
- Try: `qemu-system-x86_64 -cdrom build/feraos.iso -serial stdio -d int,cpu_reset`
- Look at boot logs in QEMU console

### "Build fails"
```bash
make clean
make
```

## Next Steps

### Explore the Code
```bash
# Kernel entry point
cat kernel/main.fera

# Console driver
cat kernel/console.fera

# Boot code
cat boot/boot.asm
```

### Modify and Rebuild
1. Edit a source file (e.g., `kernel/main.fera`)
2. Rebuild: `make clean && make`
3. Run: `make run`

### Debug with GDB
```bash
# Terminal 1
make debug

# Terminal 2
gdb build/feraos.elf
(gdb) target remote localhost:1234
(gdb) break kmain
(gdb) continue
(gdb) step
```

## Understanding the Output

- `[INFO]` - General information
- `[PMM]` - Physical Memory Manager
- `[VMM]` - Virtual Memory Manager  
- `[SCHED]` - Scheduler
- `[VFS]` - Virtual File System
- `[RAMFS]` - RAM File System
- `[OK]` - Success message
- `[PANIC]` - Fatal error

## QEMU Controls

- **Ctrl+Alt+G** - Release mouse from QEMU
- **Ctrl+C** (in terminal) - Stop QEMU
- **Ctrl+Alt+2** - QEMU monitor
- **Ctrl+Alt+1** - Back to console

## Architecture Targets

### x86_64 (default)
```bash
make ARCH=x86_64 run
```

### ARM64 (AArch64)
```bash
make ARCH=aarch64
qemu-system-aarch64 -M virt -cpu cortex-a72 -kernel build/feraos.elf
```

### RISC-V 64
```bash
make ARCH=riscv64
qemu-system-riscv64 -M virt -kernel build/feraos.elf
```

## Build Targets

- `make` - Build kernel ELF
- `make iso` - Build bootable ISO
- `make run` - Run in QEMU (x86_64)
- `make debug` - Run with GDB server
- `make clean` - Clean build artifacts
- `make help` - Show all targets

## Configuration

Edit `Makefile` to customize:
- `ARCH` - Target architecture
- `ASFLAGS` - Assembler flags
- `CCFLAGS` - Compiler flags
- `LDFLAGS` - Linker flags

## Learning Resources

- [README.md](README.md) - Project overview
- [FERA_OS_SPEC.md](FERA_OS_SPEC.md) - Complete specification
- [BUILDING.md](BUILDING.md) - Detailed build guide
- [ARCHITECTURE.md](ARCHITECTURE.md) - Architecture details
- [CONTRIBUTING.md](CONTRIBUTING.md) - Contribution guide

## Getting Help

- Check [TODO.md](TODO.md) for current status
- Read the [FAQ](#faq) below
- Open an issue on GitHub

## FAQ

### Q: Can I run this on real hardware?
A: Theoretically yes, but it's not tested yet. You can write the ISO to a USB stick, but QEMU is recommended for development.

### Q: What can FeraOS do right now?
A: Currently, it boots, initializes subsystems, and displays console output. Most features are stubs for future implementation.

### Q: Where is the Fera compiler?
A: The Fera compiler is in development. For now, the build system creates placeholder objects.

### Q: How do I contribute?
A: See [CONTRIBUTING.md](CONTRIBUTING.md) for guidelines!

### Q: Is this a real OS?
A: It's a research and educational OS. The goal is to demonstrate Fera's capabilities in systems programming.

---

**Happy Hacking! 🚀**

