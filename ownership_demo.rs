// Rust Ownership Demonstration
// This program shows the three key rules of Rust ownership

fn main() {
    // Rule 1: Each value has a single owner
    let s1 = String::from("hello");
    println!("s1: {}", s1);

    // Rule 2: When the owner goes out of scope, the value is dropped
    {
        let s2 = String::from("world");
        println!("s2: {}", s2);
        // s2 is dropped here when it goes out of scope
    }
    // s2 is no longer valid here

    // Rule 3: Moving values (not copying) - transfer of ownership
    let s3 = String::from("rust");
    let s4 = s3; // s3's ownership is moved to s4
    // println!("s3: {}", s3); // This would cause a compile error!
    println!("s4: {}", s4);

    // Cloning to create a new independent copy
    let s5 = String::from("ownership");
    let s6 = s5.clone(); // Creates a deep copy
    println!("s5: {}, s6: {}", s5, s6); // Both are valid

    // Demonstrating function ownership transfer
    let s7 = String::from("function");
    let len = calculate_length(s7); // s7 is moved to the function
    // println!("s7: {}", s7); // This would cause a compile error!
    println!("Length is: {}", len);

    // Borrowing example - using references to avoid taking ownership
    let s8 = String::from("borrowing");
    let len2 = calculate_length_with_borrow(&s8); // &s8 creates a reference
    println!("s8: {}, length: {}", s8, len2); // s8 is still valid
}

// Function that takes ownership of a String
fn calculate_length(s: String) -> usize {
    s.len() // s is dropped when this function ends
}

// Function that borrows a reference to a String (doesn't take ownership)
fn calculate_length_with_borrow(s: &String) -> usize {
    s.len() // s is not dropped since we only borrowed it
}