import random
import string

def hello_world():
    print('Привет, мир!')

# Генерация случайного имени файла
random_filename = ''.join(random.choices(string.ascii_letters, k=10)) + '.py'

# Сохранение функции в файл со случайным именем
with open(random_filename, 'w', encoding='utf-8') as f:
    f.write("def hello_world():\n    print('Привет, мир!')\n")

# Вызов функции для демонстрации
hello_world()