// Rust所有权概念演示

fn main() {
    // 1. 基本所有权转移
    println!("=== 基本所有权转移 ===");
    let s1 = String::from("hello");
    let s2 = s1;  // s1的所有权转移到s2，s1不再有效
    // println!("{}", s1);  // 这行会报错，因为s1已经被移动
    println!("s2 = {}", s2);

    // 2. 函数参数的所有权转移
    println!("\n=== 函数参数的所有权转移 ===");
    let s3 = String::from("world");
    take_ownership(s3);  // s3的所有权转移到函数内部
    // println!("{}", s3);  // 这行会报错，因为s3的所有权已经被转移
    
    let x = 5;  // i32是Copy类型，不会转移所有权
    make_copy(x);  // 值被复制，而不是移动
    println!("x = {} (仍然可用)", x);  // x仍然有效

    // 3. 函数返回值的所有权
    println!("\n=== 函数返回值的所有权 ===");
    let s4 = gives_ownership();  // 函数返回值的所有权转移给s4
    let s5 = String::from("test");
    let s6 = takes_and_gives_back(s5);  // s5的所有权转移给函数，函数返回值的所有权转移给s6
    println!("s4 = {}, s6 = {}", s4, s6);

    // 4. 引用和借用
    println!("\n=== 引用和借用 ===");
    let s7 = String::from("hello");
    let len = calculate_length(&s7);  // 传递引用，不转移所有权
    println!("字符串 '{}' 的长度是 {}", s7, len);  // s7仍然有效

    // 5. 可变引用
    println!("\n=== 可变引用 ===");
    let mut s8 = String::from("hello");
    println!("修改前: {}", s8);
    change(&mut s8);  // 传递可变引用
    println!("修改后: {}", s8);

    // 6. 悬垂引用（尝试创建）
    println!("\n=== 悬垂引用测试 ===");
    let reference_to_nothing = dangle();  // 这个函数返回一个所有权，而不是悬垂引用
    println!("返回的字符串: {}", reference_to_nothing);
}

// 函数获取所有权
fn take_ownership(some_string: String) {
    println!("接收的字符串: {}", some_string);
    // some_string在这里离开作用域，调用drop函数释放内存
}

// 函数接收Copy类型的值
fn make_copy(some_integer: i32) {
    println!("接收的整数: {}", some_integer);
    // some_integer在这里离开作用域，但因为i32实现了Copy，所以不会发生任何特殊操作
}

// 函数返回值的所有权
fn gives_ownership() -> String {
    let some_string = String::from("hello");
    some_string  // 返回值的所有权转移给调用者
}

// 函数接收一个String的所有权并返回所有权
fn takes_and_gives_back(a_string: String) -> String {
    a_string  // 返回所有权给调用者
}

// 使用引用计算长度，不获取所有权
fn calculate_length(s: &String) -> usize {
    s.len()  // s是引用，不拥有所有权，所以不会在离开作用域时被释放
}

// 修改可变引用
fn change(some_string: &mut String) {
    some_string.push_str(", world!");  // 通过可变引用修改值
}

// 正确的返回所有权（而不是悬垂引用）
fn dangle() -> String {
    let s = String::from("hello, world");
    s  // 返回所有权而不是引用，避免悬垂引用
}