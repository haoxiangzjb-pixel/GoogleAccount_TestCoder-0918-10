; x86汇编程序：使用寄存器进行多个数求和计算

section .data
    numbers dd 10, 20, 30, 40, 50    ; 定义5个数字
    count   dd 5                     ; 数字的个数
    sum     dd 0                     ; 存储总和

section .text
    global _start

_start:
    mov ecx, [count]        ; 将计数器加载到ecx寄存器
    mov esi, numbers        ; 将数组地址加载到esi寄存器
    xor eax, eax            ; 清零eax寄存器（用作累加器）
    xor ebx, ebx            ; 清零ebx寄存器（用作索引）

sum_loop:
    cmp ebx, ecx            ; 比较索引和计数器
    jge end_loop            ; 如果索引>=计数器，则结束循环
    
    mov edx, [esi + ebx*4]  ; 从数组中加载当前数字到edx
    add eax, edx            ; 将当前数字加到累加器eax中
    inc ebx                 ; 增加索引
    jmp sum_loop            ; 跳转到循环开始

end_loop:
    mov [sum], eax          ; 将最终结果保存到内存

    ; 程序退出
    mov eax, 1              ; sys_exit系统调用号
    xor ebx, ebx            ; 退出状态码
    int 0x80                ; 调用内核