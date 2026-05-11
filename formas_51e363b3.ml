(* Tipo algebraico para representar formas geométricas *)

type color = 
  | Rojo
  | Verde
  | Azul
  | Amarillo
  | Negro
  | Blanco
  | RGB of int * int * int

type forma =
  | Circulo of float * color          (* radio y color *)
  | Rectangulo of float * float * color  (* ancho, alto y color *)
  | Triangulo of float * float * float * color  (* tres lados y color *)
  | Cuadrado of float * color         (* lado y color *)
  | Elipse of float * float * color   (* semieje mayor, semieje menor y color *)
  | Poligono of (float * float) list * color  (* lista de vértices y color *)
  | FormaCompuesta of forma list      (* lista de formas agrupadas *)

(* Función para calcular el área de una forma *)
let area (f : forma) : float =
  match f with
  | Circulo (r, _) -> 3.14159265359 *. r *. r
  | Rectangulo (ancho, alto, _) -> ancho *. alto
  | Triangulo (a, b, c, _) ->
      let s = (a +. b +. c) /. 2.0 in
      sqrt (s *. (s -. a) *. (s -. b) *. (s -. c))
  | Cuadrado (lado, _) -> lado *. lado
  | Elipse (a, b, _) -> 3.14159265359 *. a *. b
  | Poligono (vertices, _) ->
      (* Fórmula del área de Gauss para polígonos simples *)
      let n = List.length vertices in
      if n < 3 then 0.0
      else
        let rec suma_area acc i =
          if i >= n then acc
          else
            let (x1, y1) = List.nth vertices i in
            let (x2, y2) = List.nth vertices ((i + 1) mod n) in
            suma_area (acc +. (x1 *. y2 -. x2 *. y1)) (i + 1)
        in
        abs_float (suma_area 0.0 0) /. 2.0
  | FormaCompuesta (formas) ->
      List.fold_left (fun acc f -> acc +. area f) 0.0 formas

(* Función para obtener el color de una forma *)
let obtener_color (f : forma) : color =
  match f with
  | Circulo (_, c) -> c
  | Rectangulo (_, _, c) -> c
  | Triangulo (_, _, _, c) -> c
  | Cuadrado (_, c) -> c
  | Elipse (_, _, c) -> c
  | Poligono (_, c) -> c
  | FormaCompuesta _ -> Negro  (* Color por defecto para formas compuestas *)

(* Ejemplos de uso *)
let () =
  let c1 = Circulo (5.0, Rojo) in
  let r1 = Rectangulo (4.0, 6.0, Azul) in
  let t1 = Triangulo (3.0, 4.0, 5.0, Verde) in
  let compuesta = FormaCompuesta [c1; r1; t1] in
  
  Printf.printf "Área del círculo: %.2f\n" (area c1);
  Printf.printf "Área del rectángulo: %.2f\n" (area r1);
  Printf.printf "Área del triángulo: %.2f\n" (area t1);
  Printf.printf "Área de la forma compuesta: %.2f\n" (area compuesta)
