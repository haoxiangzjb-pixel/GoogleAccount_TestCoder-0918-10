(* OCaml module for mathematical functions *)

module Math = struct
  (* Basic arithmetic operations *)
  let add x y = x + y
  let subtract x y = x - y
  let multiply x y = x * y
  let divide x y = 
    if y = 0 then 
      failwith "Division by zero"
    else 
      x / y

  (* Power function *)
  let power base exp =
    let rec pow acc n =
      if n <= 0 then acc
      else pow (acc * base) (n - 1)
    in
    pow 1 exp

  (* Square root using Newton's method *)
  let sqrt x =
    if x < 0.0 then
      failwith "Square root of negative number"
    else if x = 0.0 then
      0.0
    else
      let rec newton guess =
        let new_guess = (guess +. x /. guess) /. 2.0 in
        if abs_float (new_guess -. guess) < 1e-9 then
          new_guess
        else
          newton new_guess
      in
      newton 1.0

  (* Factorial *)
  let factorial n =
    if n < 0 then
      failwith "Factorial of negative number"
    else
      let rec fact acc i =
        if i <= 1 then acc
        else fact (acc * i) (i - 1)
      in
      fact 1 n

  (* Greatest Common Divisor *)
  let gcd a b =
    let rec gcd_helper a b =
      if b = 0 then abs a
      else gcd_helper b (a mod b)
    in
    gcd_helper (abs a) (abs b)

  (* Least Common Multiple *)
  let lcm a b =
    if a = 0 || b = 0 then 0
    else abs (a * b) / (gcd a b)

  (* Absolute value *)
  let abs_value x = abs x

  (* Maximum of two values *)
  let max x y = if x > y then x else y

  (* Minimum of two values *)
  let min x y = if x < y then x else y

  (* Check if number is prime *)
  let is_prime n =
    if n <= 1 then false
    else if n = 2 then true
    else if n mod 2 = 0 then false
    else
      let rec check_divisor d =
        if d * d > n then true
        else if n mod d = 0 then false
        else check_divisor (d + 2)
      in
      check_divisor 3

  (* Fibonacci sequence *)
  let fibonacci n =
    let rec fib a b i =
      if i = 0 then a
      else fib b (a + b) (i - 1)
    in
    if n < 0 then
      failwith "Fibonacci of negative number"
    else
      fib 0 1 n
end

(* Example usage *)
let () =
  print_endline "Math module examples:";
  print_int (Math.add 5 3); print_newline ();
  print_int (Math.multiply 4 7); print_newline ();
  print_int (Math.factorial 5); print_newline ();
  print_int (Math.gcd 48 18); print_newline ();
  print_int (Math.lcm 12 18); print_newline ();
  print_int (Math.fibonacci 10); print_newline ();
  print_endline (string_of_bool (Math.is_prime 17)); print_newline ();
  print_float (Math.sqrt 16.0); print_newline ()