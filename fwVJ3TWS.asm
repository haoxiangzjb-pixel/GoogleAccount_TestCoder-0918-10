; x86汇编程序：使用寄存器计算多个数的和
section .data
    numbers dd 5, 10, 15, 20, 25    ; 定义5个数的数组
    count   dd 5                    ; 数组元素个数

section .bss
    sum resd 1                      ; 为结果预留空间

section .text
    global _start

_start:
    mov ecx, [count]                ; 将计数器加载到ecx
    mov esi, numbers                ; 将数组地址加载到esi
    xor eax, eax                    ; 清零eax作为累加器
    
sum_loop:
    add eax, [esi]                  ; 将当前数组元素加到eax
    add esi, 4                      ; 移动到下一个数组元素(每个整数4字节)
    loop sum_loop                   ; 循环直到ecx为0
    
    mov [sum], eax                  ; 将结果保存到sum变量
    
    ; 程序退出
    mov eax, 1                      ; 系统调用号 (sys_exit)
    xor ebx, ebx                    ; 退出状态码
    int 0x80                        ; 调用内核