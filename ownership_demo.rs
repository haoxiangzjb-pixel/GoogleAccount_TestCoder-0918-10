// Rust Ownership Concepts Demonstration

fn main() {
    // 1. Ownership basics
    println!("=== Ownership Basics ===");
    let s1 = String::from("hello");
    let s2 = s1; // s1 is moved to s2, s1 is no longer valid
    // println!("{}", s1); // This would cause a compile error!
    println!("s2: {}", s2);

    // 2. Functions and ownership
    println!("\n=== Functions and Ownership ===");
    let s3 = String::from("world");
    take_ownership(s3); // s3 is moved into the function
    // println!("{}", s3); // This would cause a compile error!

    let x = 5;
    make_copy(x); // x is copied (not moved) because it's an integer
    println!("x is still valid after make_copy: {}", x);

    // 3. Return values and ownership
    println!("\n=== Return Values and Ownership ===");
    let s4 = String::from("hello");
    let s5 = gives_ownership(s4); // s4 is moved to the function, returned to s5
    println!("s5: {}", s5);
    // s4 is no longer valid here

    let s6 = String::from("world");
    let s7 = takes_and_gives_back(s6); // s6 is moved to function, returned to s7
    println!("s7: {}", s7);
    // s6 is no longer valid here

    // 4. References and borrowing
    println!("\n=== References and Borrowing ===");
    let s8 = String::from("hello");
    let len = calculate_length(&s8); // &s8 creates a reference to s8
    println!("The length of '{}' is {}.", s8, len); // s8 is still valid

    // 5. Mutable references
    println!("\n=== Mutable References ===");
    let mut s9 = String::from("hello");
    println!("Before change: {}", s9);
    change(&mut s9); // Pass a mutable reference
    println!("After change: {}", s9);

    // 6. Multiple references rules
    println!("\n=== Reference Rules ===");
    let mut s10 = String::from("hello");
    
    {
        let r1 = &mut s10; // First mutable reference
        println!("r1: {}", r1);
    } // r1 goes out of scope

    let r2 = &s10; // Now we can have an immutable reference
    let r3 = &s10; // Multiple immutable references are allowed
    println!("r2: {}, r3: {}", r2, r3);
    
    // But we can't have both mutable and immutable references at the same time
    // let r4 = &mut s10; // This would cause a compile error
    // println!("r4: {}", r4);
}

// Function that takes ownership of a String
fn take_ownership(some_string: String) {
    println!("The string '{}' was moved into this function", some_string);
} // some_string goes out of scope and is dropped

// Function that works with a copy (not move) of a value
fn make_copy(some_integer: i32) {
    println!("The integer {} was copied into this function", some_integer);
} // some_integer goes out of scope, but since i32 implements Copy, nothing special happens

// Function that gives ownership back to the caller
fn gives_ownership() -> String {
    let some_string = String::from("hello from function");
    some_string // Move some_string to the caller
}

// Function that takes and returns ownership
fn takes_and_gives_back(a_string: String) -> String {
    a_string // Return the ownership to the caller
}

// Function that borrows a reference to a String (doesn't take ownership)
fn calculate_length(s: &String) -> usize { // s is a reference to a String
    s.len() // We can use s, but it will not be dropped when this function ends
} // s goes out of scope, but since it doesn't have ownership of what it refers to, nothing happens

// Function that modifies a mutable reference
fn change(some_string: &mut String) {
    some_string.push_str(", world");
}