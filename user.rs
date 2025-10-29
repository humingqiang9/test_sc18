use std::fs::File;
use std::io::Write;
use serde::{Serialize, Deserialize};
use rand::{distributions::Alphanumeric, Rng};

#[derive(Serialize, Deserialize, Debug)]
struct User {
    name: String,
    age: u32,
}

fn main() {
    // Create a new user
    let user = User {
        name: String::from("Alice"),
        age: 30,
    };

    // Generate a random filename
    let random_filename: String = rand::thread_rng()
        .sample_iter(&Alphanumeric)
        .take(10)
        .map(char::from)
        .collect();
    
    let filename = format!("{}.txt", random_filename);
    
    // Serialize the user struct to a string
    let user_data = format!("User {{ name: \"{}\", age: {} }}", user.name, user.age);
    
    // Write to the file
    let mut file = File::create(&filename).expect("Unable to create file");
    file.write_all(user_data.as_bytes()).expect("Unable to write to file");
    
    println!("User data saved to file: {}", filename);
    println!("User data: {}", user_data);
}