// Определение структуры User с полями имя и возраст
struct User {
    name: String,
    age: u32,
}

// Пример создания экземпляра структуры
fn example() {
    let user = User {
        name: String::from("Alice"),
        age: 30,
    };
    
    println!("Пользователь: {}, {}", user.name, user.age);
}