# Примеры использования структуры User

## Базовое использование

```rust
struct User {
    name: String,
    age: u32,
}

fn main() {
    let user = User {
        name: String::from("Алексей"),
        age: 30,
    };
    
    println!("Имя: {}, Возраст: {}", user.name, user.age);
}
```

## Использование с вектором пользователей

```rust
struct User {
    name: String,
    age: u32,
}

fn main() {
    let users = vec![
        User {
            name: String::from("Алексей"),
            age: 30,
        },
        User {
            name: String::from("Мария"),
            age: 25,
        },
        User {
            name: String::from("Иван"),
            age: 35,
        },
    ];
    
    for user in &users {
        println!("Имя: {}, Возраст: {}", user.name, user.age);
    }
}
```

## Сохранение нескольких пользователей в файлы

```rust
use std::fs::File;
use std::io::Write;
use std::time::{SystemTime, UNIX_EPOCH};
use rand::Rng;

struct User {
    name: String,
    age: u32,
}

fn save_user_to_file(user: &User) -> std::io::Result<String> {
    let now = SystemTime::now()
        .duration_since(UNIX_EPOCH)
        .expect("Time went backwards")
        .as_nanos();
    let mut rng = rand::thread_rng();
    let random_suffix = rng.gen::<u32>();
    let filename = format!("user_data_{}_{}.txt", now, random_suffix);

    let mut file = File::create(&filename)?;
    writeln!(file, "Имя: {}", user.name)?;
    writeln!(file, "Возраст: {}", user.age)?;

    Ok(filename)
}

fn main() {
    let users = vec![
        User {
            name: String::from("Алексей"),
            age: 30,
        },
        User {
            name: String::from("Мария"),
            age: 25,
        },
    ];

    for user in &users {
        match save_user_to_file(user) {
            Ok(filename) => println!("Данные пользователя сохранены в файл: {}", filename),
            Err(e) => eprintln!("Ошибка при сохранении пользователя: {}", e),
        }
    }
}
```

## Реализация трейтов для структуры User

```rust
use std::fmt;

#[derive(Debug, Clone)]
struct User {
    name: String,
    age: u32,
}

impl fmt::Display for User {
    fn fmt(&self, f: &mut fmt::Formatter<'_>) -> fmt::Result {
        write!(f, "Пользователь: {} ({} лет)", self.name, self.age)
    }
}

fn main() {
    let user = User {
        name: String::from("Алексей"),
        age: 30,
    };
    
    println!("{}", user); // Использует трейт Display
    println!("{:?}", user); // Использует трейт Debug
}
```