; x86汇编程序：使用寄存器计算和
section .data
    ; 数据段（可选，这里我们只使用寄存器）

section .text
    global _start

_start:
    ; 使用寄存器进行加法运算
    ; 将两个数字加载到寄存器中并计算它们的和
    
    mov eax, 10      ; 将第一个数字(10)加载到EAX寄存器
    mov ebx, 20      ; 将第二个数字(20)加载到EBX寄存器
    add eax, ebx     ; EAX = EAX + EBX (结果为30)
    
    ; 将结果保存到ECX寄存器
    mov ecx, eax     ; ECX现在包含和(30)
    
    ; 退出程序
    ; 在Linux中调用系统调用exit
    mov eax, 1       ; sys_exit系统调用号
    mov ebx, 0       ; 退出状态
    int 0x80         ; 调用内核