import Mathlib

namespace VMF.F239

open Filter Topology

def symSign (n : ℕ) (s : Fin n → Fin n → Bool) : Matrix (Fin n) (Fin n) ℤ :=
  fun i j => if (if i ≤ j then s i j else s j i) then 1 else -1

noncomputable def singProb (n : ℕ) : ℝ :=
  ((Finset.univ.filter (fun s : Fin n → Fin n → Bool => (symSign n s).det = 0)).card : ℝ) /
    2 ^ (n * n)

theorem singularity_rate :
    Tendsto (fun n : ℕ => singProb n ^ (1 / (n : ℝ))) atTop (𝓝 (1 / 2)) := by
  sorry

end VMF.F239
