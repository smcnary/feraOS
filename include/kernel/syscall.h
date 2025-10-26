// include/kernel/syscall.h
// System call interface

#ifndef _KERNEL_SYSCALL_H
#define _KERNEL_SYSCALL_H

#include "types.h"

// System call handler
u64 syscall_handler(u32 syscall_num, u64 arg1, u64 arg2, u64 arg3);

// System call implementations
u64 sys_exit(u32 code);
u64 sys_write(u32 fd, const char* buf, u64 len);
u64 sys_read(u32 fd, char* buf, u64 len);
u64 sys_time();
u64 sys_yield();
u64 sys_fork();

#endif // _KERNEL_SYSCALL_H

