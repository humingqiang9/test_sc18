// Определение структуры пользователя
#[derive(Debug, Clone)]
struct User {
    name: String,
    age: u32,
}

fn main() {
    // Создание экземпляра структуры
    let user = User {
        name: String::from("John Doe"),
        age: 30,
    };
    
    // Вывод информации о пользователе
    println!("User: {:?}", user);
    
    // Сохранение в файл с "случайным" именем (с использованием текущего времени)
    use std::fs::File;
    use std::io::Write;
    use std::time::{SystemTime, UNIX_EPOCH};
    
    // Получение текущего времени в секундах с эпохи Unix
    let time = SystemTime::now()
        .duration_since(UNIX_EPOCH)
        .expect("Время до эпохи Unix")
        .as_secs();
    
    let random_filename = format!("user_data_{}.txt", time);
    let mut file = File::create(&random_filename).expect("Не удалось создать файл");
    
    writeln!(file, "Name: {}", user.name).expect("Не удалось записать имя");
    writeln!(file, "Age: {}", user.age).expect("Не удалось записать возраст");
    
    println!("Данные пользователя сохранены в файл: {}", random_filename);
}