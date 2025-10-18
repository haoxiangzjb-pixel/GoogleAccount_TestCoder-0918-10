// Rust所有权概念演示
// 这个程序展示了Rust的所有权系统如何工作

fn main() {
    // 1. 基本所有权概念
    println!("=== 基本所有权概念 ===");
    {
        let s = String::from("hello"); // s进入作用域
        println!("s = {}", s);
        // s离开作用域，String的drop方法被调用，内存被释放
    } // s在这里被丢弃

    // 2. 移动语义 (Move Semantics)
    println!("\n=== 移动语义 ===");
    let s1 = String::from("hello");
    let s2 = s1; // s1的所有权被移动到s2，s1不再有效
    // println!("{}", s1); // 这行会报错，因为s1不再有效
    println!("s2 = {}", s2);

    // 3. 克隆 (Clone)
    println!("\n=== 克隆 ===");
    let s3 = String::from("hello");
    let s4 = s3.clone(); // 创建s3的深拷贝
    println!("s3 = {}, s4 = {}", s3, s4); // 两个变量都有效

    // 4. 函数中的所有权
    println!("\n=== 函数中的所有权 ===");
    let s5 = String::from("hello");
    takes_ownership(s5); // s5的所有权被移动到函数中
    // println!("{}", s5); // 这行会报错，因为s5不再有效

    let x = 5;
    makes_copy(x); // i32实现了Copy trait，所以这里只是复制
    println!("x = {} (x仍然有效，因为i32实现了Copy)", x);

    // 5. 返回值和作用域
    println!("\n=== 返回值和作用域 ===");
    let s6 = gives_ownership(); // gives_ownership将所有权返回给s6
    println!("s6 = {}", s6);

    let s7 = String::from("hello");
    let s8 = takes_and_gives_back(s7); // 传递所有权并返回
    println!("s8 = {}", s8);

    // 6. 引用和借用
    println!("\n=== 引用和借用 ===");
    let s9 = String::from("hello");
    let len = calculate_length(&s9); // 传递引用，不转移所有权
    println!("The length of '{}' is {}.", s9, len); // s9仍然有效

    // 7. 可变引用
    println!("\n=== 可变引用 ===");
    let mut s10 = String::from("hello");
    println!("Before: {}", s10);
    change_string(&mut s10); // 传递可变引用
    println!("After: {}", s10);

    // 8. 悬垂引用 (Dangling References) - 演示Rust如何防止悬垂引用
    println!("\n=== 悬垂引用安全 ===");
    let reference_to_nothing = dangle_safe();
    println!("Returned string: {}", reference_to_nothing);
}

// 这个函数获取String的所有权
fn takes_ownership(some_string: String) {
    println!("Received string: {}", some_string);
    // some_string在这里离开作用域，值被丢弃(drop)和清理
}

// 这个函数接收一个Copy类型的值，不会转移所有权
fn makes_copy(some_integer: i32) {
    println!("Received integer: {}", some_integer);
    // some_integer在这里离开作用域，但因为i32实现了Copy，所以不会被drop
}

// 这个函数返回String的所有权
fn gives_ownership() -> String {
    let some_string = String::from("hello from function");
    some_string // 返回some_string的所有权
}

// 这个函数接收一个String的所有权并返回所有权
fn takes_and_gives_back(a_string: String) -> String {
    a_string // 返回所有权
}

// 这个函数接收一个String的引用，不获取所有权
fn calculate_length(s: &String) -> usize {
    s.len() // 返回字符串的长度，不获取所有权
} // s是引用，所以它指向的值不会被drop

// 这个函数接收一个可变引用
fn change_string(some_string: &mut String) {
    some_string.push_str(", world"); // 修改字符串
}

// 正确的函数：返回所有权而不是引用
fn dangle_safe() -> String {
    let s = String::from("hello");
    s // 返回String的所有权，而不是返回对局部变量的引用
}

// 这是一个会产生编译错误的函数（已注释），用于演示悬垂引用
/*
fn dangle() -> &String { // dangle返回一个字符串引用
    let s = String::from("hello"); // s是局部变量
    &s // 返回对s的引用，但s在函数结束时被销毁
} // 这会导致悬垂引用，Rust不允许这样做
*/