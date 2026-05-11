#!/bin/bash

# Função para verificar se um número é par
is_even() {
    local num=$1
    
    # Verifica se o argumento foi fornecido
    if [ -z "$num" ]; then
        echo "Erro: Nenhum número fornecido."
        return 1
    fi
    
    # Verifica se o argumento é um número inteiro
    if ! [[ "$num" =~ ^-?[0-9]+$ ]]; then
        echo "Erro: '$num' não é um número inteiro válido."
        return 1
    fi
    
    # Verifica se o número é par
    if [ $((num % 2)) -eq 0 ]; then
        echo "O número $num é PAR."
        return 0
    else
        echo "O número $num é ÍMPAR."
        return 1
    fi
}

# Se o script for executado diretamente (não sourced), chama a função com o primeiro argumento
if [[ "${BASH_SOURCE[0]}" == "${0}" ]]; then
    is_even "$1"
fi
