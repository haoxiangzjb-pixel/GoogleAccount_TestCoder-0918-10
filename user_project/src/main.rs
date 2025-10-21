use std::fs::File;
use std::io::Write;
use std::time::{SystemTime, UNIX_EPOCH};
use rand::Rng;

// Определяем структуру User с полями имя и возраст
struct User {
    name: String,
    age: u32,
}

fn main() {
    // Создаем экземпляр структуры User
    let user = User {
        name: String::from("Алексей"),
        age: 30,
    };

    // Генерируем случайное имя файла на основе текущего времени
    let now = SystemTime::now()
        .duration_since(UNIX_EPOCH)
        .expect("Время должна быть после эпохи UNIX");
    
    // Добавляем случайное число к имени файла для большей уникальности
    let random_suffix = rand::thread_rng().gen::<u32>();
    let filename = format!("/workspace/user_data_{}_{}.txt", now.as_secs(), random_suffix);

    // Открываем файл для записи
    let mut file = File::create(&filename)
        .expect("Не удалось создать файл");

    // Записываем данные пользователя в файл
    writeln!(file, "Имя: {}", user.name)
        .expect("Не удалось записать имя в файл");
    writeln!(file, "Возраст: {}", user.age)
        .expect("Не удалось записать возраст в файл");

    println!("Данные пользователя сохранены в файл: {}", filename);
}
