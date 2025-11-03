// Rust所有权演示代码

fn main() {
    // 1. 基本所有权转移
    println!("=== 基本所有权转移 ===");
    let s1 = String::from("hello");
    let s2 = s1;  // s1的所有权转移到s2
    // println!("{}", s1);  // 这行会报错，因为s1不再有效
    println!("s2 = {}", s2);

    // 2. 函数中的所有权转移
    println!("\n=== 函数中的所有权转移 ===");
    let s3 = String::from("world");
    take_ownership(s3);  // s3的所有权转移到函数内部
    // println!("{}", s3);  // 这行会报错
    
    let x = 5;
    make_copy(x);  // 对于Copy类型的值，会进行复制而不是移动
    println!("x is still usable: {}", x);  // 这行可以正常工作

    // 3. 返回值的所有权
    println!("\n=== 返回值的所有权 ===");
    let s4 = gives_ownership();  // 函数返回值的所有权转移给s4
    let s5 = String::from("hello");
    let s6 = takes_and_gives_back(s5);  // s5的所有权转移给函数，然后返回值的所有权转移给s6
    println!("s4: {}, s6: {}", s4, s6);

    // 4. 引用和借用
    println!("\n=== 引用和借用 ===");
    let s7 = String::from("hello");
    let len = calculate_length(&s7);  // 传递s7的引用，不转移所有权
    println!("The length of '{}' is {}.", s7, len);  // s7仍然有效

    // 5. 可变引用
    println!("\n=== 可变引用 ===");
    let mut s8 = String::from("hello");
    println!("Before change: {}", s8);
    change(&mut s8);  // 传递可变引用
    println!("After change: {}", s8);

    // 6. 悬垂引用示例（被阻止的情况）
    println!("\n=== 悬垂引用（编译错误） ===");
    // let reference_to_nothing = dangle();  // 这会报错
    let correct_reference = no_dangle();
    println!("Correctly returned string: {}", correct_reference);
}

// 函数获取String的所有权
fn take_ownership(some_string: String) {
    println!("Owned string value: {}", some_string);
} // some_string在这里离开作用域并被丢弃

// 对于实现了Copy trait的类型，会进行复制而不是移动
fn make_copy(some_integer: i32) {
    println!("Copied integer value: {}", some_integer);
} // some_integer在这里离开作用域，但因为是Copy类型，所以不会被移动

// 函数返回String的所有权
fn gives_ownership() -> String {
    let some_string = String::from("hello from function");
    some_string  // 返回值的所有权转移给调用者
}

// 函数获取所有权然后返回所有权
fn takes_and_gives_back(a_string: String) -> String {
    a_string  // 返回所有权给调用者
}

// 使用引用计算长度，不获取所有权
fn calculate_length(s: &String) -> usize {
    s.len()  // s是引用，不会获取所有权
} // 引用在这里离开作用域，但不释放引用的数据

// 使用可变引用修改字符串
fn change(some_string: &mut String) {
    some_string.push_str(", world!");
}

// 演示悬垂引用问题（这段代码会导致编译错误）
// fn dangle() -> &String {
//     let s = String::from("hello");
//     &s  // s在函数结束时被释放，返回悬垂引用
// }

// 正确的版本：返回所有权而不是引用
fn no_dangle() -> String {
    let s = String::from("hello");
    s  // 返回所有权
}