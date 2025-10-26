# Makefile for FeraOS

# Target architecture (x86_64, aarch64, riscv64)
ARCH ?= x86_64

# Toolchain
AS = nasm
CC = fera
LD = ld
GRUB_MKRESCUE = grub-mkrescue

# Directories
BOOT_DIR = boot
KERNEL_DIR = kernel
ARCH_DIR = arch/$(ARCH)
BUILD_DIR = build
ISO_DIR = $(BUILD_DIR)/iso

# Flags
ASFLAGS = -f elf64
CCFLAGS = -Wall -Wextra -nostdlib -fno-builtin
LDFLAGS = -T $(BOOT_DIR)/linker.ld -nostdlib

# Source files
BOOT_ASM = $(BOOT_DIR)/boot.asm
ARCH_ASM = $(ARCH_DIR)/io.asm $(ARCH_DIR)/gdt.asm $(ARCH_DIR)/idt.asm
KERNEL_FERA = $(shell find $(KERNEL_DIR) -name '*.fera')
DRIVER_FERA = $(shell find drivers -name '*.fera')
FS_FERA = $(shell find fs -name '*.fera')
LIBC_FERA = $(shell find libc -name '*.fera')

# Object files
BOOT_OBJ = $(BUILD_DIR)/boot.o
ARCH_OBJ = $(patsubst $(ARCH_DIR)/%.asm,$(BUILD_DIR)/%.o,$(ARCH_ASM))
KERNEL_OBJ = $(patsubst %.fera,$(BUILD_DIR)/%.o,$(KERNEL_FERA))

# Output
KERNEL_ELF = $(BUILD_DIR)/feraos.elf
ISO_FILE = $(BUILD_DIR)/feraos.iso

.PHONY: all clean iso run

all: $(KERNEL_ELF)

# Build kernel ELF
$(KERNEL_ELF): $(BOOT_OBJ) $(ARCH_OBJ) $(KERNEL_OBJ)
	@mkdir -p $(BUILD_DIR)
	$(LD) $(LDFLAGS) -o $@ $^

# Build boot object
$(BUILD_DIR)/boot.o: $(BOOT_ASM)
	@mkdir -p $(BUILD_DIR)
	$(AS) $(ASFLAGS) $< -o $@

# Build architecture objects
$(BUILD_DIR)/%.o: $(ARCH_DIR)/%.asm
	@mkdir -p $(BUILD_DIR)
	$(AS) $(ASFLAGS) $< -o $@

# Build kernel objects (placeholder - waiting for Fera compiler)
$(BUILD_DIR)/%.o: %.fera
	@mkdir -p $(dir $@)
	@echo "Note: Fera compiler not yet available, using placeholder"
	@touch $@

# Build ISO image
iso: $(KERNEL_ELF)
	@mkdir -p $(ISO_DIR)/boot/grub
	@cp $(KERNEL_ELF) $(ISO_DIR)/boot/feraos.elf
	@echo 'menuentry "FeraOS" {' > $(ISO_DIR)/boot/grub/grub.cfg
	@echo '    multiboot2 /boot/feraos.elf' >> $(ISO_DIR)/boot/grub/grub.cfg
	@echo '    boot' >> $(ISO_DIR)/boot/grub/grub.cfg
	@echo '}' >> $(ISO_DIR)/boot/grub/grub.cfg
	$(GRUB_MKRESCUE) -o $(ISO_FILE) $(ISO_DIR)
	@echo "ISO created: $(ISO_FILE)"

# Run in QEMU
run: iso
	qemu-system-x86_64 -cdrom $(ISO_FILE) -serial stdio -m 128M

# Run with debugging
debug: iso
	qemu-system-x86_64 -cdrom $(ISO_FILE) -serial stdio -m 128M -s -S

# Clean build artifacts
clean:
	rm -rf $(BUILD_DIR)

# Help
help:
	@echo "FeraOS Build System"
	@echo ""
	@echo "Targets:"
	@echo "  all     - Build kernel ELF (default)"
	@echo "  iso     - Build bootable ISO image"
	@echo "  run     - Run in QEMU"
	@echo "  debug   - Run in QEMU with GDB server"
	@echo "  clean   - Remove build artifacts"
	@echo ""
	@echo "Variables:"
	@echo "  ARCH    - Target architecture (x86_64, aarch64, riscv64)"
	@echo ""
	@echo "Example: make ARCH=x86_64 run"

