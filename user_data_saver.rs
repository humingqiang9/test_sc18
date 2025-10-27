use serde::{Serialize, Deserialize};
use std::fs::File;
use std::io::Write;
use std::time::{SystemTime, UNIX_EPOCH};

// Определение структуры пользователя в Rust
#[derive(Serialize, Deserialize)]
struct User {
    name: String,
    age: u32,
}

fn main() {
    // Пример создания экземпляра структуры
    let user = User {
        name: String::from("Иван"),
        age: 30,
    };
    
    // Генерация случайного имени файла на основе текущего времени
    let now = SystemTime::now()
        .duration_since(UNIX_EPOCH)
        .expect("Time went backwards");
    let random_filename = format!("user_data_{}.json", now.as_secs());
    
    // Сериализация структуры в JSON
    let user_json = serde_json::to_string(&user).expect("Serialization failed");
    
    // Запись JSON в файл
    let mut file = File::create(&random_filename).expect("File creation failed");
    file.write_all(user_json.as_bytes()).expect("Write failed");
    
    println!("Пользователь: {}, возраст: {}", user.name, user.age);
    println!("Данные сохранены в файл: {}", random_filename);
}