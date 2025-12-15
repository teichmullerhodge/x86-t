; sys_read.asm 
%include "includes/syscalls.inc" 

global sys_read

section .text 

; rdi - int fd   
; rsi - void *buff 
; rdx - size_t count   
sys_read:

  mov rax, SYS_READ 
  syscall 
  ret 

