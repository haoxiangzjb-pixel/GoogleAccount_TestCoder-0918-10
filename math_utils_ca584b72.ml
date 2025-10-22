(* OCaml模块：封装数学函数 *)
module MathFunctions = struct
  (* 计算平方 *)
  let square x = x *. x

  (* 计算立方 *)
  let cube x = x *. x *. x

  (* 计算绝对值 *)
  let abs x = if x >= 0.0 then x else ~-.x

  (* 计算两数的最大值 *)
  let max x y = if x >= y then x else y

  (* 计算两数的最小值 *)
  let min x y = if x <= y then x else y

  (* 计算幂运算 *)
  let power base exponent = base ** exponent

  (* 计算平方根 *)
  let sqrt x = x ** 0.5

  (* 计算阶乘 *)
  let factorial n =
    let rec fact acc i =
      if i <= 1 then acc
      else fact (acc * i) (i - 1)
    in
    if n < 0 then invalid_arg "factorial: negative number"
    else fact 1 n

  (* 计算两点间距离 *)
  let distance x1 y1 x2 y2 = 
    sqrt ((x2 -. x1) ** 2.0 +. (y2 -. y1) ** 2.0)

  (* 计算圆的面积 *)
  let circle_area radius = 
    3.141592653589793238 *. (radius ** 2.0)

  (* 计算圆的周长 *)
  let circle_circumference radius = 
    2.0 *. 3.141592653589793238 *. radius
end

(* 使用示例 *)
let () =
  print_endline "OCaml数学函数模块";
  print_endline (string_of_float (MathFunctions.square 5.0));
  print_endline (string_of_float (MathFunctions.cube 3.0));
  print_endline (string_of_float (MathFunctions.abs (-7.5)));
  print_endline (string_of_float (MathFunctions.max 10.5 8.2));
  print_endline (string_of_float (MathFunctions.power 2.0 8.0));
  print_endline (string_of_float (MathFunctions.sqrt 16.0));
  print_endline (string_of_int (MathFunctions.factorial 5));
  print_endline (string_of_float (MathFunctions.distance 0.0 0.0 3.0 4.0))