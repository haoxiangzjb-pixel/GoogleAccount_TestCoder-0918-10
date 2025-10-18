// Rust Ownership Demonstration
// This code shows how Rust's ownership system works with examples

fn main() {
    println!("=== Rust Ownership Demonstration ===\n");

    // Example 1: Basic ownership transfer
    println!("1. Basic ownership transfer:");
    let s1 = String::from("hello");
    println!("s1 = {}", s1);
    
    let s2 = s1; // s1's ownership is moved to s2
    // println!("s1 = {}", s1); // This would cause a compile error!
    println!("s2 = {}", s2);
    println!("After moving s1 to s2, s1 is no longer valid\n");

    // Example 2: Ownership with functions
    println!("2. Ownership with functions:");
    let s3 = String::from("world");
    println!("Before function call - s3 = {}", s3);
    
    take_ownership(s3); // s3's ownership is moved to the function
    // println!("After function call - s3 = {}", s3); // This would cause a compile error!
    
    let x = 5; // Integer types implement Copy trait, so they behave differently
    println!("Before function call - x = {}", x);
    make_copy(x); // x is copied, not moved
    println!("After function call - x = {}", x); // This works fine
    println!("");

    // Example 3: Functions returning values
    println!("3. Functions returning values:");
    let s4 = gives_ownership(); // Function gives ownership to s4
    println!("s4 received ownership: {}", s4);
    
    let s5 = String::from("test");
    println!("s5 = {}", s5);
    let s6 = takes_and_gives_back(s5); // s5 is moved to function, then ownership returned to s6
    println!("s6 = {}", s6);
    println!("");

    // Example 4: References and borrowing
    println!("4. References and borrowing:");
    let s7 = String::from("Hello");
    let len = calculate_length(&s7); // Pass a reference, not ownership
    println!("The length of '{}' is {}.", s7, len); // s7 is still valid here
    println!("");

    // Example 5: Mutable references
    println!("5. Mutable references:");
    let mut s8 = String::from("Hello");
    println!("Before mutation: {}", s8);
    change(&mut s8); // Pass a mutable reference
    println!("After mutation: {}", s8);
    println!("");

    // Example 6: Demonstrating borrowing rules
    println!("6. Borrowing rules - multiple immutable references:");
    let s9 = String::from("Hello");
    let r1 = &s9; // No problem
    let r2 = &s9; // No problem
    println!("r1: {}, r2: {}", r1, r2);
    
    println!("Now trying mutable reference:");
    let mut s10 = String::from("Hello");
    let r3 = &mut s10; // Mutable reference
    r3.push_str(", world!");
    println!("r3: {}", r3);
}

// Function that takes ownership of a string
fn take_ownership(some_string: String) {
    println!("The string '{}' was moved to this function and will be dropped here", some_string);
}

// Function that works with a copy (not move) because integers implement Copy trait
fn make_copy(some_integer: i32) {
    println!("The integer {} was copied to this function", some_integer);
}

// Function that gives ownership to the caller
fn gives_ownership() -> String {
    let some_string = String::from("I was created in gives_ownership");
    some_string // Move some_string to the calling function
}

// Function that takes ownership and returns it
fn takes_and_gives_back(a_string: String) -> String {
    a_string // Return ownership to the calling function
}

// Function that takes a reference (borrowing)
fn calculate_length(s: &String) -> usize {
    s.len() // s is a reference to a String, so it doesn't take ownership
}

// Function that modifies through a mutable reference
fn change(some_string: &mut String) {
    some_string.push_str(", world");
}