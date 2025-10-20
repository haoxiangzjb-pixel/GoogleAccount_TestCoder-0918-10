// Определение структуры пользователя с полями имя и возраст
struct User {
    name: String,
    age: u32,
}

fn main() {
    // Создание экземпляра структуры User
    let user = User {
        name: String::from("Иван"),
        age: 30,
    };

    // Вывод информации о пользователе
    println!("Создан пользователь: {} ({} лет)", user.name, user.age);
    
    // Сохранение в файл
    use std::fs::File;
    use std::io::Write;
    
    // Генерация случайного имени файла (используя текущее время в качестве основы)
    use std::time::{SystemTime, UNIX_EPOCH};
    let now = SystemTime::now()
        .duration_since(UNIX_EPOCH)
        .expect("Время до эпохи UNIX");
    let filename = format!("/workspace/user_data_{}.txt", now.as_secs());
    
    let mut file = File::create(&filename)
        .expect("Не удалось создать файл");
    
    writeln!(file, "Имя: {}", user.name)
        .expect("Не удалось записать имя в файл");
    writeln!(file, "Возраст: {}", user.age)
        .expect("Не удалось записать возраст в файл");
    
    println!("Данные пользователя сохранены в файл: {}", filename);
}