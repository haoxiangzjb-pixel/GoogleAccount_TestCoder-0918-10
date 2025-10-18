// Тесты для структуры User
use std::fs;
use std::path::Path;

// Определение структуры User (для тестов)
#[derive(Debug, Clone)]
struct User {
    name: String,
    age: u32,
}

impl User {
    fn new(name: String, age: u32) -> Self {
        User { name, age }
    }
    
    fn save_to_file(&self) -> Result<String, std::io::Error> {
        use std::fs::File;
        use std::io::Write;
        use std::time::{SystemTime, UNIX_EPOCH};
        use rand::Rng;

        let now = SystemTime::now()
            .duration_since(UNIX_EPOCH)
            .expect("Time went backwards")
            .as_nanos();
        let mut rng = rand::thread_rng();
        let random_suffix = rng.gen::<u32>();
        let filename = format!("user_data_test_{}_{}.txt", now, random_suffix);

        let mut file = File::create(&filename)?;
        writeln!(file, "Имя: {}", self.name)?;
        writeln!(file, "Возраст: {}", self.age)?;

        Ok(filename)
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn test_user_creation() {
        let user = User::new("Алексей".to_string(), 30);
        
        assert_eq!(user.name, "Алексей");
        assert_eq!(user.age, 30);
    }

    #[test]
    fn test_user_save_to_file() {
        let user = User::new("Мария".to_string(), 25);
        
        let filename = user.save_to_file().expect("Не удалось сохранить файл");
        
        // Проверяем, что файл существует
        assert!(Path::new(&filename).exists());
        
        // Читаем содержимое файла и проверяем
        let contents = fs::read_to_string(&filename).expect("Не удалось прочитать файл");
        assert!(contents.contains("Имя: Мария"));
        assert!(contents.contains("Возраст: 25"));
        
        // Удаляем файл после теста
        fs::remove_file(&filename).expect("Не удалось удалить файл");
    }

    #[test]
    fn test_different_ages() {
        let young_user = User::new("Анна".to_string(), 18);
        let old_user = User::new("Иван".to_string(), 65);
        
        assert_eq!(young_user.age, 18);
        assert_eq!(old_user.age, 65);
    }

    #[test]
    fn test_long_name() {
        let long_name = "ДлинноеИмяПользователяДляТестирования".to_string();
        let user = User::new(long_name.clone(), 40);
        
        assert_eq!(user.name, long_name);
    }
}