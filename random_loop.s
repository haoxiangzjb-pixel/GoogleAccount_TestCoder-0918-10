# Bucle simple en ensamblador x86
.section .data
    msg: .ascii "Loop iteration: "
    msg_len = . - msg

.section .text
    .global _start

_start:
    mov $0, %ecx         # Contador de iteraciones

loop:
    # Imprimir mensaje de iteración
    mov $4, %eax         # sys_write
    mov $1, %ebx         # stdout
    mov $msg, %ecx       # mensaje
    mov $msg_len, %edx   # longitud del mensaje
    int $0x80            # llamada al sistema

    # Incrementar contador
    inc %ecx

    # Verificar condición de salida (10 iteraciones)
    cmp $10, %ecx
    jl loop              # Salta a 'loop' si ecx < 10

    # Terminar programa
    mov $1, %eax         # sys_exit
    mov $0, %ebx         # código de salida
    int $0x80            # llamada al sistema