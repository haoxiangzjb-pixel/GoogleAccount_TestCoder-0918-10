module MathUtils = struct
  (* Basic arithmetic operations *)
  let add x y = x +. y
  let subtract x y = x -. y
  let multiply x y = x *. y
  let divide x y = 
    if y = 0.0 then 
      failwith "Division by zero"
    else 
      x /. y

  (* Power and root functions *)
  let power base exponent = base ** exponent
  let square x = x *. x
  let cube x = x *. x *. x
  let sqrt x = 
    if x < 0.0 then 
      failwith "Square root of negative number"
    else 
      sqrt x

  (* Trigonometric functions *)
  let sin x = sin x
  let cos x = cos x
  let tan x = tan x
  let asin x = asin x
  let acos x = acos x
  let atan x = atan x
  let atan2 y x = atan2 y x

  (* Exponential and logarithmic functions *)
  let exp x = exp x
  let log x = log x  (* natural logarithm *)
  let log10 x = log10 x
  let log_base base x = (log x) /. (log base)

  (* Absolute value and sign *)
  let abs x = abs_float x
  let sign x = 
    if x > 0.0 then 1.0
    else if x < 0.0 then -1.0
    else 0.0

  (* Minimum and maximum *)
  let max x y = if x > y then x else y
  let min x y = if x < y then x else y

  (* Constants *)
  let pi = 3.14159265358979323846
  let e = 2.71828182845904523536

  (* Factorial function *)
  let factorial n =
    if n < 0 then failwith "Factorial of negative number"
    else
      let rec fact acc i =
        if i <= 1 then acc
        else fact (acc * i) (i - 1)
      in
      fact 1 n

  (* Greatest Common Divisor *)
  let gcd a b =
    let rec gcd' a b =
      if b = 0 then abs a
      else gcd' b (a mod b)
    in
    gcd' a b

  (* Least Common Multiple *)
  let lcm a b = abs (a * b) / (gcd a b)
end