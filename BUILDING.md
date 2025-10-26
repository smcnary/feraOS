# Building FeraOS

This guide explains how to build and run FeraOS.

## Prerequisites

### For x86_64:
- **Fera compiler** (with LLVM backend) - *Coming soon*
- **NASM** - Netwide Assembler
- **GNU ld or LLD** - Linker
- **GRUB2** - For creating bootable ISOs
- **QEMU** - For testing (qemu-system-x86_64)

### For AArch64:
- Fera compiler
- GNU Assembler (as)
- ARM cross-compiler toolchain
- QEMU (qemu-system-aarch64)

### For RISC-V:
- Fera compiler
- RISC-V cross-compiler toolchain
- QEMU (qemu-system-riscv64)

## Installation

### Ubuntu/Debian:
```bash
sudo apt update
sudo apt install nasm build-essential grub-pc-bin xorriso qemu-system-x86
```

### macOS (with Homebrew):
```bash
brew install nasm qemu
brew install --cask grub
```

### Arch Linux:
```bash
sudo pacman -S nasm grub qemu
```

## Building

### Build kernel ELF:
```bash
make
```

### Build bootable ISO:
```bash
make iso
```

### Specify architecture:
```bash
make ARCH=x86_64
make ARCH=aarch64
make ARCH=riscv64
```

## Running

### Run in QEMU:
```bash
make run
```

This will:
1. Build the kernel
2. Create a bootable ISO
3. Launch QEMU with the ISO

### Run with debugging:
```bash
make debug
```

This starts QEMU with GDB server on port 1234. In another terminal:
```bash
gdb build/feraos.elf
(gdb) target remote localhost:1234
(gdb) continue
```

### QEMU options:
You can customize QEMU by modifying the Makefile or running directly:
```bash
qemu-system-x86_64 -cdrom build/feraos.iso \
    -serial stdio \
    -m 128M \
    -enable-kvm  # if on Linux with KVM support
```

## Troubleshooting

### "Fera compiler not found"
The Fera compiler is still in development. Currently, the Makefile creates placeholder object files. Once the Fera compiler is available, update the `CC` variable in the Makefile.

### "GRUB not found"
Ensure GRUB2 is installed and `grub-mkrescue` is in your PATH.

### "Boot fails in QEMU"
- Check that multiboot2 header is correct
- Verify kernel is loaded at 1MB
- Check serial output for kernel messages

### "Linker errors"
- Ensure all object files are built
- Check linker script (boot/linker.ld)
- Verify architecture matches

## Directory Structure

```
feraos/
├── boot/           - Bootloader and linker script
├── kernel/         - Core kernel code
│   ├── mm/        - Memory management
│   ├── sched/     - Scheduler
│   └── syscall/   - System calls
├── drivers/        - Device drivers
├── fs/            - File systems
├── arch/          - Architecture-specific code
├── libc/          - C library
├── user/          - User space programs
└── build/         - Build output (generated)
```

## Next Steps

1. Implement remaining kernel subsystems
2. Add interrupt handling
3. Implement proper memory management
4. Add device drivers
5. Create user space

## Resources

- [FeraOS Specification](FERA_OS_SPEC.md)
- [OSDev Wiki](https://wiki.osdev.org/)
- [Multiboot2 Specification](https://www.gnu.org/software/grub/manual/multiboot2/)

