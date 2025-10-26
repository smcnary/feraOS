// include/kernel/vfs.h
// Virtual File System interface

#ifndef _KERNEL_VFS_H
#define _KERNEL_VFS_H

#include "types.h"

// File descriptor structure
struct file_descriptor {
    u32 fd;
    void* node;
    u32 offset;
    u32 flags;
};

// File node structure
struct file_node {
    char name[256];
    u32 inode;
    u32 size;
    u32 flags;
    void* data;
};

// Initialize VFS
void vfs_init();

// VFS operations
i32 vfs_open(const char* path);
i32 vfs_read(u32 fd, void* buf, u32 len);
i32 vfs_write(u32 fd, const void* buf, u32 len);
void vfs_close(u32 fd);

#endif // _KERNEL_VFS_H

