use std::fs::File;
use std::io::Write;
use std::time::{SystemTime, UNIX_EPOCH};

// Определение структуры пользователя
#[derive(Debug, Clone)]
struct User {
    name: String,
    age: u32,
}

fn main() {
    // Создание экземпляра пользователя
    let user = User {
        name: String::from("Alice"),
        age: 30,
    };

    // Генерация случайного имени файла на основе текущего времени
    let start = SystemTime::now();
    let since_the_epoch = start.duration_since(UNIX_EPOCH)
        .expect("Time went backwards");
    let random_filename = format!("user_data_{}.txt", since_the_epoch.as_nanos());

    // Сохранение данных пользователя в файл
    match save_user_to_file(&user, &random_filename) {
        Ok(()) => println!("User data saved to file: {}", random_filename),
        Err(e) => eprintln!("Error saving user data: {}", e),
    }
}

fn save_user_to_file(user: &User, filename: &str) -> std::io::Result<()> {
    let serialized = format!("Name: {}, Age: {}", user.name, user.age);
    let mut file = File::create(filename)?;
    file.write_all(serialized.as_bytes())?;
    Ok(())
}