class virtual molecule (name_ : string) (atoms : Atom_base.atom list) =
  object (self)
    method name = name_

    method get_grouped_atoms =
      let sorted = List.fast_sort (fun x y -> String.compare (x#symbol) (y#symbol)) atoms in
      let group_atoms = function
      | [] -> []
      | x :: xs ->
        let rec loop count current = function
        | [] -> [(current#symbol, count)]
        | y :: ys when y#symbol = current#symbol -> loop (count + 1) current ys
        | y :: ys -> (current#symbol, count) :: loop 1 y ys
        in
        loop 1 x xs
      in
      group_atoms sorted

    method formula =
      let to_subscript num =
        if num > 1 then string_of_int num
        else ""
      in
      let rec atoms_to_string = function
      | [] -> ""
      | (symbol, count) :: rest ->
        symbol ^ to_subscript count ^ atoms_to_string rest
      in
      atoms_to_string self#get_grouped_atoms

    method to_string =
      "name: " ^ self#name ^ ", formula: " ^ self#formula

    method equals : 'a. (<name : string; formula : string; ..> as 'a) -> bool =
      fun other ->
        self#name = other#name
        && self#formula = other#formula
  end 
