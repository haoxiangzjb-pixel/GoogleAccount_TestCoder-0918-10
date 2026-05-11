// Rust 所有权（Ownership）概念演示

fn main() {
    println!("=== Rust 所有权概念演示 ===\n");

    // 1. 所有权基本规则
    println!("1. 所有权基本规则：");
    {
        let s = String::from("hello"); // s 拥有这个字符串数据
        println!("   s = {}", s);
        // 当 s 离开作用域时，Rust 会自动调用 drop 释放内存
    }
    // println!("{}", s); // 错误：s 已离开作用域，无法使用

    // 2. 移动语义（Move）
    println!("\n2. 移动语义（所有权转移）：");
    let s1 = String::from("hello");
    let s2 = s1; // 所有权从 s1 移动到 s2，s1 不再有效
    // println!("{}", s1); // 错误：s1 的所有权已转移
    println!("   s2 = {} (s1 的所有权已转移给 s2)", s2);

    // 3. Clone - 深拷贝
    println!("\n3. Clone 深拷贝：");
    let s3 = String::from("world");
    let s4 = s3.clone(); // 显式深拷贝，s3 和 s4 各自拥有独立数据
    println!("   s3 = {}, s4 = {} (两者独立)", s3, s4);

    // 4. Copy trait - 栈上数据的拷贝
    println!("\n4. Copy trait（栈上数据自动拷贝）：");
    let x = 5;
    let y = x; // i32 实现了 Copy trait，x 仍然可用
    println!("   x = {}, y = {} (i32 是 Copy 类型)", x, y);

    // 5. 函数与所有权
    println!("\n5. 函数与所有权：");
    let s5 = String::from("function_test");
    println!("   调用前: s5 = {}", s5);
    takes_ownership(s5); // 所有权转移给函数
    // println!("{}", s5); // 错误：s5 的所有权已转移

    let s6 = String::from("borrow_test");
    println!("   调用前: s6 = {}", s6);
    borrows(&s6); // 借用，不转移所有权
    println!("   调用后: s6 = {} (仍可访问)", s6);

    // 6. 可变借用
    println!("\n6. 可变借用：");
    let mut s7 = String::from("mutable");
    println!("   修改前: s7 = {}", s7);
    change(&mut s7);
    println!("   修改后: s7 = {}", s7);

    // 7. 借用规则
    println!("\n7. 借用规则：");
    let s8 = String::from("rules");
    let r1 = &s8; // 不可变借用
    let r2 = &s8; // 可以有多个不可变借用
    println!("   r1 = {}, r2 = {} (多个不可变借用允许)", r1, r2);
    // let r3 = &mut s8; // 错误：存在不可变借用时不能有可变借用

    println!("\n=== 演示结束 ===");
}

// 获取 String 所有权的函数
fn takes_ownership(some_string: String) {
    println!("   函数内: some_string = {}", some_string);
    // some_string 在这里离开作用域并被释放
}

// 借用 String 的函数
fn borrows(some_string: &String) {
    println!("   函数内: some_string = {}", some_string);
    // 不获取所有权，some_string 在函数结束后仍有效
}

// 可变借用并修改
fn change(some_string: &mut String) {
    some_string.push_str(" modified");
}
