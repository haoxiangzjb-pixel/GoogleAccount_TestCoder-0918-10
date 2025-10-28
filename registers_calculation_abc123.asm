; x86汇编程序 - 计算寄存器的和
; 文件名: registers_calculation_abc123.asm

section .data
    msg db 'Register sum result: ', 0
    msg_len equ $ - msg

section .bss
    result resb 4

section .text
    global _start

_start:
    ; 初始化寄存器
    mov eax, 5       ; 设置EAX为5
    mov ebx, 15      ; 设置EBX为15
    mov ecx, 25      ; 设置ECX为25
    mov edx, 35      ; 设置EDX为35

    ; 计算寄存器的和
    add eax, ebx     ; EAX = EAX + EBX = 5 + 15 = 20
    add eax, ecx     ; EAX = EAX + ECX = 20 + 25 = 45
    add eax, edx     ; EAX = EAX + EDX = 45 + 35 = 80

    ; 将结果保存到内存
    mov [result], eax

    ; 程序正常退出
    mov eax, 1       ; sys_exit
    xor ebx, ebx     ; 退出状态为0
    int 0x80