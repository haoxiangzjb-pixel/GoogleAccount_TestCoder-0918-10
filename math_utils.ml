(* 数学函数模块 *)
module MathUtils = struct
  (* 基本数学运算 *)
  let add x y = x +. y
  let subtract x y = x -. y
  let multiply x y = x *. y
  let divide x y = 
    if y = 0.0 then 
      failwith "Division by zero"
    else 
      x /. y

  (* 幂运算 *)
  let power base exponent = base ** exponent

  (* 平方根 *)
  let sqrt x = 
    if x < 0.0 then 
      failwith "Square root of negative number"
    else 
      sqrt x

  (* 绝对值 *)
  let abs x = if x >= 0.0 then x else -. x

  (* 最大值和最小值 *)
  let max x y = if x > y then x else y
  let min x y = if x < y then x else y

  (* 阶乘 *)
  let factorial n =
    if n < 0 then failwith "Factorial of negative number"
    else
      let rec fact acc i =
        if i <= 1 then acc
        else fact (acc * i) (i - 1)
      in
      fact 1 n

  (* 判断是否为质数 *)
  let is_prime n =
    if n <= 1 then false
    else if n = 2 then true
    else if n mod 2 = 0 then false
    else
      let rec check_divisor i =
        if i * i > n then true
        else if n mod i = 0 then false
        else check_divisor (i + 2)
      in
      check_divisor 3

  (* 圆周率 *)
  let pi = 3.141592653589793238

  (* 正弦函数 *)
  let sin x = sin x

  (* 余弦函数 *)
  let cos x = cos x

  (* 正切函数 *)
  let tan x = tan x

  (* 自然对数 *)
  let ln x = log x

  (* 以10为底的对数 *)
  let log10 x = log10 x

  (* 指数函数 *)
  let exp x = exp x
end

(* 为了方便使用，也可以直接定义函数而不使用子模块 *)
let add x y = x +. y
let subtract x y = x -. y
let multiply x y = x *. y
let divide x y = 
  if y = 0.0 then 
    failwith "Division by zero"
  else 
    x /. y

let power base exponent = base ** exponent
let sqrt x = 
  if x < 0.0 then 
    failwith "Square root of negative number"
  else 
    sqrt x

let abs x = if x >= 0.0 then x else -. x
let max x y = if x > y then x else y
let min x y = if x < y then x else y

let factorial n =
  if n < 0 then failwith "Factorial of negative number"
  else
    let rec fact acc i =
      if i <= 1 then acc
      else fact (acc * i) (i - 1)
    in
    fact 1 n

let is_prime n =
  if n <= 1 then false
  else if n = 2 then true
  else if n mod 2 = 0 then false
  else
    let rec check_divisor i =
      if i * i > n then true
      else if n mod i = 0 then false
      else check_divisor (i + 2)
    in
    check_divisor 3

let pi = 3.141592653589793238
let sin x = sin x
let cos x = cos x
let tan x = tan x
let ln x = log x
let log10 x = log10 x
let exp x = exp x