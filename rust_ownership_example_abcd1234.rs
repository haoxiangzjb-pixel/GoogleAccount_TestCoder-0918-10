// Rust Ownership Demo
// This code demonstrates Rust's ownership system including:
// - Ownership transfer
// - Borrowing (immutable and mutable)
// - Move semantics

fn main() {
    // Example 1: Basic ownership
    println!("=== Example 1: Basic Ownership ===");
    {
        let s1 = String::from("hello");  // s1 owns the string
        println!("s1: {}", s1);
        
        let s2 = s1;  // Ownership is moved from s1 to s2
        // println!("s1: {}", s1);  // This would cause a compile error!
        println!("s2: {}", s2);
        // When this scope ends, s2 is dropped (memory is freed)
    }
    
    // Example 2: Function ownership transfer
    println!("\n=== Example 2: Function Ownership Transfer ===");
    let s3 = String::from("world");
    println!("Before function call: {}", s3);
    
    take_ownership(s3);  // Ownership is moved to the function
    // println!("After function call: {}", s3);  // This would cause a compile error!
    
    let x = 5;  // Integer (Copy type)
    println!("Before function call: x = {}", x);
    make_copy(x);  // x is copied, not moved
    println!("After function call: x = {}", x);  // This works fine!
    
    // Example 3: Returning ownership
    println!("\n=== Example 3: Returning Ownership ===");
    let s4 = String::from("hello");
    let (s5, len) = calculate_length_with_return(s4);
    println!("The length of '{}' is {}.", s5, len);
    
    // Example 4: Borrowing (references)
    println!("\n=== Example 4: Borrowing (References) ===");
    let s6 = String::from("hello");
    let len = calculate_length(&s6);  // Pass a reference
    println!("The length of '{}' is {}.", s6, len);  // s6 is still valid
    
    // Example 5: Mutable borrowing
    println!("\n=== Example 5: Mutable Borrowing ===");
    let mut s7 = String::from("hello");
    println!("Before change: {}", s7);
    change(&mut s7);  // Pass a mutable reference
    println!("After change: {}", s7);
    
    // Example 6: Multiple references rules
    println!("\n=== Example 6: Multiple References Rules ===");
    let mut s8 = String::from("hello");
    
    // Multiple immutable references are allowed
    let r1 = &s8;
    let r2 = &s8;
    println!("r1: {}, r2: {}", r1, r2);
    
    // Now a mutable reference (this makes r1 and r2 invalid)
    let r3 = &mut s8;
    println!("r3: {}", r3);
    // println!("r1: {}, r2: {}", r1, r2);  // This would cause a compile error!
}

// Function that takes ownership of a string
fn take_ownership(some_string: String) {
    println!("The string is: {}", some_string);
    // some_string is dropped here, and the memory is freed
}

// Function that works with a copy of a value
fn make_copy(some_integer: i32) {
    println!("The integer is: {}", some_integer);
    // some_integer goes out of scope, but nothing happens since i32 is Copy
}

// Function that returns ownership along with a calculated value
fn calculate_length_with_return(s: String) -> (String, usize) {
    let length = s.len(); // len() returns the length of a String
    (s, length)
}

// Function that takes a reference to a string (borrowing)
fn calculate_length(s: &String) -> usize {
    s.len()  // s is a reference to a String, so no ownership is transferred
}  // Here, s goes out of scope but nothing happens since it doesn't have ownership

// Function that takes a mutable reference
fn change(some_string: &mut String) {
    some_string.push_str(", world");  // Append to the string
}  // The mutable reference goes out of scope here