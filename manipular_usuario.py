import json
import random
import string

def manipular_usuario(usuario_dict, salvar=True):
    """
    Função para manipular dados de usuário em um dicionário e salvar em um arquivo com nome aleatório.
    
    Args:
        usuario_dict (dict): Dicionário contendo os dados do usuário
        salvar (bool): Se True, salva os dados em arquivo; se False, apenas manipula o dicionário
    
    Returns:
        str: Nome do arquivo onde os dados foram salvos (ou None se não salvo)
    """
    # Manipulação do dicionário - exemplo: adicionar timestamp ou validar campos
    if 'id' not in usuario_dict:
        usuario_dict['id'] = ''.join(random.choices(string.ascii_letters + string.digits, k=8))
    
    if 'data_criacao' not in usuario_dict:
        from datetime import datetime
        usuario_dict['data_criacao'] = datetime.now().isoformat()
    
    # Verificar campos obrigatórios
    campos_obrigatorios = ['nome', 'email']
    for campo in campos_obrigatorios:
        if campo not in usuario_dict:
            raise ValueError(f"Campo obrigatório '{campo}' está ausente no dicionário do usuário")
    
    # Salvar em arquivo com nome aleatório, se solicitado
    if salvar:
        nome_arquivo = ''.join(random.choices(string.ascii_letters + string.digits, k=12)) + '.json'
        with open(nome_arquivo, 'w', encoding='utf-8') as f:
            json.dump(usuario_dict, f, ensure_ascii=False, indent=2)
        return nome_arquivo
    
    return None

# Exemplo de uso
if __name__ == "__main__":
    # Dados de exemplo do usuário
    dados_usuario = {
        'nome': 'João Silva',
        'email': 'joao.silva@example.com',
        'idade': 30,
        'cidade': 'São Paulo'
    }
    
    # Manipular o dicionário e salvar em arquivo
    nome_arquivo = manipular_usuario(dados_usuario)
    print(f"Dados do usuário salvos em: {nome_arquivo}")
    
    # Mostrar o conteúdo do dicionário manipulado
    print("Dicionário manipulado:")
    print(json.dumps(dados_usuario, indent=2, ensure_ascii=False))