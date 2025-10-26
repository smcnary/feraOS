// include/kernel/vmm.h
// Virtual Memory Manager interface

#ifndef _KERNEL_VMM_H
#define _KERNEL_VMM_H

#include "types.h"

// Initialize virtual memory manager
void vmm_init();

// Map virtual address to physical address
void vmm_map(u64 vaddr, u64 paddr, u64 flags);

// Unmap virtual address
void vmm_unmap(u64 vaddr);

// Map kernel heap
u8* vmm_map_heap(u64 vaddr, u64 size);

// Kernel heap allocator
void* kheap_alloc(u64 size);
void kheap_free(void* ptr);

#endif // _KERNEL_VMM_H

