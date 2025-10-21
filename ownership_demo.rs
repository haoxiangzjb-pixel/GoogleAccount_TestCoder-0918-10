// Rust所有权概念演示

fn main() {
    // 1. 基本所有权示例
    println!("=== 基本所有权示例 ===");
    let s1 = String::from("hello");
    let s2 = s1; // s1的所有权转移到s2，s1不再有效
    
    // 注意：下面这行如果取消注释会报错，因为s1已经不再有效
    // println!("s1: {}", s1); // 会报错！
    println!("s2: {}", s2); // 正确：s2拥有字符串的所有权

    // 2. 函数中的所有权转移
    println!("\n=== 函数中的所有权转移 ===");
    let s3 = String::from("world");
    take_ownership(s3); // s3的所有权转移到函数内部
    // println!("s3: {}", s3); // 会报错！s3不再有效

    let x = 5;
    make_copy(x); // 对于Copy类型，会进行复制而不是移动
    println!("x: {}", x); // 正确：x仍然是有效的

    // 3. 返回值的所有权
    println!("\n=== 返回值的所有权 ===");
    let s4 = gives_ownership(); // 函数返回所有权给s4
    println!("s4: {}", s4);
    
    let s5 = String::from("rust");
    let s6 = takes_and_gives_back(s5); // s5的所有权转移到函数，然后返回给s6
    println!("s6: {}", s6);

    // 4. 引用和借用
    println!("\n=== 引用和借用 ===");
    let s7 = String::from("hello");
    let len = calculate_length(&s7); // 通过引用借用s7，不转移所有权
    println!("The length of '{}' is {}.", s7, len); // s7仍然有效

    // 5. 可变引用
    println!("\n=== 可变引用 ===");
    let mut s8 = String::from("hello");
    println!("Before change: {}", s8);
    change(&mut s8); // 通过可变引用修改值
    println!("After change: {}", s8);

    // 6. 悬垂引用（注释掉以避免编译错误）
    // println!("\n=== 悬垂引用（演示错误） ===");
    // let reference_to_nothing = dangle(); // 这会导致编译错误
}

// 函数获取所有权
fn take_ownership(some_string: String) {
    println!("函数内部接收到: {}", some_string);
    // 函数结束时，some_string被丢弃，内存被释放
}

// 函数处理Copy类型（如整数）
fn make_copy(some_integer: i32) {
    println!("函数内部接收到: {}", some_integer);
    // some_integer被复制，原值仍然有效
}

// 函数返回所有权
fn gives_ownership() -> String {
    let some_string = String::from("hello from function");
    some_string // 返回字符串的所有权
}

// 函数接收所有权并返回所有权
fn takes_and_gives_back(a_string: String) -> String {
    a_string // 返回所有权
}

// 使用引用（借用）而不获取所有权
fn calculate_length(s: &String) -> usize {
    s.len() // 通过引用访问，不获取所有权
}

// 使用可变引用修改值
fn change(some_string: &mut String) {
    some_string.push_str(", world!");
}

// 这个函数会导致悬垂引用错误（已注释）
// fn dangle() -> &String {
//     let s = String::from("hello");
//     &s // 尝试返回指向局部变量的引用，这会导致错误
// }

// 正确的版本应该是返回String而不是引用
fn no_dangle() -> String {
    let s = String::from("hello");
    s // 返回所有权而不是引用
}