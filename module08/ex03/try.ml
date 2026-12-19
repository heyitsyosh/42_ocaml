module Try = struct
  type 'a t =
    | Success of 'a
    | Failure of exn

  let return value : 'a t = Success value

  let bind x f : 'b t =
    match x with
    | Success value -> (try f value with e -> Failure e)
    | Failure e -> Failure e

  let recover x f =
    match x with
    | Success value -> Success value
    | Failure e -> f e

  let filter x f =
    match x with
    | Success value ->
      if f value then Success value
      else Failure (Stdlib.Failure "Filter condition not satisfied")
    | Failure e -> Failure e

  let flatten x =
    match x with
    | Success (Success value) -> Success value
    | Success (Failure e) -> Failure e
    | Failure e -> Failure e
end

(* ────── Tests ────── *)

let show_monad = function
  | Try.Success value -> print_endline ("\x1b[32m→ Success\x1b[0m \x1b[2m(" ^ value ^ ")\x1b[0m")
  | Try.Failure (Failure msg) -> print_endline ("\x1b[31m→ Failure\x1b[0m \x1b[2m(" ^ msg ^ ")\x1b[0m")
  | Try.Failure e -> print_endline ("\x1b[31m→ Failure\x1b[0m \x1b[2m(" ^ Printexc.to_string e ^ ")\x1b[0m")

let validate_password_length password =
  if String.length password >= 8 then Try.Success password
  else Try.Failure (Failure "Password must contain at least 8 characters")

let contains_one password =
  String.contains password '1'

let () =
  print_endline "\x1b[4;37mTry:\x1b[0m";

  (* return *)
  let valid_password = Try.return "MyPassword123"
  and short_password = Try.return "abc"
  in
  print_endline {|Try.return "MyPassword123"|};
  show_monad valid_password;
  print_endline {|Try.return "abc"|};
  show_monad short_password;

  (* bind *)
  print_endline "\nTry.bind valid_password validate_password_length";
  show_monad (Try.bind valid_password validate_password_length);
  print_endline "Try.bind short_password validate_password_length";
  show_monad (Try.bind short_password validate_password_length);
  print_newline ();

  (* recover *)
  print_endline {|Try.recover (Try.Success "MyPassword123") (fun _ -> Try.Success "RecoveredPassword123")|};
  show_monad (Try.recover (Try.Success "MyPassword123") (fun _ -> Try.Success "RecoveredPassword123"));

  print_endline {|Try.recover (Try.Failure (Failure "fail")) (fun _ -> Try.Success "RecoveredPassword123")|};
  show_monad (Try.recover (Try.Failure (Failure "fail")) (fun _ -> Try.Success "RecoveredPassword123"));
  print_newline ();

  (* filter *)
  print_endline {|Try.filter valid_password contains_one|};
  show_monad (Try.filter valid_password contains_one);
  print_endline {|Try.filter short_password contains_one|};
  show_monad (Try.filter short_password contains_one);
  print_newline ();

  (* flatten *)
  let nested_success = Try.Success (Try.Success "MySecret123")
  and nested_failure = Try.Success (Try.Failure (Failure "Inner"))
  and outer_failure = Try.Failure (Failure "Outer")
  in
  print_endline {|Try.flatten (Try.Success (Try.Success "MySecret123"))|};
  show_monad (Try.flatten nested_success);
  print_endline {|Try.flatten (Try.Success (Try.Failure (Failure "Inner")))|};
  show_monad (Try.flatten nested_failure);
  print_endline {|Try.flatten (Try.Failure (Failure "Outer"))|};
  show_monad (Try.flatten outer_failure)
