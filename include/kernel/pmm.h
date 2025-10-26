// include/kernel/pmm.h
// Physical Memory Manager interface

#ifndef _KERNEL_PMM_H
#define _KERNEL_PMM_H

#include "types.h"

// Initialize physical memory manager
void pmm_init(u32 mboot_info);

// Allocate a physical page
u64 pmm_alloc_page();

// Free a physical page
void pmm_free_page(u64 addr);

// Get memory statistics
u32 pmm_get_total_pages();
u32 pmm_get_used_pages();
u32 pmm_get_free_pages();

#endif // _KERNEL_PMM_H

