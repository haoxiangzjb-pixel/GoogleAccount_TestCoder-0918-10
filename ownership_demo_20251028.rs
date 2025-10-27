// Rust所有权概念演示

fn main() {
    // 1. 基本所有权转移示例
    println!("=== 基本所有权转移 ===");
    let s1 = String::from("hello");
    let s2 = s1;  // s1的所有权转移到s2，s1不再有效
    // println!("{}", s1);  // 这行会报错，因为s1的所有权已经转移
    println!("s2 = {}", s2);

    // 2. 函数中的所有权转移
    println!("\n=== 函数中的所有权转移 ===");
    let s3 = String::from("world");
    take_ownership(s3);  // s3的所有权转移到函数内部
    // println!("{}", s3);  // 这行会报错，因为s3的所有权已经转移
    let x = 5;
    make_copy(x);  // 基本类型实现Copy trait，不会转移所有权
    println!("x is still available after make_copy: {}", x);  // x仍然可用

    // 3. 返回值和所有权
    println!("\n=== 返回值和所有权 ===");
    let s4 = String::from("hello");
    let s5 = calculate_length(s4);  // s4的所有权转移给函数，函数返回时所有权转移回s5
    println!("s5 = {}", s5);

    // 4. 引用和借用
    println!("\n=== 引用和借用 ===");
    let s6 = String::from("hello");
    let len = calculate_length_ref(&s6);  // 传递s6的引用，不转移所有权
    println!("The length of '{}' is {}.", s6, len);  // s6仍然有效

    // 5. 可变引用
    println!("\n=== 可变引用 ===");
    let mut s7 = String::from("hello");
    println!("Before change: {}", s7);
    change(&mut s7);  // 传递可变引用
    println!("After change: {}", s7);

    // 6. 悬垂引用示例（注释掉，因为这会导致编译错误）
    // let reference_to_nothing = dangle();
}

// 函数获取String的所有权
fn take_ownership(some_string: String) {
    println!("Got ownership of: {}", some_string);
} // some_string在这里离开作用域，调用drop函数，内存被释放

// 函数获取i32的值，i32实现Copy trait，所以不会转移所有权
fn make_copy(some_integer: i32) {
    println!("Got copy of integer: {}", some_integer);
} // some_integer在这里离开作用域，但因为i32实现Copy，所以不会发生任何特殊的事情

// 函数获取所有权并返回所有权
fn calculate_length(s: String) -> String {
    println!("Length of '{}' is {}", s, s.len());
    s  // 返回String，所有权转移回调用者
}

// 函数使用引用，不获取所有权
fn calculate_length_ref(s: &String) -> usize {  // s是一个引用，不获取所有权
    s.len()  // 可以使用引用访问值，但不拥有它
} // 引用s离开作用域，但因为s没有拥有任何值，所以不需要drop任何东西

// 修改可变引用
fn change(some_string: &mut String) {
    some_string.push_str(", world");
}

// 演示悬垂引用（会导致编译错误）
// fn dangle() -> &String {  // dangle函数返回一个字符串引用
//     let s = String::from("hello");  // 创建一个String
//     &s  // 返回String的引用
// }  // s离开作用域，被删除，返回的引用将指向一个无效的String