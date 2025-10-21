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

    // Вывод информации о пользователе
    println!("User: {:?}", user);
    
    // Для сохранения в файл будем использовать serde и serde_json
    // Но для простоты в этом файле определим только структуру
}

// Пример функции для сохранения в файл
use std::fs::File;
use std::io::Write;

fn save_user_to_file(user: &User, filename: &str) -> std::io::Result<()> {
    let serialized = format!("Name: {}, Age: {}", user.name, user.age);
    let mut file = File::create(filename)?;
    file.write_all(serialized.as_bytes())?;
    Ok(())
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn test_user_creation() {
        let user = User {
            name: String::from("Bob"),
            age: 25,
        };
        assert_eq!(user.name, "Bob");
        assert_eq!(user.age, 25);
    }
}