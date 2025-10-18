; x86汇编程序：使用寄存器计算两个数的和
; 将结果保存到内存位置

section .data
    num1 dd 15          ; 第一个数 (32位整数)
    num2 dd 25          ; 第二个数 (32位整数)
    result dd 0         ; 存储结果的位置

section .text
    global _start

_start:
    ; 将第一个数加载到EAX寄存器
    mov eax, [num1]
    
    ; 将第二个数加载到EBX寄存器
    mov ebx, [num2]
    
    ; 计算和 (EAX = EAX + EBX)
    add eax, ebx
    
    ; 将结果存储到result位置
    mov [result], eax

    ; 程序退出
    mov eax, 1          ; sys_exit系统调用号
    xor ebx, ebx        ; 退出状态码
    int 0x80            ; 调用内核