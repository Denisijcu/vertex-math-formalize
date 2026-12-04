import Mathlib

namespace VMF.F029

def Admissible (a : ℤ) : Prop :=
  a ≠ -1 ∧ ¬ IsSquare a

theorem admissible_of_infinitely_many (a : ℤ)
    (h : {p : ℕ | p.Prime ∧ orderOf (a : ZMod p) = p - 1}.Infinite) : Admissible a := by
  sorry

end VMF.F029
