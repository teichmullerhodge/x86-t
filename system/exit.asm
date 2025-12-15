extern exit 

%include "includes/syscalls.inc"


section .text 
; no args 
; exits the application
exit:
  mov rax, SYS_EXIT 
  syscall 
