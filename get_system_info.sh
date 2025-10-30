#!/bin/bash

get_system_info() {
    # Gerando nome aleatório para o arquivo
    random_name="system_info_$(openssl rand -hex 6)_$(date +%Y%m%d_%H%M%S).txt"
    
    # Coletando informações do sistema
    echo "Sistema de Informações - Relatório" > "$random_name"
    echo "==================================" >> "$random_name"
    echo "" >> "$random_name"
    echo "Data e Hora: $(date)" >> "$random_name"
    echo "Nome do Computador: $(hostname)" >> "$random_name"
    echo "Usuário: $(whoami)" >> "$random_name"
    echo "Sistema Operacional: $(uname -s)" >> "$random_name"
    echo "Versão do SO: $(uname -r)" >> "$random_name"
    echo "Arquitetura: $(uname -m)" >> "$random_name"
    echo "Plataforma: $(uname -i)" >> "$random_name"
    echo "" >> "$random_name"
    
    # Informações de memória
    echo "Informações de Memória:" >> "$random_name"
    if [ -f /proc/meminfo ]; then
        grep -E 'MemTotal|MemFree|MemAvailable' /proc/meminfo >> "$random_name"
    else
        echo "Memória Total: $(free -h | awk 'NR==2{print $2}')" >> "$random_name"
        echo "Memória Livre: $(free -h | awk 'NR==2{print $4}')" >> "$random_name"
        echo "Memória Disponível: $(free -h | awk 'NR==2{print $7}')" >> "$random_name"
    fi
    echo "" >> "$random_name"
    
    # Informações do processador
    echo "Processador: $(grep 'model name' /proc/cpuinfo | head -n1 | cut -d':' -f2 | xargs)" >> "$random_name"
    echo "Número de CPUs: $(nproc)" >> "$random_name"
    echo "" >> "$random_name"
    
    # Informações do disco
    echo "Informações do Disco:" >> "$random_name"
    df -h | grep -E '^/dev/' >> "$random_name"
    echo "" >> "$random_name"
    
    # Informações de rede
    echo "Endereço IP: $(hostname -I | awk '{print $1}')" >> "$random_name"
    echo "" >> "$random_name"
    
    echo "Relatório gerado em: $(date)" >> "$random_name"
    
    echo "Informações do sistema salvas em: $random_name"
    echo "$random_name"
}

# Chamando a função para testar
get_system_info