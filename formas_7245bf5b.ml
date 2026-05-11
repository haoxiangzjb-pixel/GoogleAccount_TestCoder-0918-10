(* Tipo algebraico para representar formas geométricas *)

type color = 
  | Rojo
  | Verde
  | Azul
  | Amarillo
  | RGB of int * int * int

type forma =
  | Circulo of float * color           (* radio y color *)
  | Rectangulo of float * float * color  (* ancho, alto y color *)
  | Triangulo of float * float * float * color  (* lado1, lado2, lado3 y color *)
  | Cuadrado of float * color          (* lado y color *)
  | Elipse of float * float * color    (* semieje_mayor, semieje_menor y color *)
  | Poligono of (float * float) list * color  (* lista de vértices y color *)
  | Compuesta of forma * forma         (* composición de dos formas *)

(* Función para calcular el área de una forma *)
let area (f : forma) : float =
  match f with
  | Circulo (r, _) -> 3.14159265359 *. r *. r
  | Rectangulo (a, h, _) -> a *. h
  | Triangulo (a, b, c, _) ->
      let s = (a +. b +. c) /. 2.0 in
      sqrt (s *. (s -. a) *. (s -. b) *. (s -. c))
  | Cuadrado (l, _) -> l *. l
  | Elipse (a, b, _) -> 3.14159265359 *. a *. b
  | Poligono (_, _) -> 0.0  (* Área no implementada para polígono general *)
  | Compuesta (f1, f2) -> area f1 +. area f2

(* Función para obtener el color de una forma *)
let obtener_color (f : forma) : color =
  match f with
  | Circulo (_, c) -> c
  | Rectangulo (_, _, c) -> c
  | Triangulo (_, _, _, c) -> c
  | Cuadrado (_, c) -> c
  | Elipse (_, _, c) -> c
  | Poligono (_, c) -> c
  | Compuesta (f1, _) -> obtener_color f1

(* Ejemplos de uso *)
let () =
  let c1 = Circulo (5.0, Rojo) in
  let r1 = Rectangulo (4.0, 3.0, Azul) in
  let comp = Compuesta (c1, r1) in
  Printf.printf "Área del círculo: %.2f\n" (area c1);
  Printf.printf "Área del rectángulo: %.2f\n" (area r1);
  Printf.printf "Área de la forma compuesta: %.2f\n" (area comp)
