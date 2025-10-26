# Contributing to FeraOS

Thank you for your interest in contributing to FeraOS! This document provides guidelines and information for contributors.

## Getting Started

1. **Read the documentation:**
   - [README.md](README.md) - Project overview
   - [FERA_OS_SPEC.md](FERA_OS_SPEC.md) - Complete specification
   - [BUILDING.md](BUILDING.md) - Build instructions

2. **Set up your development environment:**
   - Install required tools (see BUILDING.md)
   - Clone the repository
   - Build and test the kernel

## Project Structure

```
feraos/
├── boot/           - Bootloader and startup code (ASM)
├── kernel/         - Core kernel (Fera)
│   ├── mm/        - Memory management
│   ├── sched/     - Scheduler
│   └── syscall/   - System calls
├── drivers/        - Device drivers (Fera)
├── fs/            - File systems (Fera)
├── arch/          - Architecture-specific code (ASM)
├── libc/          - C library (Fera)
├── user/          - User space programs (Fera)
└── include/       - Header files
```

## Coding Standards

### Fera Code
- Use 4 spaces for indentation (no tabs)
- Maximum line length: 100 characters
- Use descriptive variable and function names
- Add comments for complex logic
- Export functions that need to be visible outside the module

### Assembly Code
- Use clear labels and comments
- Follow the calling convention for the target architecture
- Document register usage in function headers

### File Organization
- One major component per file
- Keep files under 500 lines when possible
- Use appropriate header guards in .h files

## Commit Guidelines

### Commit Messages
Follow this format:
```
[component] Brief description (50 chars or less)

Detailed explanation of what changed and why (optional).
- Bullet points for multiple changes
- Reference issues: Fixes #123
```

Examples:
```
[kernel/mm] Implement buddy allocator for heap

[drivers/keyboard] Add PS/2 keyboard interrupt handler

[docs] Update build instructions for macOS
```

### Components
- `kernel` - Core kernel code
- `drivers` - Device drivers
- `fs` - File systems
- `arch` - Architecture-specific code
- `boot` - Bootloader
- `libc` - C library
- `user` - User space
- `docs` - Documentation
- `build` - Build system

## Development Workflow

1. **Create a branch:**
   ```bash
   git checkout -b feature/my-feature
   ```

2. **Make your changes:**
   - Write clean, documented code
   - Test thoroughly
   - Update documentation if needed

3. **Test your changes:**
   ```bash
   make clean
   make
   make run
   ```

4. **Commit your changes:**
   ```bash
   git add .
   git commit -m "[component] Description"
   ```

5. **Push and create a pull request:**
   ```bash
   git push origin feature/my-feature
   ```

## Areas for Contribution

### High Priority
- [ ] Interrupt handling (IDT, ISRs, IRQ handlers)
- [ ] Page table management (VMM)
- [ ] Task context switching
- [ ] VFS path resolution
- [ ] Device driver implementations

### Medium Priority
- [ ] Heap allocator (buddy or slab)
- [ ] ELF loader
- [ ] System call interface (x86_64 syscall instruction)
- [ ] Timer management
- [ ] Serial driver improvements

### Low Priority (Nice to Have)
- [ ] Additional architecture ports
- [ ] Network stack
- [ ] GUI framework
- [ ] More user space programs
- [ ] Documentation improvements

## Testing

### Unit Tests
Currently, unit tests are not implemented. This is a great area for contribution!

### Integration Tests
Test your changes by:
1. Building the kernel
2. Running in QEMU
3. Verifying expected behavior
4. Checking serial output for errors

### Hardware Testing
If you have access to bare metal hardware:
1. Build a bootable USB/ISO
2. Test on real hardware
3. Report compatibility issues

## Code Review

All contributions will be reviewed for:
- Code quality and style
- Correctness and safety
- Documentation
- Test coverage (when available)
- Adherence to specification

## Questions?

- Open an issue for bugs or feature requests
- Start a discussion for architectural questions
- Check existing issues before creating new ones

## License

By contributing to FeraOS, you agree that your contributions will be licensed under the MIT License.

---

Thank you for contributing to FeraOS! 🚀

