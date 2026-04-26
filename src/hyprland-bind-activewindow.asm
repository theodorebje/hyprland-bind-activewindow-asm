.global _start

.equ STDIN,         0
.equ STDOUT,        1
.equ STDERR,        2

.equ SYS_READ,      63
.equ SYS_WRITE,     64
.equ SYS_EXIT,      93

.equ ARGS_SIZE,     256
.equ ARGS_BUF_SIZE, 272 // 256 + 8 + 8 (for alignment)

.section .bss

.section .text
_start:
hello_world:
    ldr     x1, =hello_world_msg
    mov     x2, #hello_world_len
    mov     x0, #STDOUT
    mov     x8, #SYS_WRITE
    svc     #0

exit_success:
    mov     x0, #0

exit:
    mov     x8, #SYS_EXIT
    svc     #0

.section .rodata

hello_world_msg: .ascii "Hello, World!\n"
hello_world_len = . - hello_world_msg

