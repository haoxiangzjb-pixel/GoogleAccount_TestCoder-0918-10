// Rust Ownership Demo
// This program demonstrates the three key ownership rules in Rust:

fn main() {
    // Rule 1: Each value in Rust has a variable that's called its owner
    let s1 = String::from("hello");
    println!("s1: {}", s1);

    // Rule 2: There can only be one owner at a time
    let s2 = s1; // s1 is moved to s2, s1 is no longer valid
    // println!("s1: {}", s1); // This would cause a compile error!
    println!("s2: {}", s2);

    // Rule 3: When the owner goes out of scope, the value will be dropped
    {
        let s3 = String::from("world");
        println!("s3: {}", s3);
    } // s3 goes out of scope here and is dropped

    // Demonstrating ownership transfer with functions
    let s4 = String::from("ownership");
    let len = calculate_length(s4); // s4 is moved to the function
    // println!("s4: {}", s4); // This would cause a compile error!
    println!("Length: {}", len);

    // Demonstrating borrowing
    let s5 = String::from("borrowing");
    let len2 = calculate_length_with_borrow(&s5); // s5 is borrowed, not moved
    println!("s5: {} (still available after function call)", s5);
    println!("Length: {}", len2);

    // Demonstrating mutable borrowing
    let mut s6 = String::from("hello");
    println!("Before mutation: {}", s6);
    change_string(&mut s6); // Mutably borrowing s6
    println!("After mutation: {}", s6);
}

// Function that takes ownership of a String
fn calculate_length(s: String) -> usize {
    s.len()
} // s goes out of scope and is dropped

// Function that borrows a String reference
fn calculate_length_with_borrow(s: &String) -> usize {
    s.len()
} // s goes out of scope but nothing happens since it's just a reference

// Function that mutably borrows a string
fn change_string(s: &mut String) {
    s.push_str(", world!");
} // s goes out of scope but nothing happens since it's just a reference

// Additional example showing borrowing rules
fn borrowing_examples() {
    let mut s = String::from("hello");

    // You can have multiple immutable references
    let r1 = &s;
    let r2 = &s;
    println!("{} and {}", r1, r2);
    // r1 and r2 are no longer used after this point

    // But only one mutable reference (and no immutable ones at the same time)
    let r3 = &mut s;
    println!("{}", r3);
    // r3 is no longer used after this point

    // Now we can use immutable references again
    let r4 = &s;
    println!("{}", r4);
}