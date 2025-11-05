
global _start

section .text
_start:
    mov rax, 1        ; syscall: write
    mov rdi, 1        ; stdout
    mov rsi, message  ; pointer to message
    mov rdx, 27       ; length of message
    syscall

    mov rax, 60       ; syscall: exit
    mov rdi, 0        ; exit code
    syscall

section .data
message: db "KI-241", 32, "Yushchenko=zminene", 10
