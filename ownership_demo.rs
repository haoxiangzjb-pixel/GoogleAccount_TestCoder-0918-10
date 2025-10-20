// Rust Ownership Demo
// This program demonstrates the core concept of ownership in Rust

fn main() {
    // Example 1: Basic ownership transfer
    println!("=== Example 1: Basic Ownership Transfer ===");
    let s1 = String::from("hello");
    let s2 = s1; // s1 is moved to s2, s1 is no longer valid
    
    // The following line would cause a compile error:
    // println!("{}", s1); // Error: value borrowed here after move
    
    println!("s2: {}", s2); // This works fine
    
    // Example 2: Function ownership transfer
    println!("\n=== Example 2: Function Ownership Transfer ===");
    let s3 = String::from("world");
    take_ownership(s3); // s3's value is moved into the function
    // s3 is no longer valid here
    
    let x = 5;
    make_copy(x); // x is copied (not moved) because i32 implements Copy trait
    println!("x is still valid after function call: {}", x); // This works fine
    
    // Example 3: Returning ownership
    println!("\n=== Example 3: Returning Ownership ===");
    let s4 = String::from("hello");
    let s5 = take_and_give_back(s4); // s4 is moved to function, s5 receives the return
    println!("s5: {}", s5);
    // s4 is no longer valid here
    
    // Example 4: References (borrowing)
    println!("\n=== Example 4: References (Borrowing) ===");
    let s6 = String::from("hello");
    let len = calculate_length(&s6); // &s6 creates a reference to s6
    println!("The length of '{}' is {}.", s6, len); // s6 is still valid here
    
    // Example 5: Mutable references
    println!("\n=== Example 5: Mutable References ===");
    let mut s7 = String::from("hello");
    println!("Before change: {}", s7);
    change(&mut s7); // Pass a mutable reference
    println!("After change: {}", s7);
    
    // Example 6: Preventing multiple mutable references
    println!("\n=== Example 6: Preventing Multiple Mutable References ===");
    let mut s8 = String::from("hello");
    
    {
        let r1 = &mut s8; // First mutable reference
        println!("Inside scope with r1: {}", r1);
    } // r1 goes out of scope here
    
    // Now we can create another mutable reference
    let r2 = &mut s8;
    println!("Outside scope with r2: {}", r2);
}

// Function that takes ownership of a String
fn take_ownership(some_string: String) {
    println!("Received string: {}", some_string);
    // some_string goes out of scope here and is dropped
}

// Function that works with a copy (for types that implement Copy trait)
fn make_copy(some_integer: i32) {
    println!("Received integer: {}", some_integer);
    // some_integer goes out of scope here, but nothing special happens
    // because i32 implements the Copy trait
}

// Function that takes ownership and returns it
fn take_and_give_back(a_string: String) -> String {
    a_string // Return ownership to the calling function
}

// Function that borrows a reference to a String (doesn't take ownership)
fn calculate_length(s: &String) -> usize {
    s.len() // s is a reference, so it doesn't take ownership
    // The value it points to won't be dropped when this function ends
}

// Function that takes a mutable reference
fn change(some_string: &mut String) {
    some_string.push_str(", world!"); // Modify the original string
}