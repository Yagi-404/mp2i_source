(* Exercice 30 : RAS *)

(* Exercice 31 *)

(* Fonction A *)

(*
        Les deux premières lignes du filtrage
        peuvent etre simplifiées en une seule.
        Dans la deuxième ligne du filtrage on ne réutilise pas a
        donc il est préférable d'écrire _
        De meme à la troisième ligne
        Oubli de ;; à la dernière ligne
 *)
(*
let rec avantdernier l = match l with
    | [] -> 0
    | [a] -> 0
    | [a;b] -> a 
    | a::q -> avantdernier q
*)
(* Fonction B *)

(*
        La fonction avantder est supposée typé
        avantder : 'a list -> 'a
        Or [] est de type 'a list
        Donc problème de type
 *)

let rec avantder l = 
        if List.length l <= 1 then []
	else if List.length l < 3 then List.hd l
	else avantder (List.tl l);;

(* Exercice 32 *)

(* Fonction C *)

(*
        Problème de compréhension de l'énoncé
        Ici, l'entier gardé dans la liste est divisé par 2
        ce qui n'est pas attendu.
 *)

let demipairs l =
  let rec tri l b garder =
    match l with
    |[] -> b
    |x::reste ->
        if x mod 2 = 0 then
          if garder then
            tri reste (b @ [x / 2]) false
          else
            tri reste b true 
        else tri reste b garder
  in
  tri l [] true ;;

(* Exercice 33 *)

(* Fonction D *)

let changements (l : int list) : int =
	match l with
		| [] | [_] -> 0
		| a::q ->
			let count = ref 0 in
			let maximum = ref a in
			let rec counts (c:int ref) (m:int ref) (li:int list) : unit =
				match li with
					| [] -> ()
					| b::r -> if b > !m then begin
						c := !c + 1;
						m := a
					end; counts c m r;
				in counts count maximum l;
			!count;;

(* Fonction E *)

let changements l =
  let rec changements_interieur l max = 
    match l with
    |[] |[_]-> 0
    |a::q -> if max > a then changements_interieur q max
        else (changements_interieur q a) + 1
  in 
  match l with
  |[] |[_] -> 0
  |a::q -> changements_interieur l a;;

(* Exercice 34 *)

(* Fonction F *)

let bp liste =
	let liste_triee = List.sort compare liste in
	let reponse = ref 0 in  
		for i = 0 to ((List.length liste)-1) 
		do
			if List.nth liste i = List.nth liste_triee i then incr reponse
		done;
	!reponse;;

(* Exercice 35 : *)

(* Fonction G *)

let duel l1 l2 = 
  let rec duel2 l1 l2 =
    match (l1, l2) with
    | (a::b, c::d) ->
        if a < c then -1  + (duel2 b d)
        else if a > c then 1 + (duel2 b d)
        else duel2 b d
    | ([], []) -> 0
  in
  let cmp = duel2 l1 l2 in
  if cmp < 0 then print_string "Liste 2 plus d'elements superieurs \n"
  else if cmp > 0 then print_string "Liste 1  plus d'elements superieurs \n"
  else print_string "Listes se compensent \n"

(* Fonction H *)

let duel_alt ls1 ls2=
  let rec aux l1 l2  n =
    match (l1,l2) with
    |([], _::_) | (_::_, []) -> failwith("evite les erreurs")
    |([], []) -> if n > 0 then true else false
    |(a::q, b::r) -> if a>b then aux q r (n+1) else if a = b then aux q r n else  aux q r (n-1)
  in aux ls1 ls2 0;;

(* Exercice 36 *)

(* Fonction I *)

let nbchf n =
	let rec dans_liste l n = match l with
		| [] 		-> false
		| a::q	-> if a = n then true
						else dans_liste q n
	and compter_chiffre nombre dejavu = 
		if nombre > 0 && not (dans_liste dejavu (nombre mod 10)) then begin
			let c = nombre mod 10 in
			let list = c::dejavu in
			1+ compter_chiffre (nombre/10) list
			end
		else 0	
	in compter_chiffre n [];;

(* Exercice 37 *)

(* Fonction J *)

let entrezeros n =
 let rec premier n =
 if n = 0 then 0
 else
 if n mod 10 = 0 then deuxieme (n / 10) 0
 else premier (n / 10)
 and deuxieme n resultat =
 if n = 0 then 0
 else
 if n mod 10 = 0 then resultat
 else deuxieme (n / 10) (resultat * 10 + n mod 10)
 in
 premier n;;

(* Fonction K *)

let entrezeros_bis n =
  let s = string_of_int n in

  let rec aux i debut =
    if i = String.length s then
      0
    else if s.[i] = '0' then
      match debut with
      |None -> aux (i + 1) (Some (i + 1))
      |Some j ->
          int_of_string (String.sub s j (i - j))
    else
      aux (i + 1) debut
  in
  aux 0 None ;;

(* Fonction L *)

let entrezeros_ter n =
  let rec aux n trouve =
    if n = 0 then 0
    else
      let c = n mod 10 in
      if c = 0 then
        if trouve then 0
        else aux (n / 10) true
      else
      if trouve then c + 10 * aux (n / 10) true
      else aux (n / 10) false
  in
  aux n false;;

(* Exercice 38 : RAS *)

(* Exercice 39 *)

(* Fonction M *)

let maxvraimententrezeros n =
  let rec aux n courant maxi vu_zero =
    if n = 0 then
      maxi
    else
      let c = n mod 10 in
      if c = 0 then
        if vu_zero then
          aux (n / 10) 0 (max maxi courant) true
        else
          aux (n / 10) 0 maxi true
      else
      if vu_zero then
        aux (n / 10) (courant * 10 + c) maxi true
      else
        aux (n / 10) 0 maxi false
  in
  aux n 0 0 false;;
