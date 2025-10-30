(* Função recursiva de cauda que calcula a soma de 1 até n *)
let sum_tail_recursive n =
  let rec aux acc i =
    if i > n then
      acc
    else
      aux (acc + i) (i + 1)
  in
  aux 0 1

(* Exemplo de uso *)
let () =
  print_int (sum_tail_recursive 10);  (* Imprime 55 *)
  print_newline ()