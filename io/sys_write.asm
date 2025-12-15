; sys_write.asm 
%include "includes/syscalls.inc" 

global sys_write

section .text 

; rdi - int output (e.g STDIN)  
; rsi - const char *message 
; rdx - size_t message_len  
sys_write:

  mov rax, SYS_WRITE  
  syscall 
  ret 
