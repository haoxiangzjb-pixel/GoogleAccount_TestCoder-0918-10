use rand::Rng;
use serde::{Deserialize, Serialize};
use std::fs;

#[derive(Debug, Serialize, Deserialize)]
struct User {
    name: String,
    age: u32,
}

fn generate_random_filename() -> String {
    let mut rng = rand::thread_rng();
    let random_number: u64 = rng.gen();
    format!("user_{}.json", random_number)
}

fn main() {
    // Создаем пользователя с именем и возрастом
    let user = User {
        name: String::from("Иван"),
        age: 25,
    };

    // Генерируем случайное имя файла
    let filename = generate_random_filename();

    // Сериализуем пользователя в JSON
    let json = serde_json::to_string_pretty(&user).expect("Не удалось сериализовать пользователя");

    // Сохраняем в файл
    fs::write(&filename, &json).expect("Не удалось записать файл");

    println!("Пользователь сохранен в файл: {}", filename);
    println!("Содержимое:\n{}", json);
}
