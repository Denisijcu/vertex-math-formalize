import Mathlib

namespace VMF.F171

def cube (n : ℕ) : SimpleGraph (Fin n → Bool) where
  Adj x y := hammingDist x y = 1
  symm := ⟨fun x y h => by rwa [hammingDist_comm]⟩
  loopless := ⟨fun x h => by simp at h⟩

def Contains {V W : Type*} (H : SimpleGraph V) (G : SimpleGraph W) : Prop :=
  ∃ f : H →g G, Function.Injective f

theorem hypercube_ramsey_linear :
    ∃ C : ℝ, 0 < C ∧ ∀ n M : ℕ, C * 2 ^ n ≤ (M : ℝ) →
      ∀ G : SimpleGraph (Fin M), Contains (cube n) G ∨ Contains (cube n) Gᶜ := by
  sorry

end VMF.F171
