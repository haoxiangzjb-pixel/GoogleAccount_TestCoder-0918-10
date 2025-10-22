module MathUtils : sig
  (* Basic arithmetic operations *)
  val add : float -> float -> float
  val subtract : float -> float -> float
  val multiply : float -> float -> float
  val divide : float -> float -> float

  (* Power and root functions *)
  val power : float -> float -> float
  val square_root : float -> float

  (* Trigonometric functions *)
  val sine : float -> float
  val cosine : float -> float
  val tangent : float -> float

  (* Logarithmic functions *)
  val natural_log : float -> float
  val log_base : float -> float -> float
  val log10 : float -> float

  (* Absolute value *)
  val absolute : float -> float

  (* Maximum and minimum *)
  val max : float -> float -> float
  val min : float -> float -> float

  (* Constants *)
  val pi : float
  val e : float
end