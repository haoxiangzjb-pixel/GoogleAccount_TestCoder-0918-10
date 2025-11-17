; x86汇编程序 - 使用寄存器计算和 (随机命名文件)
section .data
    ; 数据段 (可选，本例中用于存储消息)
    msg db 'Calculation complete. Sum stored in memory.', 0

section .bss
    ; 未初始化数据段
    result resb 4    ; 为结果预留4字节空间

section .text
    global _start

_start:
    ; 初始化寄存器，准备计算
    mov eax, 5       ; 将值5放入eax寄存器
    mov ebx, 15      ; 将值15放入ebx寄存器
    mov ecx, 25      ; 将值25放入ecx寄存器
    mov edx, 35      ; 将值35放入edx寄存器

    ; 执行加法运算
    add eax, ebx     ; eax = eax + ebx = 5 + 15 = 20
    add eax, ecx     ; eax = eax + ecx = 20 + 25 = 45
    add eax, edx     ; eax = eax + edx = 45 + 35 = 80

    ; 将最终结果保存到内存位置
    mov [result], eax  ; 将eax寄存器的值(80)保存到result位置

    ; 程序正常退出
    mov eax, 1       ; 系统调用号1是sys_exit
    mov ebx, 0       ; 退出状态码为0(正常退出)
    int 0x80         ; 调用内核