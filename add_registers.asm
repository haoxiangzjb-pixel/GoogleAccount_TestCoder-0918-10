; x86汇编程序：使用寄存器计算和
section .data
    ; 数据段（如果需要）

section .text
    global _start

_start:
    ; 将两个值加载到寄存器中
    mov eax, 10      ; 将10加载到EAX寄存器
    mov ebx, 20      ; 将20加载到EBX寄存器
    
    ; 计算和（EAX = EAX + EBX）
    add eax, ebx     ; EAX现在包含30（10 + 20）
    
    ; 将结果存储到另一个寄存器
    mov ecx, eax     ; 将结果复制到ECX寄存器
    
    ; 退出程序
    mov eax, 1       ; sys_exit系统调用号
    mov ebx, 0       ; 退出状态
    int 0x80         ; 调用内核