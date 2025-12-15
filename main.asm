extern sys_write 
extern exit
extern sys_read 
extern write_contents_to_file 
extern open_rdw 



%include "includes/constants.inc"
%include "includes/x86t.inc" 
%include "includes/syscalls.inc" 


section .rodata 
  
  task_file db "todo.t", 0 
  
  ok_file db "[todo.t] file opened. Type your tasks bellow.", NL 
  ok_file_l        equ $ - ok_file 
  
  err_file db "Error at open/create operation.", NL 
  err_file_l       equ $ - err_file 
  
  err_read_file db "Error reading file contents.", NL 
  err_read_file_l  equ $ - err_read_file

  x86_cursor db "x86-t> ", 0 
  x86_cursor_l     equ $ - x86_cursor 

  read_buff_size equ 4096
  task_buff_size equ 128 

section .bss 
  read_fd   resq 1
  write_fd  resq 1 
  cid resq 1 
  read_buff resb read_buff_size
  task_buff resb task_buff_size


section .text 

global _start 

_start: 

  mov rdi, task_file
  call open_rdw
  cmp rax, 0
  jl file_err 
  jmp bootstrap  


bootstrap:

  mov rdi, STDOUT
  mov rsi, ok_file  
  mov rdx, ok_file_l
  mov [write_fd], rax 
  call sys_write
  jmp user_screen  


write_cursor: 

  mov rdi, STDOUT   
  mov rsi, x86_cursor 
  mov rdx, x86_cursor_l
  call sys_write 
  ret 


user_screen:

  call write_cursor 
  mov rdi, STDIN 
  mov rsi, task_buff
  mov rdx, task_buff_size
  call sys_read ; prompt user for input  
  
  mov rdi, [write_fd]
  mov rsi, task_buff 
  mov rdx, rax 
  cmp byte [task_buff], 'q' ; quit the application
  je quit
  cmp byte [task_buff], 'l' ; list all the tasks 
  je list_tasks

  call write_contents_to_file 
  jmp user_screen


list_tasks: 

  mov rdi, task_file
  call open_rdw
  cmp rax, 0
  jl file_err
  mov [read_fd], rax ; save the file descriptor   
  call display_tasks 

display_tasks:
  mov rdi, [read_fd]    
  mov rsi, read_buff
  mov rdx, read_buff_size
  call sys_read 
  cmp rax, 0
  jl err_reading 
  je dispose_fd  
   
  mov rdi, STDOUT 
  mov rsi, read_buff 
  mov rdx, rax 
  call sys_write
  jmp display_tasks

dispose_fd:
  mov rdi, [read_fd] 
  mov rax, SYS_CLOSE 
  syscall 
  jmp user_screen  
file_err:

  mov rdi, STDOUT 
  mov rsi, err_file 
  mov rdx, err_file_l
  call sys_write  
  jmp quit  

err_reading:

  mov rdi, STDOUT 
  mov rsi, err_read_file
  mov rdx, err_read_file_l 
  call sys_write
  jmp quit 

quit: 
  call exit 

