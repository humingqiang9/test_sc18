// Rust Ownership Demonstration
// This code shows how Rust's ownership system works with examples

fn main() {
    println!("=== Rust Ownership Demo ===\n");

    // Example 1: Basic ownership transfer
    println!("1. Basic ownership transfer:");
    let s1 = String::from("hello");
    println!("s1 = {}", s1);

    let s2 = s1; // s1's ownership is moved to s2
    // println!("s1 = {}", s1); // This would cause a compile error!
    println!("s2 = {}", s2);
    println!("After move: s1 is no longer valid\n");

    // Example 2: Function ownership transfer
    println!("2. Function ownership transfer:");
    let s3 = String::from("world");
    println!("Before function call: s3 = {}", s3);

    takes_ownership(s3); // s3's ownership is moved to the function
    // println!("s3 = {}", s3); // This would cause a compile error!

    let x = 5; // Integer types implement Copy trait
    println!("Before function call: x = {}", x);
    makes_copy(x); // x is copied, not moved
    println!("After function call: x = {} (still valid)\n", x);

    // Example 3: Returning ownership
    println!("3. Returning ownership:");
    let s4 = String::from("hello");
    println!("Original string: s4 = {}", s4);
    
    let s5 = takes_and_returns_ownership(s4); // s4 is moved to function, s5 gets ownership
    println!("After function: s5 = {}", s5);
    // println!("s4 = {}", s4); // This would cause a compile error!
    println!();

    // Example 4: References and borrowing
    println!("4. References and borrowing:");
    let s6 = String::from("Rust");
    let len = calculate_length(&s6); // &s6 creates a reference to s6
    println!("The length of '{}' is {}.", s6, len); // s6 is still valid here
    println!();

    // Example 5: Mutable references
    println!("5. Mutable references:");
    let mut s7 = String::from("hello");
    println!("Before mutation: s7 = {}", s7);
    change(&mut s7); // Pass mutable reference
    println!("After mutation: s7 = {}", s7);
    println!();

    // Example 6: Multiple references rules
    println!("6. Reference borrowing rules:");
    let mut s8 = String::from("hello");
    
    {
        let r1 = &mut s8; // First mutable reference
        println!("First mutable reference: {}", r1);
    } // r1 goes out of scope
    
    let r2 = &s8; // Now we can create an immutable reference
    let r3 = &s8; // Multiple immutable references are allowed
    println!("Immutable references: {} and {}", r2, r3);
    
    let r4 = &mut s8; // Now we can create a mutable reference again
    println!("Second mutable reference: {}", r4);
    println!();
}

// Function that takes ownership of a String
fn takes_ownership(some_string: String) {
    println!("Received ownership of: {}", some_string);
    // some_string goes out of scope here and is dropped
}

// Function that copies an integer (Copy trait)
fn makes_copy(some_integer: i32) {
    println!("Received copy of integer: {}", some_integer);
    // some_integer goes out of scope, but since it implements Copy, nothing special happens
}

// Function that takes and returns ownership
fn takes_and_returns_ownership(a_string: String) -> String {
    println!("Function received: {}", a_string);
    a_string // Return ownership to caller
}

// Function that borrows a reference (doesn't take ownership)
fn calculate_length(s: &String) -> usize {
    s.len() // s is a reference, so it doesn't take ownership
} // s goes out of scope, but since it doesn't have ownership, nothing happens

// Function that takes a mutable reference
fn change(some_string: &mut String) {
    some_string.push_str(", world!"); // Can modify because it's a mutable reference
}