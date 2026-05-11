(* Função fatorial recursiva de cauda em OCaml *)

let factorial n =
  let rec aux acc n =
    if n <= 1 then acc
    else aux (acc * n) (n - 1)
  in
  aux 1 n

(* Exemplo de uso:
   factorial 5  (* retorna 120 *)
   factorial 0  (* retorna 1 *)
*)
