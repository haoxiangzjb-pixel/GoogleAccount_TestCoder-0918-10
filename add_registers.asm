; x86汇编程序：使用寄存器计算和
section .data
    result_msg db 'Sum is: ', 0
    newline db 10, 0

section .bss
    result resb 10

section .text
    global _start

_start:
    ; 将值加载到寄存器中
    mov eax, 10      ; 第一个数
    mov ebx, 20      ; 第二个数
    add eax, ebx     ; 计算和 (eax = eax + ebx)
    
    ; 将结果保存到内存中
    mov [result], eax
    
    ; 打印结果消息
    mov eax, 4       ; sys_write系统调用号
    mov ebx, 1       ; 标准输出
    mov ecx, result_msg  ; 消息地址
    mov edx, 9       ; 消息长度
    int 0x80         ; 调用内核
    
    ; 将数字转换为字符串并打印
    mov eax, [result] ; 加载结果
    call print_number
    
    ; 打印换行符
    mov eax, 4       ; sys_write系统调用号
    mov ebx, 1       ; 标准输出
    mov ecx, newline ; 换行符地址
    mov edx, 1       ; 长度
    int 0x80         ; 调用内核
    
    ; 退出程序
    mov eax, 1       ; sys_exit系统调用号
    mov ebx, 0       ; 退出状态
    int 0x80         ; 调用内核

; 将数字转换为字符串并打印的子程序
print_number:
    push eax
    push ebx
    push ecx
    push edx
    
    mov ecx, 10      ; 除数
    mov ebx, 0       ; 余数
    mov edx, 0       ; 临时存储
    mov edi, 12      ; 字符串缓冲区索引 (反向填充)
    
convert_loop:
    xor edx, edx     ; 清除edx
    div ecx          ; eax / 10
    add dl, '0'      ; 将余数转换为ASCII
    mov [result + edi], dl  ; 保存字符
    dec edi
    test eax, eax    ; 检查商是否为0
    jnz convert_loop ; 如果不为0，继续循环
    
    inc edi          ; 调整索引到第一个字符位置
    
    ; 打印数字字符串
    mov eax, 4       ; sys_write系统调用号
    mov ebx, 1       ; 标准输出
    lea ecx, [result + edi]  ; 字符串地址
    mov edx, 12      ; 最大长度
    sub edx, edi     ; 实际长度
    int 0x80         ; 调用内核
    
    pop edx
    pop ecx
    pop ebx
    pop eax
    ret