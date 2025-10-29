(* 数学函数模块 *)
module Math = struct
  (* 基本算术运算 *)
  let add x y = x + y
  let subtract x y = x - y
  let multiply x y = x * y
  let divide x y = 
    if y = 0 then 
      failwith "Division by zero"
    else 
      x / y

  (* 幂运算 *)
  let power base exp =
    let rec pow acc n =
      if n <= 0 then acc
      else pow (acc * base) (n - 1)
    in
    pow 1 exp

  (* 求平方根 - 使用牛顿法 *)
  let sqrt x =
    if x < 0 then
      failwith "Square root of negative number"
    else if x = 0 then 0.0
    else
      let rec find_sqrt guess =
        let new_guess = (guess +. x /. guess) /. 2.0 in
        if abs_float (new_guess -. guess) < 0.000001 then
          new_guess
        else
          find_sqrt new_guess
      in
      find_sqrt 1.0

  (* 绝对值 *)
  let abs x = if x < 0 then -x else x

  (* 最大值和最小值 *)
  let max x y = if x > y then x else y
  let min x y = if x < y then x else y

  (* 阶乘 *)
  let factorial n =
    if n < 0 then
      failwith "Factorial of negative number"
    else
      let rec fact acc i =
        if i <= 1 then acc
        else fact (acc * i) (i - 1)
      in
      fact 1 n

  (* 模运算 *)
  let modulo x y = x mod y

  (* 判断是否为偶数 *)
  let is_even n = n mod 2 = 0

  (* 判断是否为奇数 *)
  let is_odd n = n mod 2 <> 0
end