(* Tipo algebraico para representar formas geométricas *)

type forma =
  | Circulo of float          (* radio *)
  | Rectangulo of float * float  (* ancho, alto *)
  | Triangulo of float * float * float  (* tres lados *)
  | Poligono of (float * float) list  (* lista de vértices (x,y) *)

(* Función para calcular el área de una forma *)
let area (f : forma) : float =
  match f with
  | Circulo r -> 3.14159265359 *. r *. r
  | Rectangulo w h -> w *. h
  | Triangulo a b c ->
      let s = (a +. b +. c) /. 2.0 in
      sqrt (s *. (s -. a) *. (s -. b) *. (s -. c))
  | Poligono vertices ->
      (* Algoritmo del shoe string para polígonos *)
      let rec aux lst acc =
        match lst with
        | [] -> acc
        | [x] ->
            let (x1, y1) = x in
            let (xn, yn) = List.hd vertices in
            acc +. (x1 *. yn -. xn *. y1)
        | (x1, y1) :: ((x2, y2) :: _ as tail) ->
            aux tail (acc +. (x1 *. y2 -. x2 *. y1))
      in
      abs_float (aux vertices 0.0) /. 2.0

(* Función para calcular el perímetro de una forma *)
let perimetro (f : forma) : float =
  match f with
  | Circulo r -> 2.0 *. 3.14159265359 *. r
  | Rectangulo w h -> 2.0 *. (w +. h)
  | Triangulo a b c -> a +. b +. c
  | Poligono vertices ->
      let rec aux prev lst acc =
        match lst with
        | [] ->
            let (x1, y1) = List.hd vertices in
            let (xn, yn) = prev in
            acc +. sqrt ((x1 -. xn) ** 2.0 +. (y1 -. yn) ** 2.0)
        | [(x, y)] ->
            let (x1, y1) = List.hd vertices in
            acc +. sqrt ((x -. x1) ** 2.0 +. (y -. y1) ** 2.0)
        | (x1, y1) :: ((x2, y2) :: _ as tail) ->
            aux (x1, y1) tail (acc +. sqrt ((x2 -. x1) ** 2.0 +. (y2 -. y1) ** 2.0))
      in
      match vertices with
      | [] -> 0.0
      | [_] -> 0.0
      | _ -> aux (List.hd vertices) (List.tl vertices) 0.0
