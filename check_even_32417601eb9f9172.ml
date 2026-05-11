(* Функция для проверки четности числа *)
let is_even (n : int) : bool =
  n mod 2 = 0

(* Примеры использования *)
let () =
  print_endline "Проверка четности чисел:";
  print_endline ("is_even 4 = " ^ string_of_bool (is_even 4));
  print_endline ("is_even 7 = " ^ string_of_bool (is_even 7));
  print_endline ("is_even 0 = " ^ string_of_bool (is_even 0));
  print_endline ("is_even (-2) = " ^ string_of_bool (is_even (-2)))
