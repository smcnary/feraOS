// include/kernel/sched.h
// Scheduler interface

#ifndef _KERNEL_SCHED_H
#define _KERNEL_SCHED_H

#include "types.h"

// Initialize scheduler
void sched_init();

// Create a new task
u32 task_create(u64 entry_point);

// Yield CPU to next task
void task_yield();

// Exit current task
void task_exit();

// Get current task PID
u32 task_get_current_pid();

#endif // _KERNEL_SCHED_H

