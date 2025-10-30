// Rust所有权概念演示

fn main() {
    // 1. 基本所有权示例
    println!("=== 基本所有权示例 ===");
    {
        let s1 = String::from("hello");  // s1拥有字符串数据
        println!("s1: {}", s1);
        
        let s2 = s1;  // s1的所有权转移到s2，s1不再有效
        // println!("s1: {}", s1);  // 这行会报错，因为s1的所有权已被转移
        println!("s2: {}", s2);
    }  // s2在这里被丢弃(Drop)
    
    // 2. 函数中的所有权转移
    println!("\n=== 函数中的所有权转移 ===");
    {
        let s3 = String::from("world");
        let len = calculate_length(s3);  // s3的所有权转移到函数中
        // println!("s3: {}", s3);  // 这行会报错
        println!("Length: {}", len);
    }
    
    // 3. 引用和借用
    println!("\n=== 引用和借用 ===");
    {
        let s4 = String::from("hello");
        let len2 = calculate_length_with_ref(&s4);  // 传递引用，不转移所有权
        println!("s4: {}", s4);  // 正常工作，因为s4的所有权未被转移
        println!("Length: {}", len2);
    }
    
    // 4. 可变引用
    println!("\n=== 可变引用 ===");
    {
        let mut s5 = String::from("hello");
        println!("Before modification: {}", s5);
        change_string(&mut s5);  // 传递可变引用
        println!("After modification: {}", s5);
    }
    
    // 5. 避免同时存在多个可变引用
    println!("\n=== 借用规则演示 ===");
    {
        let mut s6 = String::from("hello");
        let r1 = &mut s6;  // 第一个可变引用
        // let r2 = &mut s6;  // 这行会导致编译错误，不能同时存在多个可变引用
        println!("r1: {}", r1);
        
        // 作用域结束后，r1不再有效，现在可以创建新的可变引用
        let r2 = &mut s6;
        println!("r2: {}", r2);
    }
    
    // 6. 悬垂引用(dangling reference)的防止
    println!("\n=== 悬垂引用的防止 ===");
    {
        let reference_to_nothing = dangle();
        println!("Returned string: {}", reference_to_nothing);
    }
}

// 函数获取所有权并返回所有权
fn calculate_length(s: String) -> usize {
    s.len()  // s在这里被丢弃，函数返回长度值
}

// 函数借用引用，不获取所有权
fn calculate_length_with_ref(s: &String) -> usize {
    s.len()  // 不获取所有权，只是借用
}

// 修改通过可变引用传入的字符串
fn change_string(s: &mut String) {
    s.push_str(", world!");
}

// 返回一个String而不是引用，避免悬垂引用
fn dangle() -> String {
    let s = String::from("hello");
    s  // 返回String的所有权，而不是引用
}