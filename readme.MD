# x86-t Todo-list in Assembly x86

An **in-development** command-line todo list written entirely in **x86-64 Assembly (NASM)** using **Linux syscalls**.  

![Assembly Language](https://img.shields.io/badge/Assembly-x86-orange)
![NASM](https://img.shields.io/badge/NASM-green)
![Linux](https://img.shields.io/badge/Platform-Linux-blue)
![Syscalls](https://img.shields.io/badge/Interface-Linux%20syscalls-critical)

---

## Features

- Interactive CLI prompt (`x86-t>`)
- Append tasks to a persistent file (`todo.t`)
- List all saved tasks
- File-backed storage (no in-memory-only state)
- Uses **raw Linux syscalls** (`read`, `write`, `open`, `close`, `exit`)
- Proper file descriptor lifecycle management
- Clean separation between read and write file descriptors
- `.bss`-based buffers (no heap, no libc)
- Modular assembly files (I/O, file handling, main logic)

---

## Commands

| Command | Description |
|------|------------|
| `<text>` | Adds a new task to `todo.t` |
| `l` | Lists all stored tasks |
| `q` | Quits the application |

---

*This is a side project done primarily for fun. If at any point it stops being fun, it will be discontinued. Any collaboration is welcome.*
