// Rust所有权概念演示

fn main() {
    // 1. 基本所有权转移示例
    println!("=== 基本所有权转移 ===");
    let s1 = String::from("hello");
    let s2 = s1; // 所有权从s1转移到s2
    // println!("{}", s1); // 这行会报错，因为s1的所有权已经被转移
    println!("s2: {}", s2);

    // 2. 函数参数的所有权转移
    println!("\n=== 函数参数的所有权转移 ===");
    let s3 = String::from("world");
    take_ownership(s3); // 所有权转移到函数内部
    // println!("{}", s3); // 这行会报错，因为s3的所有权已经被转移

    let x = 5;
    make_copy(x); // 对于Copy类型的值，不会转移所有权
    println!("x is still available: {}", x); // x仍然可用

    // 3. 返回值的所有权
    println!("\n=== 返回值的所有权 ===");
    let s4 = gives_ownership(); // 函数返回值的所有权转移给s4
    let s5 = String::from("hello");
    let s6 = takes_and_gives_back(s5); // s5的所有权转移给函数，函数返回所有权给s6
    // println!("{}", s5); // 这行会报错，因为s5的所有权已经被转移
    println!("s4: {}", s4);
    println!("s6: {}", s6);

    // 4. 引用和借用
    println!("\n=== 引用和借用 ===");
    let s7 = String::from("hello");
    let len = calculate_length(&s7); // 传递引用，不转移所有权
    println!("The length of '{}' is {}.", s7, len); // s7仍然可用

    // 5. 可变引用
    println!("\n=== 可变引用 ===");
    let mut s8 = String::from("hello");
    println!("Before change: {}", s8);
    change(&mut s8); // 传递可变引用
    println!("After change: {}", s8);

    // 6. 悬垂引用示例（注释掉，因为这会产生编译错误）
    // println!("\n=== 悬垂引用 ===");
    // let reference_to_nothing = dangle(); // 这会产生编译错误
}

// 函数获取String的所有权
fn take_ownership(some_string: String) {
    println!("Received string: {}", some_string);
    // some_string在这里离开作用域，值被丢弃
}

// 对于实现了Copy trait的类型，会进行复制而不是移动
fn make_copy(some_integer: i32) {
    println!("Received integer: {}", some_integer);
    // some_integer在这里离开作用域，但因为i32实现了Copy，所以不会被丢弃
}

// 函数返回String的所有权
fn gives_ownership() -> String {
    let some_string = String::from("hello");
    some_string // 返回值的所有权转移给调用者
}

// 函数接收所有权并返回所有权
fn takes_and_gives_back(a_string: String) -> String {
    a_string // 返回所有权给调用者
}

// 使用引用计算字符串长度，不获取所有权
fn calculate_length(s: &String) -> usize {
    s.len() // 通过引用访问值，不获取所有权
} // 引用s离开作用域，但不丢弃引用的值

// 使用可变引用修改字符串
fn change(some_string: &mut String) {
    some_string.push_str(", world"); // 通过可变引用修改值
}

// 这个函数会产生悬垂引用错误（已注释）
// fn dangle() -> &String {
//     let s = String::from("hello");
//     &s // 尝试返回指向s的引用，但s在函数结束时会被丢弃
// }

// 正确的版本是返回所有权
fn no_dangle() -> String {
    let s = String::from("hello");
    s // 返回String的所有权
}