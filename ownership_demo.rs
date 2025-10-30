// Rust所有权概念演示
fn main() {
    // 1. 基本所有权示例
    println!("=== 基本所有权示例 ===");
    {
        let s = String::from("hello"); // s 获得所有权
        println!("s = {}", s);
        // s 离开作用域，内存被释放
    } // s 在这里被丢弃
    
    // 2. 移动语义示例
    println!("\n=== 移动语义示例 ===");
    {
        let s1 = String::from("hello");
        let s2 = s1; // s1 的值被移动到 s2，s1 不再有效
        // println!("{}", s1); // 这行会报错，因为 s1 已经被移动
        println!("s2 = {}", s2);
    }
    
    // 3. 克隆示例
    println!("\n=== 克隆示例 ===");
    {
        let s1 = String::from("hello");
        let s2 = s1.clone(); // 创建深拷贝
        println!("s1 = {}, s2 = {}", s1, s2); // 两个变量都有效
    }
    
    // 4. 函数中的所有权
    println!("\n=== 函数中的所有权 ===");
    {
        let s = String::from("hello");
        take_ownership(s); // s 的所有权被转移到函数中
        // println!("{}", s); // 这行会报错，因为 s 的所有权已被转移
        
        let x = 5;
        make_copy(x); // i32 实现了 Copy trait，所以这里进行复制而非移动
        println!("x = {}", x); // x 仍然有效
    }
    
    // 5. 返回值和作用域
    println!("\n=== 返回值和作用域 ===");
    {
        let s1 = String::from("hello");
        let s2 = gives_ownership(); // 函数返回所有权
        let s3 = takes_and_gives_back(s1); // 传入所有权并返回
        println!("s2 = {}, s3 = {}", s2, s3);
    }
}

// 获取所有权的函数
fn take_ownership(some_string: String) {
    println!("接收的字符串: {}", some_string);
} // some_string 在这里被丢弃

// 复制值的函数 (i32 实现了 Copy trait)
fn make_copy(some_integer: i32) {
    println!("接收的整数: {}", some_integer);
} // some_integer 在这里被丢弃

// 返回所有权的函数
fn gives_ownership() -> String {
    let some_string = String::from("hello");
    some_string // 返回所有权
}

// 接收并返回所有权的函数
fn takes_and_gives_back(a_string: String) -> String {
    a_string // 返回所有权
}