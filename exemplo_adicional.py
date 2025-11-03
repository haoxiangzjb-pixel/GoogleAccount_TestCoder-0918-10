from manipular_usuario import manipular_usuario
import json

# Exemplo 1: Usando a função com dados completos
print("=== Exemplo 1: Dados completos ===")
dados_usuario1 = {
    'nome': 'Maria Oliveira',
    'email': 'maria@example.com',
    'profissao': 'Engenheira de Software',
    'experiencia': 5
}

arquivo1 = manipular_usuario(dados_usuario1)
print(f"Arquivo salvo: {arquivo1}")
print("Dicionário após manipulação:")
print(json.dumps(dados_usuario1, indent=2, ensure_ascii=False))
print()

# Exemplo 2: Usando a função sem salvar
print("=== Exemplo 2: Apenas manipulação, sem salvar ===")
dados_usuario2 = {
    'nome': 'Carlos Souza',
    'email': 'carlos@example.com',
    'cargo': 'Analista de Dados'
}

resultado = manipular_usuario(dados_usuario2, salvar=False)
print(f"Resultado (deve ser None): {resultado}")
print("Dicionário após manipulação:")
print(json.dumps(dados_usuario2, indent=2, ensure_ascii=False))
print()

# Exemplo 3: Testando validação de campos obrigatórios
print("=== Exemplo 3: Testando validação de campos ===")
try:
    dados_incompletos = {
        'nome': 'Ana Costa'
        # Faltando o campo 'email' (obrigatório)
    }
    manipular_usuario(dados_incompletos)
except ValueError as e:
    print(f"Erro capturado corretamente: {e}")