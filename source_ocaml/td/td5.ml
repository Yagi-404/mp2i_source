(* Exo 1 : Tri par insertion *)

let rec min_list l = match l with
        | [] -> failwith "nil"
        | a::[] -> a, []
        | a::q -> let x, y = min_list q in
                if a < x then a, q
                else x, a::y;;

let rec insertion l = match l with
        | [] -> []
        | _ -> let x, l = min_list l in x::(insertion l);;

print_list(insertion [1;4;2;3]);;
