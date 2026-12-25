class alkane_combustion (alkanes: Alkane_base.alkane list) =
  let carbon_count =
    List.fold_left (fun acc alkane -> acc + alkane#get_n) 0 alkanes
  and water_count =
    List.fold_left (fun acc alkane -> acc + alkane#get_n + 1) 0 alkanes
  in
  let oxygen_count =
    (carbon_count * 2) + water_count
  in
  let multiplier =
    if oxygen_count mod 2 = 0 then 1
    else 2
  in

  let dioxygen = new Molecule.dioxygen
  and carbon_dioxide = new Molecule.carbon_dioxide
  and water = new Molecule.water
  in

  let start, result =
    if alkanes = [] then
      [], []
    else
      let start =
        List.map (fun alkane ->
          ((alkane :> Molecule_base.molecule), multiplier)
        ) alkanes
        @ [(dioxygen, oxygen_count * multiplier / 2)]
      in

      let result =
        [ (carbon_dioxide, carbon_count * multiplier);
          (water, water_count * multiplier) ]
      in
      start, result
  in

  object
    inherit Reaction.reaction start result

    method balance =
      new alkane_combustion alkanes
  end
