use std::fs::File;
use std::io::Write;
use std::time::{SystemTime, UNIX_EPOCH};

// Определяем структуру User с полями имя и возраст
struct User {
    name: String,
    age: u32,
}

fn main() {
    // Создаем экземпляр структуры User
    let user = User {
        name: String::from("Иван"),
        age: 30,
    };

    // Генерируем "случайное" имя файла на основе текущего времени
    let duration = SystemTime::now()
        .duration_since(UNIX_EPOCH)
        .expect("Время до эпохи?");
    let random_filename = format!("user_data_{}.json", duration.as_nanos());
    
    // Создаем JSON вручную
    let json_data = format!("{{\"name\":\"{}\",\"age\":{}}}", user.name, user.age);
    
    // Сохраняем в файл
    let mut file = File::create(&random_filename).expect("Не удалось создать файл");
    file.write_all(json_data.as_bytes()).expect("Не удалось записать в файл");
    
    println!("Структура User сохранена в файл: {}", random_filename);
}