fn main() {
    // 基本的所有权演示
    println!("=== 基本所有权演示 ===");
    
    // 创建一个字符串
    let s1 = String::from("hello");
    println!("s1: {}", s1);
    
    // 将s1移动到s2 - 这里发生了所有权转移
    let s2 = s1;  // s1的所有权转移到s2
    // println!("s1: {}", s1);  // 这行会报错，因为s1不再有效
    println!("s2: {}", s2);
    
    // 函数参数的所有权转移
    println!("\n=== 函数参数的所有权转移 ===");
    let s3 = String::from("world");
    takes_ownership(s3);  // s3的所有权转移到函数内部
    // println!("s3: {}", s3);  // 这行会报错，因为s3不再有效
    
    // 值返回的所有权转移
    println!("\n=== 值返回的所有权转移 ===");
    let s4 = String::from("hello");
    let s5 = gives_ownership(s4);  // s4的所有权转移到函数内部，函数返回值的所有权转移到s5
    println!("s5: {}", s5);
    
    // 引用和借用演示
    println!("\n=== 引用和借用演示 ===");
    let s6 = String::from("hello");
    let len = calculate_length(&s6);  // 通过引用借用s6，不转移所有权
    println!("The length of '{}' is {}.", s6, len);
    
    // 可变引用演示
    println!("\n=== 可变引用演示 ===");
    let mut s7 = String::from("hello");
    println!("Before modification: {}", s7);
    change(&mut s7);  // 通过可变引用修改值
    println!("After modification: {}", s7);
    
    // 垂直线所有权演示
    println!("\n=== 垂直线所有权演示 ===");
    let s8 = String::from("hello");  // s8进入作用域
    {
        let s9 = s8;  // s8的所有权转移到s9
        println!("s9: {}", s9);
        // s9离开作用域，内存被释放
    }
    // println!("s8: {}", s8);  // 这行会报错，因为s8已经无效
}

// 函数获取所有权
fn takes_ownership(some_string: String) {
    println!("Received string: {}", some_string);
    // some_string在这里离开作用域，内存被释放
}

// 函数返回所有权
fn gives_ownership() -> String {
    let some_string = String::from("hello");
    some_string  // 返回值的所有权转移到调用者
}

// 函数借用引用
fn calculate_length(s: &String) -> usize {
    s.len()  // 通过引用访问值，不获取所有权
    // s离开作用域，但不释放内存，因为它没有所有权
}

// 函数修改可变引用
fn change(some_string: &mut String) {
    some_string.push_str(", world!");
}