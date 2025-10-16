import json
import random
import string

# Данные о книге
book_data = {
    "title": "Пример книги",
    "author": "Пример автора",
    "year": 2023,
    "isbn": "978-3-16-148410-0",
    "genre": "Фантастика",
    "pages": 300
}

# Генерация случайного имени файла
random_filename = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + '.json'

# Сохранение данных в файл
with open(random_filename, 'w', encoding='utf-8') as f:
    json.dump(book_data, f, ensure_ascii=False, indent=2)

print(f'Файл {random_filename} успешно создан с данными о книге.')