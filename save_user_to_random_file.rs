use std::fs::File;
use std::io::Write;
use std::time::{SystemTime, UNIX_EPOCH};

// Определение структуры User в Rust
struct User {
    name: String,
    age: u32,
}

fn main() -> std::io::Result<()> {
    // Создаем экземпляр структуры User
    let user = User {
        name: String::from("Alice"),
        age: 30,
    };

    // Генерируем случайное (уникальное) имя файла на основе текущего времени
    let duration = SystemTime::now()
        .duration_since(UNIX_EPOCH)
        .unwrap();
    let random_suffix = duration.as_nanos();
    let random_filename = format!("user_data_{}.txt", random_suffix);
    
    // Форматируем данные пользователя для сохранения в файл
    let user_data = format!("Name: {}\nAge: {}", user.name, user.age);
    
    // Создаем и записываем данные в файл
    let mut file = File::create(&random_filename)?;
    file.write_all(user_data.as_bytes())?;
    
    println!("Структура User сохранена в файл: {}", random_filename);
    Ok(())
}