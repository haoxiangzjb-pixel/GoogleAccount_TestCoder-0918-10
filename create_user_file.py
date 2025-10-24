import json
import random
import string

# Определяем структуру User с полями имя и возраст
class User:
    def __init__(self, name, age):
        self.name = name
        self.age = age

# Создаем экземпляр структуры User
user = User("Иван", 30)

# Генерируем случайное имя файла
random_filename = "user_data_" + ''.join(random.choices(string.ascii_letters + string.digits, k=10)) + ".json"

# Сохраняем структуру в файл в формате JSON
with open(random_filename, 'w', encoding='utf-8') as f:
    json.dump({"name": user.name, "age": user.age}, f, ensure_ascii=False, indent=2)

print(f"Структура User сохранена в файл: {random_filename}")