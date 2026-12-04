import Mathlib

namespace VMF.F029

def Admissible (a : ℤ) : Prop :=
  a ≠ -1 ∧ ¬ IsSquare a

def primitiveRootPrimesIn (a : ℤ) (x : ℝ) : Set ℕ :=
  {p | p.Prime ∧ x < (p : ℝ) ∧ (p : ℝ) < 2 * x ∧ ¬ ((p : ℤ) ∣ a) ∧
    orderOf (a : ZMod p) = p - 1}

theorem artin_lower_bound (a : ℤ) (ha : Admissible a) :
    ∃ c : ℝ, 0 < c ∧ ∃ x₀ : ℝ, 2 ≤ x₀ ∧ ∀ x : ℝ, x₀ ≤ x →
      c * x / (Real.log x) ^ 2 ≤ ((primitiveRootPrimesIn a x).ncard : ℝ) := by
  sorry

theorem artin_infinitely_many (a : ℤ) (ha : Admissible a) :
    {p : ℕ | p.Prime ∧ orderOf (a : ZMod p) = p - 1}.Infinite := by
  sorry

end VMF.F029
