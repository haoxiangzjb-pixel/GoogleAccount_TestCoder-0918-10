import json
import random
import string
from datetime import datetime

"""
Этот файл реализует концепцию Rust-структуры User с полями имя и возраст
с помощью Python класса. В Rust структура выглядела бы так:

struct User {
    name: String,
    age: u32,
}

fn main() {
    let user = User {
        name: String::from("Алексей"),
        age: 30,
    };
    
    // Код для сохранения в файл со случайным именем
}
"""

# Определяем класс User (аналог структуры в Rust)
class User:
    def __init__(self, name, age):
        self.name = name  # Аналог поля name: String в Rust
        self.age = age    # Аналог поля age: u32 в Rust

# Создаем экземпляр класса User (аналог создания экземпляра структуры в Rust)
user = User("Алексей", 30)

# Генерируем случайное имя файла (аналог случайного имени в Rust)
random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
timestamp = int(datetime.now().timestamp())
filename = f"/workspace/user_data_{random_string}_{timestamp}.json"

# Сохраняем данные пользователя в файл (аналог записи в файл в Rust)
with open(filename, 'w', encoding='utf-8') as file:
    json.dump({"name": user.name, "age": user.age}, file, ensure_ascii=False, indent=2)

print(f"Структура данных User (имя: {user.name}, возраст: {user.age}) сохранена в файл: {filename}")
print("Файл содержит:")
print(f"  name: \"{user.name}\" (аналог String в Rust)")
print(f"  age: {user.age} (аналог u32 в Rust)")