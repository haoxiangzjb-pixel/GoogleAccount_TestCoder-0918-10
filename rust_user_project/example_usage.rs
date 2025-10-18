// Пример использования структуры User в Rust
use std::fs::File;
use std::io::Write;
use std::time::{SystemTime, UNIX_EPOCH};
use rand::Rng;

// Определение структуры пользователя
#[derive(Debug)]
struct User {
    name: String,
    age: u32,
}

fn main() {
    // Создание экземпляра структуры User
    let user = User {
        name: String::from("Алексей"),
        age: 30,
    };

    // Генерация случайного имени файла на основе текущего времени и случайного числа
    let now = SystemTime::now()
        .duration_since(UNIX_EPOCH)
        .expect("Time went backwards")
        .as_nanos();
    let mut rng = rand::thread_rng();
    let random_suffix = rng.gen::<u32>();
    let filename = format!("user_data_{}_{}.txt", now, random_suffix);

    // Сохранение данных в файл
    let mut file = File::create(&filename).expect("Не удалось создать файл");
    writeln!(file, "Имя: {}", user.name).expect("Не удалось записать имя");
    writeln!(file, "Возраст: {}", user.age).expect("Не удалось записать возраст");

    println!("Данные пользователя сохранены в файл: {}", filename);
    println!("Информация о пользователе: {:?}", user);
}