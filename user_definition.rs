// Определение структуры пользователя
#[derive(Debug, Clone)]
struct User {
    name: String,
    age: u32,
}

// Пример использования структуры
fn example() {
    let user = User {
        name: String::from("John Doe"),
        age: 30,
    };
    
    println!("User: {:?}", user);
}