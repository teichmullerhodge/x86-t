global open 
global open_create 
global write_contents_to_file
global open_rdw 


%include "includes/syscalls.inc"
%define MODE_RW_R_ 0o644 


section .text 

O_CREAT   equ 0x40
O_WRONLY  equ 0x1
O_TRUNC   equ 0x200
O_APPEND  equ 0x400
O_RDWR    equ 0x2 

; rdi - const char *path   
; rsi - int flags  
open: 
  mov rax, SYS_OPEN
  syscall 
  ret

; rdi - const char *path 
; open or creates a file 
open_create:
  mov rsi, O_CREAT | O_WRONLY | O_TRUNC 
  xor rdx, rdx 
  mov rdx, MODE_RW_R_ 
  mov rax, SYS_OPEN 
  syscall 
  ret 
 
; rdi - const char *path 
; open or creates a file 
open_rdw:
  mov rsi, O_CREAT | O_APPEND | O_RDWR 
  xor rdx, rdx 
  mov rdx, MODE_RW_R_ 
  mov rax, SYS_OPEN 
  syscall 
  ret 
 

; rdi - int fd
; rsi - char *buff 
; rdx - size_t len 
read_file_contents:
  
  mov rax, SYS_READ
  syscall 
  ret 

; rdi - int fd 
; rsi - const void *buff 
; size_t count 
write_contents_to_file: 
  mov rax, SYS_WRITE 
  syscall 
  ret 
