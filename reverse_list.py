import random
import string

def reverse_list_and_save(input_list):
    """
    Invierte una lista y la guarda en un archivo con nombre aleatorio.
    
    Args:
        input_list: La lista a invertir
    
    Returns:
        str: El nombre del archivo donde se guardó la lista invertida
    """
    # Invertir la lista
    reversed_list = input_list[::-1]
    
    # Generar un nombre de archivo aleatorio
    filename = ''.join(random.choices(string.ascii_letters + string.digits, k=10)) + '.txt'
    
    # Guardar la lista invertida en el archivo
    with open(filename, 'w') as f:
        for item in reversed_list:
            f.write(str(item) + '\n')
    
    return filename

# Ejemplo de uso
if __name__ == "__main__":
    sample_list = [1, 2, 3, 4, 5]
    filename = reverse_list_and_save(sample_list)
    print(f"Lista invertida guardada en: {filename}")
    
    # Leer y mostrar el contenido del archivo para verificar
    with open(filename, 'r') as f:
        content = f.read()
        print(f"Contenido del archivo:\n{content}")