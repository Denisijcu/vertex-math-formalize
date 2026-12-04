/-
Vertex Math Formalize — familia 022, comprobaciones pequeñas del enunciado.

No demuestran el Teorema 1.1. Sirven para comprobar que `distNearestInt` se comporta como la
`‖·‖` del artículo y que el caso trivial (ψ grande infinitas veces) sale como debe.
-/
import VMF.F022.Statement

namespace VMF.F022

/-- `‖t‖ ≤ 1/2`: ningún real está a más de media unidad del entero más cercano. -/
lemma distNearestInt_le_half (t : ℝ) : distNearestInt t ≤ 1 / 2 :=
  abs_sub_round t

/-- `‖n‖ = 0` para todo entero `n`. -/
lemma distNearestInt_intCast (n : ℤ) : distNearestInt (n : ℝ) = 0 := by
  simp [distNearestInt]

/-- Caso trivial: si `ψ(q) > 1/2` para infinitos `q`, la conclusión vale para **todo** `x`,
sin necesidad de la hipótesis de divergencia, porque `‖q x − γ‖ ≤ 1/2` siempre. -/
theorem infinitely_many_of_large (γ : ℝ) (ψ : ℕ → ℝ)
    (h : {q : ℕ | 0 < q ∧ 1 / 2 < ψ q}.Infinite) (x : ℝ) :
    {q : ℕ | 0 < q ∧ distNearestInt ((q : ℝ) * x - γ) < ψ q}.Infinite := by
  refine Set.Infinite.mono ?_ h
  intro q hq
  simp only [Set.mem_ofPred_eq] at hq ⊢
  exact ⟨hq.1, lt_of_le_of_lt (distNearestInt_le_half _) hq.2⟩

end VMF.F022
