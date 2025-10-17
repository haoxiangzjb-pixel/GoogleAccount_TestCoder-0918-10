; x86汇编程序：使用寄存器计算和
; 计算 10 + 20 + 30 + 40 的和

section .data
    ; 数据段 - 本例中不需要

section .text
    global _start

_start:
    ; 使用寄存器计算和
    mov eax, 10      ; 将10放入EAX寄存器
    add eax, 20      ; EAX = EAX + 20 (EAX现在是30)
    add eax, 30      ; EAX = EAX + 30 (EAX现在是60)
    add eax, 40      ; EAX = EAX + 40 (EAX现在是100)
    
    ; 结果现在存储在EAX寄存器中 (值为100)
    
    ; 退出程序
    mov ebx, 0       ; 退出状态
    mov eax, 1       ; 系统调用号 (sys_exit)
    int 0x80         ; 调用内核