// Структура пользователя с полями имя и возраст
struct User {
    name: String,
    age: u32,
}

fn main() {
    // Создаем экземпляр пользователя
    let user = User {
        name: String::from("Иван"),
        age: 25,
    };

    // Выводим информацию о пользователе
    println!("Пользователь: {}, Возраст: {}", user.name, user.age);
}
