class virtual reaction
  (start : (Molecule_base.molecule * int) list)
  (result : (Molecule_base.molecule * int) list) =
  object (self)
    method virtual balance : reaction

    method is_balanced =
      let count_atoms molecules =
        let atom_totals = Hashtbl.create 3 in

        List.iter (fun (molecule, coefficient) ->
          let atoms = molecule#get_grouped_atoms in
          List.iter (fun (symbol, count) ->
            let total = count * coefficient in
            let previous =
              try Hashtbl.find atom_totals symbol
              with Not_found -> 0
            in
            Hashtbl.replace atom_totals symbol (previous + total)
          ) atoms
        ) molecules;
        atom_totals
      in
      count_atoms start = count_atoms result

    method get_start =
      if self#is_balanced then start
      else invalid_arg "get_start: unbalanced reaction"

    method get_result =
      if self#is_balanced then result
      else invalid_arg "get_result: unbalanced reaction"

    method to_string =
      let format_side molecules =
        molecules
        |> List.map (fun (molecule, coefficient) ->
          begin
            if coefficient = 1 then ""
            else string_of_int coefficient
          end
          ^ molecule#formula
        )
        |> String.concat " + "
      in
      format_side start
      ^ " -> "
      ^ format_side result
  end
