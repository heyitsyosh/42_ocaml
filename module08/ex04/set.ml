module Set = struct
  type 'a t = 'a list

  let return element = [element]

  let remove_duplicates set =
    let rec loop acc = function
    | [] -> acc
    | element :: rest ->
      let updated_acc =
        if List.exists (fun x -> x = element) acc then acc
        else element :: acc
      in
      loop updated_acc rest
    in List.rev (loop [] set)

  let bind set f =
    remove_duplicates (List.map f set)

  let union set1 set2 =
    remove_duplicates (set1 @ set2)

  let inter set1 set2 =
    remove_duplicates (List.filter (fun element -> List.mem element set2) set1)

  let diff set1 set2 =
    remove_duplicates (List.filter (fun element -> not (List.mem element set2)) set1)

  let filter set f =
    remove_duplicates (List.filter f set)

  let foreach set f = List.iter f set

  let for_all set f = List.for_all f set

  let exists set f = List.exists f set
end

(* ────── Tests ────── *)

let print_set set =
  "{" ^ String.concat ", " (List.map string_of_int set) ^ "}"

let test name expression result =
  print_endline ("\x1b[2m" ^ name ^ "\x1b[0m");
  print_endline (expression ^ " = " ^ result)

let () =
  print_endline "\x1b[4;37mSet:\x1b[0m";

  let set1 = [1; 2; 3; 3] in
  let set2 = [3; 4; 5] in

  test "return"
    "return 1"
    (print_set (Set.return 1));
  print_newline ();

  test "union (∪)"
    (print_set set1 ^ " ∪ " ^ print_set set2)
    (print_set (Set.union set1 set2));

  test "inter (∩)"
    (print_set set1 ^ " ∩ " ^ print_set set2)
    (print_set (Set.inter set1 set2));

  test "diff (\\)"
    (print_set set1 ^ " \\ " ^ print_set set2)
    (print_set (Set.diff set1 set2));
  print_newline ();

  test "filter"
    (print_set set1 ^ " such that x > 1")
    (print_set (Set.filter set1 (fun x -> x > 1)));

  test "bind"
    "{1, 2, 3, 3} >>= (fun x -> x + 1)"
    (print_set (Set.bind [1; 2; 3; 3] (fun x -> x + 1)));

  test "foreach"
    "print {1, 2, 3}"
    (let output = ref [] in
    Set.foreach [1; 2; 3] (fun x -> output := !output @ [string_of_int x]);
    String.concat ", " !output);

  test "for_all"
    "all elements in {2, 4, 6} are even"
    (string_of_bool (Set.for_all [2; 4; 6] (fun x -> x mod 2 = 0)));

  test "exists"
    "at least one element in {1, 3, 4} is even"
    (string_of_bool (Set.exists [1; 3; 4] (fun x -> x mod 2 = 0)));
