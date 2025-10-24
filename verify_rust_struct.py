#!/usr/bin/env python3
"""
Скрипт для создания файла со случайным именем, содержащего данные пользователя,
и демонстрации корректной структуры данных Rust.
"""

import json
import random
import string
from datetime import datetime

# Определение "структуры" пользователя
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

# Выводим корректную структуру данных Rust
rust_struct_code = '''
// Определение структуры User в Rust
struct User {
    name: String,
    age: u32,
}

fn main() {
    let user = User {
        name: String::from("Alice"),
        age: 30,
    };
    
    println!("Пользователь: {}, {}", user.name, user.age);
}
'''

print("\nПример корректной структуры данных Rust:")
print(rust_struct_code)

# Также сохраним эту структуру в отдельный файл
with open("user_rust_struct.rs", "w", encoding='utf-8') as f:
    f.write(rust_struct_code.strip())

print("Структура данных Rust также сохранена в файл: user_rust_struct.rs")