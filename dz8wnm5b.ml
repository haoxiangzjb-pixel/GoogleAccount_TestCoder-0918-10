(* OCaml模块：封装常用数学函数 *)
module Math = struct
  (* 基本算术运算 *)
  let add x y = x +. y
  let subtract x y = x -. y
  let multiply x y = x *. y
  let divide x y = 
    if y = 0.0 then failwith "Division by zero"
    else x /. y
  
  (* 幂运算 *)
  let power base exponent = base ** exponent
  
  (* 平方根 *)
  let sqrt x = 
    if x < 0.0 then failwith "Square root of negative number"
    else Stdlib.sqrt x
  
  (* 绝对值 *)
  let abs x = if x >= 0.0 then x else -. x
  
  (* 最大值和最小值 *)
  let max x y = if x >= y then x else y
  let min x y = if x <= y then x else y
  
  (* 三角函数 *)
  let sin x = Stdlib.sin x
  let cos x = Stdlib.cos x
  let tan x = Stdlib.tan x
  
  (* 反三角函数 *)
  let asin x = Stdlib.asin x
  let acos x = Stdlib.acos x
  let atan x = Stdlib.atan x
  
  (* 对数函数 *)
  let log x = Stdlib.log x      (* 自然对数 *)
  let log10 x = Stdlib.log10 x  (* 以10为底的对数 *)
  
  (* 指数函数 *)
  let exp x = Stdlib.exp x
  
  (* 圆周率 *)
  let pi = Stdlib.pi
  
  (* 取整函数 *)
  let floor x = Stdlib.floor x
  let ceil x = Stdlib.ceil x
  
  (* 模运算（对于浮点数）*)
  let modulo x y = 
    if y = 0.0 then failwith "Modulo by zero"
    else x -. (y *. Stdlib.floor(x /. y))
  
  (* 阶乘函数 *)
  let factorial n = 
    if n < 0 then failwith "Factorial of negative number"
    else 
      let rec fact acc i = 
        if i <= 1 then acc
        else fact (acc * i) (i - 1)
      in fact 1 n
  
  (* 求两点间距离 *)
  let distance x1 y1 x2 y2 = 
    sqrt (((x2 -. x1) ** 2.0) +. ((y2 -. y1) ** 2.0))
  
  (* 将角度从度转换为弧度 *)
  let degrees_to_radians degrees = (degrees *. pi) /. 180.0
  
  (* 将角度从弧度转换为度 *)
  let radians_to_degrees radians = (radians *. 180.0) /. pi
end