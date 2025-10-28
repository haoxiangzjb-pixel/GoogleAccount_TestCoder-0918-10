// Rust Ownership Demo
// This program demonstrates the core concepts of Rust ownership:
// 1. Each value has a single owner
// 2. When the owner goes out of scope, the value is dropped
// 3. There can only be one owner at a time

fn main() {
    println!("=== Rust Ownership Demo ===\n");

    // 1. Basic ownership transfer
    println!("1. Basic ownership transfer:");
    let s1 = String::from("hello");
    println!("s1 = {}", s1);
    
    // Moving ownership from s1 to s2
    let s2 = s1;  // s1 is moved to s2, s1 is no longer valid
    // println!("s1 = {}", s1); // This would cause a compile error!
    println!("s2 = {}", s2);
    println!("After moving s1 to s2, s1 is no longer accessible\n");

    // 2. Function ownership transfer
    println!("2. Ownership transfer to function:");
    let s3 = String::from("world");
    println!("Before function call, s3 = {}", s3);
    take_ownership(s3);  // s3's ownership is moved to the function
    // println!("s3 = {}", s3); // This would cause a compile error!
    println!("After function call, s3 is no longer accessible\n");

    // 3. Returning ownership from function
    println!("3. Returning ownership from function:");
    let s4 = String::from("rust");
    println!("Before function call, s4 = {}", s4);
    let s5 = give_ownership(s4);  // s4 is moved to function, which returns ownership to s5
    println!("After function call, s5 = {}", s5);
    println!("s4 is no longer accessible\n");

    // 4. Borrowing (using references)
    println!("4. Borrowing (using references):");
    let s6 = String::from("borrowing");
    println!("s6 = {}", s6);
    let len = calculate_length(&s6);  // &s6 creates a reference to s6 (no ownership transfer)
    println!("The length of '{}' is {}.", s6, len);
    println!("s6 is still accessible after borrowing\n");

    // 5. Mutable borrowing
    println!("5. Mutable borrowing:");
    let mut s7 = String::from("hello");
    println!("Before mutation: {}", s7);
    change(&mut s7);  // &mut allows mutable borrowing
    println!("After mutation: {}", s7);
    println!();
    
    // 6. Demonstrating scope and drop
    println!("6. Scope and automatic cleanup:");
    {
        let s8 = String::from("scoped");
        println!("Inside scope: {}", s8);
    } // s8 goes out of scope here and is automatically dropped
    println!("After scope: s8 is no longer valid\n");

    println!("All examples completed - demonstrating Rust's ownership system!");
}

// Function that takes ownership of a String
fn take_ownership(some_string: String) {
    println!("Function received ownership of: {}", some_string);
    // some_string will be dropped when this function ends
}

// Function that takes a String and returns ownership of it
fn give_ownership(some_string: String) -> String {
    println!("Function received: {}", some_string);
    // Return ownership back to caller
    some_string
}

// Function that borrows a reference to a String (no ownership transfer)
fn calculate_length(s: &String) -> usize {
    s.len()  // We can use s here but don't own it
} // s goes out of scope but nothing happens since we don't own the value

// Function that mutably borrows a string
fn change(some_string: &mut String) {
    some_string.push_str(", world!");  // Modify the borrowed string
}