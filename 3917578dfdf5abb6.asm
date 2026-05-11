section .data
    hello db 'Hello', 0

section .text
    global _start

_start:
    ; Write "Hello" to stdout
    mov eax, 4          ; sys_write
    mov ebx, 1          ; file descriptor (stdout)
    mov ecx, hello      ; pointer to string
    mov edx, 5          ; length of string
    int 0x80            ; call kernel

    ; Exit program
    mov eax, 1          ; sys_exit
    xor ebx, ebx        ; exit code 0
    int 0x80            ; call kernel
