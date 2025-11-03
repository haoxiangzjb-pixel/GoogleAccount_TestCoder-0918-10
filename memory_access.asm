section .data
    ; Mensagem para ser armazenada na memória
    msg db 'Dados armazenados na memoria e salvos no arquivo!', 0
    msg_len equ $ - msg - 1
    
    ; Template para o nome do arquivo
    filename_template db '/tmp/data_', 0
    random_part db 'XXXXXX', 0  ; Será substituído por caracteres aleatórios
    filename_suffix db '.txt', 0
    
    ; Buffer para armazenar o nome completo do arquivo
    full_filename resb 256
    
    ; Mensagem de erro
    error_msg db 'Erro ao criar o arquivo', 10, 0
    error_len equ $ - error_msg - 1

section .bss
    ; Buffer para armazenar dados temporários
    buffer resb 256

section .text
    global _start

_start:
    ; Copiar a mensagem para o buffer na memória
    mov esi, msg        ; Fonte: mensagem
    mov edi, buffer     ; Destino: buffer na memória
    mov ecx, msg_len    ; Contador: tamanho da mensagem
    cld                 ; Direção: incrementar
    rep movsb           ; Copiar bytes
    
    ; Adicionar terminador nulo
    mov byte [buffer + msg_len], 0
    
    ; Gerar nome aleatório para o arquivo
    ; Primeiro, copiar o template do nome do arquivo
    mov esi, filename_template
    mov edi, full_filename
    call copy_string
    
    ; Adicionar parte aleatória (simulada com caracteres pseudo-aleatórios baseados no tempo do sistema)
    ; Encontrar o final da string copiada
    mov edi, full_filename
    call find_string_end
    
    ; Obter tempo do sistema como base para "aleatoriedade"
    mov eax, 13         ; sys_time
    mov ebx, 0
    int 0x80
    
    ; Usar o valor retornado (tempo em segundos desde 1970) para gerar caracteres pseudo-aleatórios
    mov ebx, eax        ; Colocar o tempo em ebx
    and ebx, 0xFFFF     ; Limitar a 16 bits para obter variação
    mov ecx, 6          ; 6 caracteres para o nome aleatório
    push ecx            ; Salvar contador
    
generate_random_chars:
    push ecx            ; Salvar contador de loop
    
    ; Gerar caractere aleatório (entre 'A' e 'Z')
    mov eax, ebx        ; Usar o valor atual de ebx
    mov edx, 0
    mov ecx, 26         ; 26 letras
    div ecx             ; Dividir eax por 26
    add edx, 'A'        ; Adicionar 'A' para obter caractere entre 'A' e 'Z'
    
    mov [edi], dl       ; Armazenar caractere aleatório
    inc edi             ; Próxima posição
    rol ebx, 3          ; Rotacionar ebx para obter novo valor pseudo-aleatório
    pop ecx             ; Recuperar contador de loop
    loop generate_random_chars
    
    ; Adicionar sufixo
    mov esi, filename_suffix
    call copy_string
    
    ; Abrir/criar arquivo para escrita
    mov eax, 5          ; sys_open
    mov ebx, full_filename
    mov ecx, 577        ; O_CREAT | O_WRONLY | O_TRUNC (01201 em octal)
    mov edx, 0644o      ; Permissões do arquivo
    int 0x80
    
    ; Verificar se a abertura do arquivo foi bem-sucedida
    cmp eax, 0
    jl error_exit
    
    ; Salvar o descritor de arquivo
    mov ebx, eax
    
    ; Escrever os dados do buffer no arquivo
    mov eax, 4          ; sys_write
    mov ecx, buffer     ; Buffer contendo os dados
    mov edx, msg_len    ; Tamanho dos dados
    int 0x80
    
    ; Verificar se a escrita foi bem-sucedida
    cmp eax, msg_len
    jne error_exit
    
    ; Fechar o arquivo
    mov eax, 6          ; sys_close
    int 0x80
    
    ; Saída com sucesso
    mov eax, 1          ; sys_exit
    mov ebx, 0          ; código de saída 0
    int 0x80

error_exit:
    ; Escrever mensagem de erro
    mov eax, 4          ; sys_write
    mov ebx, 2          ; stderr
    mov ecx, error_msg
    mov edx, error_len
    int 0x80
    
    ; Saída com erro
    mov eax, 1          ; sys_exit
    mov ebx, 1          ; código de saída 1
    int 0x80

; Função para copiar string
copy_string:
    push eax
    push ebx
    push ecx
    push edx
    
    ; Contar o comprimento da string
    mov ecx, 0
copy_loop:
    mov al, [esi + ecx]
    cmp al, 0
    je copy_done
    mov [edi + ecx], al
    inc ecx
    jmp copy_loop
    
copy_done:
    ; Adicionar terminador nulo
    mov byte [edi + ecx], 0
    add edi, ecx        ; Atualizar posição do destino
    
    pop edx
    pop ecx
    pop ebx
    pop eax
    ret

; Função para encontrar o final da string
find_string_end:
    push eax
    push ecx
    
    ; Encontrar o terminador nulo da string
    mov ecx, 0
find_end_loop:
    mov al, [edi + ecx]
    cmp al, 0
    je find_end_done
    inc ecx
    jmp find_end_loop
    
find_end_done:
    add edi, ecx        ; Colocar edi no final da string
    
    pop ecx
    pop eax
    ret