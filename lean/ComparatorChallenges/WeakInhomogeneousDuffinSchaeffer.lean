import Mathlib

namespace VMF.F022

open MeasureTheory

noncomputable def distNearestInt (t : ℝ) : ℝ :=
  |t - round t|

theorem weak_inhomogeneous_duffin_schaeffer (γ : ℝ) (ψ : ℕ → ℝ) (hψ : ∀ q, 0 ≤ ψ q)
    (hdiv : ¬ Summable (fun q : ℕ => (q.totient : ℝ) / q * ψ q)) :
    ∀ᵐ x : ℝ, {q : ℕ | 0 < q ∧ distNearestInt ((q : ℝ) * x - γ) < ψ q}.Infinite := by
  sorry

end VMF.F022
