fn main() {
    // 基本所有权示例
    println!("=== 基本所有权示例 ===");
    
    // 创建一个字符串
    let s1 = String::from("hello");
    println!("s1: {}", s1);
    
    // 将s1的所有权移动到s2
    let s2 = s1;  // s1的所有权被移动到s2，s1不再有效
    println!("s2: {}", s2);
    // println!("s1: {}", s1); // 这行会报错，因为s1的所有权已被移动
    
    // 函数所有权示例
    println!("\n=== 函数所有权示例 ===");
    
    let s3 = String::from("world");
    println!("s3 before function call: {}", s3);
    
    take_ownership(s3); // s3的所有权被移动到函数中
    // println!("s3 after function call: {}", s3); // 这行会报错
    
    let x = 5; // 整数实现了Copy trait，所以不会移动所有权
    make_copy(x); // x的值被复制，而不是移动
    println!("x after function call: {}", x); // 这行可以正常工作
    
    // 返回值所有权示例
    println!("\n=== 返回值所有权示例 ===");
    
    let s4 = gives_ownership(); // 函数返回所有权
    println!("s4: {}", s4);
    
    let s5 = String::from("rust");
    println!("s5 before function: {}", s5);
    let s6 = takes_and_gives_back(s5); // 传入所有权并返回所有权
    println!("s6 after function: {}", s6);
    
    // 引用和借用示例
    println!("\n=== 引用和借用示例 ===");
    
    let s7 = String::from("hello");
    let len = calculate_length(&s7); // 传递引用，不转移所有权
    println!("The length of '{}' is {}.", s7, len);
    
    // 可变引用示例
    println!("\n=== 可变引用示例 ===");
    
    let mut s8 = String::from("hello");
    println!("s8 before mutation: {}", s8);
    change(&mut s8); // 传递可变引用
    println!("s8 after mutation: {}", s8);
}

// 函数获取所有权
fn take_ownership(some_string: String) {
    println!("some_string in function: {}", some_string);
    // 函数结束时，some_string被丢弃
}

// 函数复制值（对于实现了Copy trait的类型）
fn make_copy(some_integer: i32) {
    println!("some_integer in function: {}", some_integer);
    // 函数结束时，some_integer被丢弃，但原始值不受影响
}

// 函数返回所有权
fn gives_ownership() -> String {
    let some_string = String::from("hello");
    some_string // 返回所有权
}

// 函数接收并返回所有权
fn takes_and_gives_back(a_string: String) -> String {
    a_string // 返回所有权
}

// 函数使用引用（借用）
fn calculate_length(s: &String) -> usize {
    s.len() // 不获取所有权，只是借用
}

// 函数使用可变引用
fn change(some_string: &mut String) {
    some_string.push_str(", world!"); // 修改字符串
}