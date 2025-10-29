use std::fs::File;
use std::io::Write;
use std::time::{SystemTime, UNIX_EPOCH};

// Определение структуры User в Rust
struct User {
    name: String,
    age: u32,
}

fn main() -> std::io::Result<()> {
    let user = User {
        name: "Alice".to_string(),
        age: 30,
    };

    // Генерируем имя файла на основе текущего времени для уникальности
    let duration = SystemTime::now()
        .duration_since(UNIX_EPOCH)
        .unwrap();
    let timestamp = duration.as_secs();
    let random_filename = format!("rust_user_data_{}.txt", timestamp);
    
    // Преобразуем структуру в строку и записываем в файл
    let user_data = format!("{{\"name\":\"{}\",\"age\":{}}}", user.name, user.age);
    let mut file = File::create(&random_filename)?;
    file.write_all(user_data.as_bytes())?;
    
    println!("Данные пользователя сохранены в файл: {}", random_filename);
    Ok(())
}