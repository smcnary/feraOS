// include/kernel/console.h
// Console interface

#ifndef _KERNEL_CONSOLE_H
#define _KERNEL_CONSOLE_H

#include "types.h"

// Initialize console
void console_init();

// Write character
void console_putchar(char c);

// Write string
void console_write(const char* str);

// Set console color
void console_set_color(u8 fg, u8 bg);

#endif // _KERNEL_CONSOLE_H

