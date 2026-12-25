class virtual alkane (n : int) =
  object (self)
    inherit Molecule_base.molecule
      ([|"Meth"; "Eth"; "Prop"; "But"; "Pent"; "Hex"; "Hept"; "Oct"; "Non"; "Dec";"Undec"; "Dodec"|].(n - 1) ^ "ane")
      ((List.init n (fun _ -> new Atom.carbon)) @ (List.init (2 * n + 2) (fun _ -> new Atom.hydrogen)))

      method get_n = n
  end
