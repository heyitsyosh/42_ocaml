let () =
  print_endline "\x1b[4;37mAlkane combustion:\x1b[0m";

  let methane = new Alkane.methane
  and ethane = new Alkane.ethane
  in

  let reaction = new Alkane_combustion.alkane_combustion [methane] in
  Printf.printf "Methane:\n%s\n" reaction#to_string;

  let reaction = new Alkane_combustion.alkane_combustion [ethane] in
  Printf.printf "\nEthane:\n%s\n" reaction#to_string;

  let reaction = new Alkane_combustion.alkane_combustion [methane; ethane] in
  Printf.printf "\nMethane + Ethane:\n%s\n" reaction#to_string;

  let reaction = new Alkane_combustion.alkane_combustion [] in
  Printf.printf "\nEmpty list:\nIs balanced: %s\n" (string_of_bool reaction#is_balanced)
