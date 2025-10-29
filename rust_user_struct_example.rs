// Простой пример структуры User в Rust без внешних зависимостей
struct User {
    name: String,
    age: u32,
}

// Функция для создания нового пользователя
fn create_user(name: String, age: u32) -> User {
    User { name, age }
}

// Основная функция
fn main() {
    // Создаем экземпляр структуры User
    let user = create_user("Alice".to_string(), 30);
    
    // Выводим информацию о пользователе
    println!("User name: {}", user.name);
    println!("User age: {}", user.age);
}