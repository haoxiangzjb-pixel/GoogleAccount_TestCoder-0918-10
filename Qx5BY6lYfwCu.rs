// Rust Ownership Concept Demonstration

fn main() {
    println!("=== Rust Ownership Concept Demo ===\n");

    // 1. Ownership basics
    println!("1. Ownership Basics:");
    let s1 = String::from("hello");
    println!("Original string: {}", s1);
    
    // Moving ownership - s1 is no longer valid after this
    let s2 = s1; // s1's ownership is moved to s2
    // println!("s1: {}", s1); // This would cause a compile error!
    println!("s2: {}", s2);
    println!("Ownership of the string moved from s1 to s2\n");

    // 2. Function ownership transfer
    println!("2. Function Ownership Transfer:");
    let s3 = String::from("world");
    println!("Before function call - s3: {}", s3);
    let len = calculate_length(s3); // s3's ownership is moved to the function
    // println!("s3: {}", s3); // This would cause a compile error!
    println!("Length returned: {}", len);
    println!("Ownership transferred to function and value dropped\n");

    // 3. Borrowing (avoiding ownership transfer)
    println!("3. Borrowing (Reference):");
    let s4 = String::from("Rust");
    println!("Original string: {}", s4);
    let len2 = calculate_length_with_reference(&s4); // Borrowing, no ownership transfer
    println!("Length: {}", len2);
    println!("String after function call: {}", s4); // s4 is still valid!
    println!("Borrowing allows using value without transferring ownership\n");

    // 4. Mutable borrowing
    println!("4. Mutable Borrowing:");
    let mut s5 = String::from("Hello");
    println!("Before mutation: {}", s5);
    change_string(&mut s5); // Mutable borrow
    println!("After mutation: {}", s5);
    println!("Mutable borrowing allows modifying the original value\n");

    // 5. Demonstrating borrowing rules
    println!("5. Borrowing Rules:");
    let mut s6 = String::from("Borrowing");
    let r1 = &s6; // immutable borrow
    let r2 = &s6; // immutable borrow
    println!("r1: {}, r2: {} (multiple immutable borrows allowed)", r1, r2);

    let r3 = &mut s6; // mutable borrow
    println!("r3: {} (mutable borrow - immutable borrows must not exist)", r3);
    // println!("r1: {}, r2: {}", r1, r2); // This would cause a compile error!
    println!("Cannot have mutable and immutable borrows at the same time!\n");

    // 6. Dangling reference prevention
    println!("6. Dangling Reference Prevention:");
    let dangle_result = no_dangle();
    println!("Result from no_dangle function: {}", dangle_result);
    println!("Rust prevents dangling references by ensuring values live long enough\n");
}

// Function that takes ownership of a String
fn calculate_length(s: String) -> usize {
    s.len()
    // s goes out of scope here and is dropped
}

// Function that borrows a reference to a String (no ownership transfer)
fn calculate_length_with_reference(s: &String) -> usize {
    s.len()
    // s is just a reference, no ownership, so nothing is dropped
}

// Function that mutably borrows a string
fn change_string(s: &mut String) {
    s.push_str(", World!");
}

// Function that returns a String to avoid dangling reference
fn no_dangle() -> String {
    let s = String::from("no dangling reference here!");
    s // Return the String, moving ownership to the caller
}