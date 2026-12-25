class virtual atom (name_ : string) (symbol_ : string) (atomic_number_ : int) =
  object (self)
    method name = name_
    method symbol = symbol_
    method atomic_number = atomic_number_

    method to_string =
      "name: " ^ self#name ^
      ", symbol: " ^ self#symbol ^
      ", atomic number: " ^ (string_of_int self#atomic_number)

    method equals : 'a. (< name : string; symbol : string; atomic_number : int; .. > as 'a) -> bool =
      fun other ->
        self#name = other#name
        && self#symbol = other#symbol
        && self#atomic_number = other#atomic_number
  end
