import json
import random
import string
from datetime import datetime

# Определяем класс User (аналог структуры в Rust)
class User:
    def __init__(self, name, age):
        self.name = name
        self.age = age

# Создаем экземпляр класса User
user = User("Алексей", 30)

# Генерируем случайное имя файла
random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
filename = f"/workspace/user_data_{random_string}_{int(datetime.now().timestamp())}.json"

# Сохраняем данные пользователя в файл
with open(filename, 'w', encoding='utf-8') as file:
    json.dump({"name": user.name, "age": user.age}, file, ensure_ascii=False, indent=2)

print(f"Данные пользователя сохранены в файл: {filename}")
print(f"Имя: {user.name}, Возраст: {user.age}")