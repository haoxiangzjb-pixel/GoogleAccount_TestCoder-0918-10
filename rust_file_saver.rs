// Определение структуры User в Rust
struct User {
    name: String,
    age: u32,
}

/*
Этот код показывает, как бы выглядела реализация сохранения структуры User в файл со случайным именем на Rust.
Поскольку в текущей среде нет установленного Cargo, этот код представлен в демонстрационных целях.

Для компиляции и запуска этого кода потребуется:

1. Установить Rust: `curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh`
2. Создать новый проект: `cargo new file_saver`
3. Заменить содержимое src/main.rs этим кодом
4. Добавить зависимость rand в Cargo.toml: `rand = "0.8"`
5. Выполнить: `cargo run`

use std::fs::File;
use std::io::Write;
use std::time::{SystemTime, UNIX_EPOCH};
use rand::Rng;

fn main() {
    // Создаем экземпляр структуры User
    let user = User {
        name: String::from("Alice"),
        age: 30,
    };

    // Генерируем случайное имя файла
    let random_suffix = rand::thread_rng().gen::<u32>();
    let timestamp = SystemTime::now()
        .duration_since(UNIX_EPOCH)
        .unwrap()
        .as_secs();
    let filename = format!("user_data_{}_{}.txt", timestamp, random_suffix);

    // Сохраняем данные в файл
    let mut file = File::create(&filename).expect("Не удалось создать файл");
    writeln!(file, "Имя: {}", user.name).expect("Не удалось записать имя");
    writeln!(file, "Возраст: {}", user.age).expect("Не удалось записать возраст");

    println!("Данные пользователя сохранены в файл: {}", filename);
}
*/

fn main() {
    println!("Этот файл содержит определение структуры User и пример кода для сохранения в файл со случайным именем.");
    println!("Фактическое выполнение невозможно без установленного Cargo.");
    
    // Создаем экземпляр структуры User
    let user = User {
        name: String::from("Alice"),
        age: 30,
    };
    
    println!("Создан пользователь: {}, {}", user.name, user.age);
}