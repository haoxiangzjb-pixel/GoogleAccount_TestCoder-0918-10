section .data
    hello db 'Hello', 0x0a
    len equ $ - hello

section .text
    global _start

_start:
    ; write(1, hello, len)
    mov eax, 4          ; sys_write
    mov ebx, 1          ; stdout
    mov ecx, hello      ; message
    mov edx, len        ; length
    int 0x80            ; kernel call

    ; exit(0)
    mov eax, 1          ; sys_exit
    xor ebx, ebx        ; status 0
    int 0x80            ; kernel call
