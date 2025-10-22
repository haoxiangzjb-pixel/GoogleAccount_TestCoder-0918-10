(* 另一个OCaml数学工具模块 *)

module MathUtils = struct
  open Math  (* 使用之前定义的Math模块 *)

  (* 计算两点之间的距离 *)
  let distance x1 y1 x2 y2 = 
    sqrt (power (x2 -. x1) 2.0 +. power (y2 -. y1) 2.0)

  (* 计算圆的面积 *)
  let circle_area radius = 
    pi *. power radius 2.0

  (* 计算圆的周长 *)
  let circle_circumference radius = 
    2.0 *. pi *. radius

  (* 计算球体体积 *)
  let sphere_volume radius = 
    (4.0 /. 3.0) *. pi *. power radius 3.0

  (* 计算两点间的角度 *)
  let angle_between_points x1 y1 x2 y2 = 
    rad_to_deg (atan2 (y2 -. y1) (x2 -. x1))

  (* 判断一个数是否为质数 *)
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

  (* 计算斐波那契数列的第n项 *)
  let fibonacci n = 
    let rec fib a b i = 
      if i = 0 then a
      else fib b (a + b) (i - 1)
    in
    fib 0 1 n

  (* 生成指定范围内的随机数 *)
  let random_in_range min_val max_val = 
    min_val +. (Random.float (max_val -. min_val))

  (* 计算平均值 *)
  let average lst = 
    match lst with
    | [] -> 0.0
    | _ -> 
        let sum = List.fold_left (+.) 0.0 lst in
        sum /. float_of_int (List.length lst)

  (* 计算标准差 *)
  let std_dev lst = 
    match lst with
    | [] -> 0.0
    | _ -> 
        let avg = average lst in
        let squared_diffs = List.map (fun x -> power (x -. avg) 2.0) lst in
        sqrt (average squared_diffs)
end