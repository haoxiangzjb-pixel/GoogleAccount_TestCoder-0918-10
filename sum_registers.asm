; x86汇编程序 - 使用寄存器计算和
section .data
    result_msg db 'Sum of registers: ', 0
    newline db 10, 0

section .bss
    result resb 4

section .text
    global _start

_start:
    ; 将值加载到寄存器中
    mov eax, 15      ; 第一个数
    mov ebx, 25      ; 第二个数
    mov ecx, 10      ; 第三个数
    mov edx, 30      ; 第四个数

    ; 计算和（使用eax作为累加器）
    add eax, ebx     ; eax = eax + ebx = 15 + 25 = 40
    add eax, ecx     ; eax = eax + ecx = 40 + 10 = 50
    add eax, edx     ; eax = eax + edx = 50 + 30 = 80

    ; 将结果保存到内存
    mov [result], eax

    ; 将结果转换为字符串并输出（简化版本，实际输出可能需要更复杂的转换）
    ; 这里我们直接将结果保存到变量中

    ; 程序退出
    mov eax, 1       ; sys_exit
    xor ebx, ebx     ; exit status 0
    int 0x80