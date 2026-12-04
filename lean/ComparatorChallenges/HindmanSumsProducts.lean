import Mathlib

namespace VMF.F164

open Finset

theorem hindman_finite_sums_products (r m : ℕ) (hr : 1 ≤ r) (hm : 1 ≤ m)
    (R D : ℝ) (hR : 2 ≤ R) (hD : 1 ≤ D) (χ : ℕ → Fin r) :
    ∃ a : Fin m → ℕ, StrictMono a ∧ ∃ c : Fin r,
      (∀ J : Finset (Fin m), J.Nonempty →
        χ (∑ j ∈ J, a j) = c ∧ χ (∏ j ∈ J, a j) = c) ∧
      R < (a ⟨0, hm⟩ : ℝ) ∧
      ∀ d : Fin m, 1 ≤ d.val →
        R * ((∑ k ∈ univ.filter (· < d), (a k : ℝ)) +
          ∏ k ∈ univ.filter (· < d), (a k : ℝ)) ^ D < (a d : ℝ) := by
  sorry

end VMF.F164
