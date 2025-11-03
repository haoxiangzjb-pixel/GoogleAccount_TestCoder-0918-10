import xml.etree.ElementTree as ET
import random
import string
from datetime import datetime

def add_metadata_attributes(xml_content):
    """
    Adiciona atributos de metadados a elementos XML
    """
    # Parse do XML
    root = ET.fromstring(xml_content)
    
    # Adiciona atributos de metadados a cada elemento
    for element in root.iter():
        # Adiciona um ID único
        element.set('id', ''.join(random.choices(string.ascii_letters + string.digits, k=8)))
        
        # Adiciona timestamp
        element.set('timestamp', datetime.now().isoformat())
        
        # Adiciona versão
        element.set('version', '1.0')
        
        # Adiciona autor (opcional)
        element.set('author', 'XML_Metadata_Adder')
    
    return root

def generate_random_filename(extension='xml'):
    """
    Gera um nome de arquivo aleatório
    """
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=12))
    return f"{random_name}.{extension}"

def main():
    # Exemplo de conteúdo XML
    sample_xml = """<?xml version="1.0" encoding="UTF-8"?>
<root>
    <person>
        <name>João</name>
        <age>30</age>
        <city>São Paulo</city>
    </person>
    <person>
        <name>Maria</name>
        <age>25</age>
        <city>Rio de Janeiro</city>
    </person>
</root>"""
    
    print("XML original:")
    print(sample_xml)
    
    # Adiciona metadados
    root_with_metadata = add_metadata_attributes(sample_xml)
    
    # Gera nome de arquivo aleatório
    filename = generate_random_filename('xml')
    
    # Salva em arquivo
    tree = ET.ElementTree(root_with_metadata)
    tree.write(filename, encoding='utf-8', xml_declaration=True)
    
    print(f"\nXML com metadados salvos em: {filename}")
    
    # Lê e exibe o conteúdo do arquivo salvo
    with open(filename, 'r', encoding='utf-8') as file:
        print("\nConteúdo do arquivo com metadados:")
        print(file.read())

if __name__ == "__main__":
    main()