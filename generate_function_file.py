import uuid
import os

# Генерация случайного имени файла
random_filename = f"function_{uuid.uuid4().hex}.py"

# Определяю содержимое файла
file_content = '''def say_hello():
    print('Привет, мир!')

# Вызов функции для проверки
say_hello()
'''

# Создаю файл с случайным именем и записываю содержимое
full_path = os.path.join('/workspace', random_filename)
with open(full_path, 'w', encoding='utf-8') as file:
    file.write(file_content)

print(f"Файл создан: {random_filename}")