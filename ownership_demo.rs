// Rust所有权概念演示

fn main() {
    // 1. 基本所有权转移
    println!("=== 基本所有权转移 ===");
    let s1 = String::from("hello");
    let s2 = s1; // 所有权从s1转移到s2，s1不再有效
    // println!("{}", s1); // 这行如果取消注释会报错，因为s1的所有权已被转移
    println!("s2 = {}", s2);

    // 2. 函数中的所有权
    println!("\n=== 函数中的所有权 ===");
    let s3 = String::from("world");
    take_ownership(s3); // s3的所有权转移到函数内部
    // println!("{}", s3); // 这行会报错，因为s3的所有权已被转移

    let x = 5;
    makes_copy(x); // x是基本类型，实现了Copy trait，所以不会转移所有权
    println!("x is still available: {}", x); // 这行可以正常执行

    // 3. 返回值和所有权
    println!("\n=== 返回值和所有权 ===");
    let s4 = gives_ownership(); // 函数返回值的所有权转移给s4
    println!("s4 = {}", s4);

    let s5 = String::from("hello again");
    let s6 = takes_and_gives_back(s5); // s5的所有权转移给函数，函数返回值所有权转移给s6
    println!("s6 = {}", s6);

    // 4. 引用和借用
    println!("\n=== 引用和借用 ===");
    let s7 = String::from("hello");
    let len = calculate_length(&s7); // 通过引用借用s7，不转移所有权
    println!("The length of '{}' is {}.", s7, len); // s7仍然有效

    // 5. 可变引用
    println!("\n=== 可变引用 ===");
    let mut s8 = String::from("hello");
    println!("Before change: {}", s8);
    change(&mut s8); // 通过可变引用修改字符串
    println!("After change: {}", s8);

    // 6. 垂直作用域示例
    println!("\n=== 垂直作用域 ===");
    let s9 = String::from("hello"); // s9进入作用域
    println!("s9 in scope: {}", s9);
    // s9离开作用域，drop函数被调用，内存被释放
}

// 函数获取String的所有权
fn take_ownership(some_string: String) {
    println!("Received string: {}", some_string);
    // some_string在这里离开作用域，调用drop函数，内存被释放
}

// 函数接收基本类型，基本类型实现了Copy trait，所以会复制而不是移动
fn makes_copy(some_integer: i32) {
    println!("Received integer: {}", some_integer);
    // some_integer在这里离开作用域，但因为i32实现了Copy，所以只是复制值
}

// 函数返回String，所有权转移给调用者
fn gives_ownership() -> String {
    let some_string = String::from("hello from function");
    some_string // 返回值的所有权转移给调用者
}

// 函数接收一个String的所有权，然后返回该所有权
fn takes_and_gives_back(a_string: String) -> String {
    a_string // 返回所有权给调用者
}

// 函数接收一个字符串引用，不获取所有权
fn calculate_length(s: &String) -> usize {
    s.len() // 返回长度，但不获取s的所有权
}

// 函数接收一个可变引用，可以修改字符串
fn change(some_string: &mut String) {
    some_string.push_str(", world!");
}