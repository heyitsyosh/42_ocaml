class balanced_test =
  object
    inherit Reaction.reaction
      [new Molecule.hydrogen, 2; new Molecule.dioxygen, 1]
      [new Molecule.water, 2]
    method balance = failwith "Not implemented"
  end

class unbalanced_test =
  object
    inherit Reaction.reaction
      [new Molecule.hydrogen, 1; new Molecule.dioxygen, 1]
      [new Molecule.water, 1]
    method balance = failwith "Not implemented"
  end

let () =
  print_endline "\x1b[4;37mReaction:\x1b[0m";

  let tests = [
    new balanced_test;
    new unbalanced_test;
  ] in

  List.iter (fun reaction ->
    Printf.printf "Is %s balanced? %s\n" reaction#to_string
      (if reaction#is_balanced then "Yes"
      else "No")
  ) tests
