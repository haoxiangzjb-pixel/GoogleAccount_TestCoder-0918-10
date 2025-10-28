; x86汇编程序 - 计算寄存器的和并保存结果
; 使用nasm汇编器编译: nasm -f elf32 calculate_registers_sum.asm -o calculate_registers_sum.o
; 使用ld链接器链接: ld -m elf_i386 calculate_registers_sum.o -o calculate_registers_sum

section .data
    ; 数据段定义
    result_msg db 'Sum of registers: ', 0
    result_msg_len equ $ - result_msg
    newline db 10, 0  ; 换行符

section .bss
    ; 未初始化数据段
    sum_result resb 4  ; 保存计算结果

section .text
    global _start

_start:
    ; 将一些值加载到寄存器中
    mov eax, 10      ; 将10放入EAX
    mov ebx, 20      ; 将20放入EBX
    mov ecx, 30      ; 将30放入ECX
    mov edx, 40      ; 将40放入EDX

    ; 计算寄存器的和
    add eax, ebx     ; EAX = EAX + EBX = 10 + 20 = 30
    add eax, ecx     ; EAX = EAX + ECX = 30 + 30 = 60
    add eax, edx     ; EAX = EAX + EDX = 60 + 40 = 100

    ; 将结果保存到内存中
    mov [sum_result], eax

    ; 打印结果消息
    mov eax, 4       ; sys_write系统调用号
    mov ebx, 1       ; 文件描述符 (stdout)
    mov ecx, result_msg ; 消息地址
    mov edx, result_msg_len ; 消息长度
    int 0x80         ; 调用内核

    ; 将数字结果转换为字符串并打印
    mov eax, [sum_result]  ; 加载结果到EAX
    call print_number

    ; 打印换行符
    mov eax, 4       ; sys_write系统调用号
    mov ebx, 1       ; 文件描述符 (stdout)
    mov ecx, newline ; 换行符地址
    mov edx, 1       ; 换行符长度
    int 0x80         ; 调用内核

    ; 程序退出
    mov eax, 1       ; sys_exit系统调用号
    mov ebx, 0       ; 退出状态
    int 0x80         ; 调用内核

; 子程序: 将数字转换为字符串并打印
print_number:
    push eax
    push ebx
    push ecx
    push edx

    mov ecx, 0       ; 计数器
    mov ebx, 10      ; 除数

convert_loop:
    xor edx, edx     ; 清除EDX
    div ebx          ; EAX除以10
    add dl, '0'      ; 余数转换为ASCII字符
    push edx         ; 将字符压入栈
    inc ecx          ; 计数器加1
    cmp eax, 0       ; 检查商是否为0
    jne convert_loop ; 如果不为0，继续循环

    ; 从栈中弹出字符并打印
print_loop:
    cmp ecx, 0       ; 检查计数器
    je print_done    ; 如果为0，结束
    pop eax          ; 从栈中弹出字符
    mov [sum_result], al  ; 临时存储
    mov eax, 4       ; sys_write系统调用号
    mov ebx, 1       ; 文件描述符 (stdout)
    lea ecx, [sum_result] ; 字符地址
    mov edx, 1       ; 字符长度
    int 0x80         ; 调用内核
    dec ecx          ; 计数器减1
    jmp print_loop   ; 继续循环

print_done:
    pop edx
    pop ecx
    pop ebx
    pop eax
    ret