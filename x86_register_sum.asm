; x86汇编程序：计算寄存器的和
section .data
    ; 数据段（可选）

section .bss
    ; 未初始化数据段

section .text
    global _start

_start:
    ; 初始化寄存器
    mov eax, 5       ; 将5加载到EAX
    mov ebx, 15      ; 将15加载到EBX
    mov ecx, 25      ; 将25加载到ECX
    mov edx, 35      ; 将35加载到EDX

    ; 计算所有寄存器的和
    ; EAX将保存最终结果
    add eax, ebx     ; EAX = EAX + EBX = 5 + 15 = 20
    add eax, ecx     ; EAX = EAX + ECX = 20 + 25 = 45
    add eax, edx     ; EAX = EAX + EDX = 45 + 35 = 80

    ; 将结果保存到内存位置（可选）
    push eax         ; 保存结果到栈中

    ; 程序正常退出
    mov eax, 1       ; 系统调用号 (sys_exit)
    xor ebx, ebx     ; 退出状态码为0
    int 0x80         ; 调用内核