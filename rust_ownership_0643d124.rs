// Rust 所有权 (Ownership) 概念演示

fn main() {
    println!("=== Rust 所有权概念演示 ===\n");

    // 1. 所有权基本规则
    println!("1. 所有权基本规则:");
    {
        let s = String::from("hello"); // s 拥有这个字符串
        println!("   s = {}", s);
        // 当 s 离开作用域时，Rust 会自动调用 drop 释放内存
    } // s 在这里离开作用域，内存被释放

    // 2. 移动 (Move)
    println!("\n2. 移动 (Move):");
    let s1 = String::from("hello");
    let s2 = s1; // 所有权从 s1 移动到 s2，s1 不再有效
    // println!("{}", s1); // 这行会编译错误！
    println!("   s2 = {} (s1 已失效)", s2);

    // 3. 克隆 (Clone) - 深拷贝
    println!("\n3. 克隆 (Clone) - 深拷贝:");
    let s3 = String::from("world");
    let s4 = s3.clone(); // 显式深拷贝，s3 和 s4 各自拥有数据
    println!("   s3 = {}, s4 = {}", s3, s4);

    // 4. Copy trait - 栈上数据的拷贝
    println!("\n4. Copy trait - 栈上数据的拷贝:");
    let x = 5;
    let y = x; // i32 实现了 Copy trait，x 仍然有效
    println!("   x = {}, y = {}", x, y);

    // 5. 所有权与函数
    println!("\n5. 所有权与函数:");
    let s5 = String::from("function");
    takes_ownership(s5); // s5 的所有权传递给函数
    // println!("{}", s5); // 这行会编译错误！

    let s6 = String::from("borrow");
    borrows(&s6); // 借用 s6，不转移所有权
    println!("   s6 仍然有效: {}", s6);

    // 6. 可变借用
    println!("\n6. 可变借用:");
    let mut s7 = String::from("mutable");
    change(&mut s7);
    println!("   修改后: {}", s7);

    // 7. 借用规则
    println!("\n7. 借用规则:");
    println!("   - 同一时间只能有一个可变引用");
    println!("   - 可以有多个不可变引用");
    println!("   - 引用必须始终有效");

    println!("\n=== 演示结束 ===");
}

// 这个函数获取 String 的所有权
fn takes_ownership(some_string: String) {
    println!("   函数内: {}", some_string);
} // some_string 离开作用域，内存被释放

// 这个函数借用 String，不获取所有权
fn borrows(some_string: &String) {
    println!("   借用: {}", some_string);
}

// 这个函数通过可变引用来修改 String
fn change(some_string: &mut String) {
    some_string.push_str(" modified");
}
