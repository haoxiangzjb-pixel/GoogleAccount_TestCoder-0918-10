; x86汇编程序 - 使用寄存器计算和
; 文件名: asm_calculation_12345.asm

section .data
    ; 数据段 - 定义常量和变量
    num1 dd 15          ; 第一个数字
    num2 dd 25          ; 第二个数字
    num3 dd 35          ; 第三个数字
    num4 dd 45          ; 第四个数字

section .bss
    ; 未初始化数据段
    result resd 1       ; 用于存储结果

section .text
    global _start

_start:
    ; 将数字加载到寄存器中并计算和
    mov eax, [num1]     ; 将num1的值加载到eax寄存器
    mov ebx, [num2]     ; 将num2的值加载到ebx寄存器
    add eax, ebx        ; eax = eax + ebx (计算num1 + num2)
    
    mov ebx, [num3]     ; 将num3的值加载到ebx寄存器
    add eax, ebx        ; eax = eax + ebx (计算 (num1 + num2) + num3)
    
    mov ebx, [num4]     ; 将num4的值加载到ebx寄存器
    add eax, ebx        ; eax = eax + ebx (计算 (num1 + num2 + num3) + num4)
    
    ; 将结果存储到内存中
    mov [result], eax   ; 将eax寄存器的值存储到result变量中
    
    ; 程序退出
    mov eax, 1          ; sys_exit系统调用号
    mov ebx, 0          ; 退出状态
    int 0x80            ; 调用内核