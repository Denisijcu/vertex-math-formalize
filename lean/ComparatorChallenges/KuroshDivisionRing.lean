import Mathlib

namespace VMF.F201

theorem kurosh_counterexample :
    ∃ (D : Type) (_ : DivisionRing D), Countable D ∧ CharZero D ∧
      ∃ x y : D,
        Algebra.adjoin (Subring.center D) ({x, y} : Set D) = ⊤ ∧
        ¬ FiniteDimensional (Subring.center D) D ∧
        Algebra.IsAlgebraic (Subring.center D) D := by
  sorry

end VMF.F201
