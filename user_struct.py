import json
import random
import string
from datetime import datetime

# Определение "структуры" пользователя с помощью словаря
class User:
    def __init__(self, name, age):
        self.name = name
        self.age = age

# Создаем экземпляр пользователя
user = User("Alice", 30)

# Генерируем случайное имя файла
timestamp = datetime.now().strftime("%Y%m%d_%H%M%S")
random_suffix = ''.join(random.choices(string.ascii_lowercase + string.digits, k=6))
filename = f"user_data_{timestamp}_{random_suffix}.json"

# Сохраняем данные в файл
with open(filename, 'w', encoding='utf-8') as f:
    json.dump({"name": user.name, "age": user.age}, f, ensure_ascii=False, indent=2)

print(f"Данные пользователя сохранены в файл: {filename}")
print(f"Имя: {user.name}, Возраст: {user.age}")