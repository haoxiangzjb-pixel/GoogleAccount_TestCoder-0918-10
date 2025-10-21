; x86汇编程序：使用寄存器计算和
; 使用nasm汇编器编译

section .data
    ; 数据段（如果需要定义数据）

section .text
    global _start

_start:
    ; 将数值加载到寄存器中
    mov eax, 10      ; 将10加载到EAX寄存器
    mov ebx, 20      ; 将20加载到EBX寄存器
    mov ecx, 30      ; 将30加载到ECX寄存器
    mov edx, 40      ; 将40加载到EDX寄存器

    ; 执行加法运算
    add eax, ebx     ; EAX = EAX + EBX (10 + 20 = 30)
    add eax, ecx     ; EAX = EAX + ECX (30 + 30 = 60)
    add eax, edx     ; EAX = EAX + EDX (60 + 40 = 100)

    ; 结果现在在EAX寄存器中 (EAX = 100)

    ; 退出程序
    ; 在Linux中，使用系统调用退出
    mov eax, 1       ; sys_exit系统调用号
    mov ebx, 0       ; 退出状态
    int 0x80         ; 调用内核