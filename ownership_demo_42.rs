// Rust Ownership Demonstration
// This file demonstrates the core concepts of ownership in Rust

fn main() {
    println!("=== Rust Ownership Concepts Demo ===\n");

    // 1. Ownership basics
    println!("1. Basic Ownership:");
    let s1 = String::from("hello");
    println!("s1 = {}", s1);
    
    // Moving ownership - s1 is no longer valid after this
    let s2 = s1;  // s1's ownership is moved to s2
    // println!("s1 = {}", s1);  // This would cause a compile error!
    println!("s2 = {}", s2);
    println!("After moving: s1 is no longer valid\n");

    // 2. Function ownership transfer
    println!("2. Ownership Transfer to Function:");
    let s3 = String::from("world");
    println!("Before function call: s3 = {}", s3);
    take_ownership(s3);  // s3's ownership is moved to the function
    // println!("s3 = {}", s3);  // This would cause a compile error!
    println!("After function call: s3 is no longer valid\n");

    // 3. Returning ownership
    println!("3. Returning Ownership from Function:");
    let s4 = String::from("rust");
    println!("Before function call: s4 = {}", s4);
    let s5 = give_ownership(s4);  // s4 is moved to function, then s5 receives it back
    println!("After function call: s5 = {}", s5);
    println!("s4 is no longer valid, but s5 now owns the value\n");

    // 4. References (borrowing)
    println!("4. References (Borrowing):");
    let s6 = String::from("borrowing");
    println!("s6 = {}", s6);
    let len = calculate_length(&s6);  // &s6 creates a reference to s6
    println!("The length of '{}' is {}.", s6, len);
    println!("s6 is still valid after borrowing\n");

    // 5. Mutable references
    println!("5. Mutable References:");
    let mut s7 = String::from("hello");
    println!("Before mutation: s7 = {}", s7);
    change(&mut s7);  // Pass a mutable reference
    println!("After mutation: s7 = {}", s7);
    println!();

    // 6. Demonstrating borrowing rules
    println!("6. Borrowing Rules:");
    let mut s8 = String::from("rules");
    let r1 = &s8; // immutable reference
    let r2 = &s8; // another immutable reference
    println!("r1 = {}, r2 = {}", r1, r2); // This is OK - multiple immutable references
    
    let r3 = &mut s8; // mutable reference
    println!("r3 = {}", r3); // This is OK - one mutable reference
    println!();

    // 7. Scope and ownership
    println!("7. Scope and Ownership:");
    scope_demo();
    println!();
}

// Function that takes ownership of a string
fn take_ownership(some_string: String) {
    println!("Received ownership of: {}", some_string);
    // some_string goes out of scope here and is dropped
}

// Function that gives ownership back
fn give_ownership(mut some_string: String) -> String {
    some_string.push_str(" is awesome");
    some_string  // Return ownership to caller
}

// Function that takes a reference (borrows)
fn calculate_length(s: &String) -> usize {
    s.len()  // s is a reference, so it doesn't take ownership
}          // s goes out of scope, but nothing happens since it doesn't own the value

// Function that modifies through a mutable reference
fn change(some_string: &mut String) {
    some_string.push_str(", world!");
}

// Demonstrates scope and when values are dropped
fn scope_demo() {
    {
        let s = String::from("inner scope");
        println!("In inner scope: {}", s);
    } // s goes out of scope and is dropped here
    
    println!("Exited inner scope, s is no longer valid");
}