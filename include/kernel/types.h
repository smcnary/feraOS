// include/kernel/types.h
// Basic type definitions for FeraOS

#ifndef _KERNEL_TYPES_H
#define _KERNEL_TYPES_H

// Unsigned integer types
typedef unsigned char u8;
typedef unsigned short u16;
typedef unsigned int u32;
typedef unsigned long long u64;

// Signed integer types
typedef signed char i8;
typedef signed short i16;
typedef signed int i32;
typedef signed long long i64;

// Size types
typedef unsigned long size_t;
typedef signed long ssize_t;

// Boolean type
typedef u8 bool;
#define true 1
#define false 0

// NULL pointer
#define NULL ((void*)0)

#endif // _KERNEL_TYPES_H

