(* Evaluations introductives *)

type nombre = Entier of int | Flottant of float | Fraction of int * int | Moins_inf | Plus_inf;;

Entier(42);;
Fraction(16,4);;
(*Fraction;;*)
Entier(3) < Entier(4);;
Entier(2) > Moins_inf && Entier(3) > Plus_inf;;
Entier(2) < Flottant(30.);;

(* Ne fonctionne pas car + prend int et int *)
(* Tandis que Entier(n) est de type nombre *)
(* Entier(4) + Entier(5);; *)

(* Exercice 1 *)

let coherent (n : nombre) : bool =
  match n with
  | Fraction(a,b) ->
    if b = 0 then false
    else if (a mod b) = 0 then false
    else if b < 0 then false
    else true
  | _ -> true;;

(* Exercice 2 *)

let is_eq ((k : nombre), (n : nombre)) : bool =
  match (k, n) with
  | (Fraction(a,b), Fraction(c,d)) -> coherent (Fraction(a,b)) && coherent (Fraction(c,d)) && a = c && b = d
  | (Entier(a), Entier(b)) -> a = b
  | (Flottant(a), Flottant(b)) -> a = b
  | (a, b) -> a = b;;

(* Exercice 3 *)

let rec is_greater ((k : nombre), (n : nombre)) : bool =
  match (k, n) with
  | (Entier(a), Entier(b)) -> a > b
  | (Flottant(a), Flottant(b)) -> a > b
  | (Fraction(a,b), Fraction(c,d)) ->
    if coherent (Fraction(a,b)) && coherent (Fraction(c,d)) && b = d then a > c
      else is_greater(Fraction(a*d, b*d), Fraction(c*b, d*b))
  | (Plus_inf, b) -> true
  | (Moins_inf, b) -> false
  | (_,_) -> failwith "Invalid arguments";;

(* Evaluations introductives *)

type valeur = Sept | Huit | Neuf | Dix | Valet | Dame | Roi;;
type couleur = Trefle | Carreau | Pique | Coeur;;
type carte = {
  va : valeur;
  coul : couleur
};;

let neuf_de_carreau : carte = {
  va = Neuf;
  coul = Carreau
};;
let huit_de_trefle : carte = {
  coul = Trefle;
  va = Huit
};;

(* let main = [|neuf_de_carreau ; huit_de_trefle|];; *)
neuf_de_carreau.va;;
huit_de_trefle.coul;;

(* Exercice 5 *)

(* type main = Array of carte;; 

let compte_cartes m : int array ref =
  let rep = ref [|0;0;0;0|] in
  for i = 0 to (Array.length m) - 1 do
    if (m.(i)).coul = Trefle then
      (!rep).(0) := !rep.(0) + 1
    else if (m.(i)).coul = Carreau then
      (!rep).(1) := !rep.(1) + 1
    else if (m.(i)).coul = Pique then
      (!rep).(2) := !rep.(2) + 1
    else
      (!rep).(3) := !rep.(3) + 1
    done;;

compte_cartes [|neuf_de_carreau; huit_de_trefle|];; *)