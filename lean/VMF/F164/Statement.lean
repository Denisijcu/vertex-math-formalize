/-
Vertex Math Formalize — familia 164 de openai/math.
"Monochromatic finite sums and products in the positive integers" (OpenAI, 23 de septiembre
de 2026), Teorema 1.1 (la conjetura de sumas y productos finitos de Hindman), con la separación (1.1).

Esto es SOLO el enunciado. La demostración es `sorry`: el artículo tiene 70 páginas y no lo
hemos formalizado. Ver docs/164-enunciado.md.
-/
import Mathlib

namespace VMF.F164

open Finset

/-- **Teorema 1.1.** Sean `r, m ≥ 1` enteros y `R ≥ 2`, `D ≥ 1` reales. Para toda coloración
`χ : ℕ → [r]` hay enteros positivos `a₁ < ⋯ < a_m` y un color `c` tales que, para todo
`∅ ≠ J ⊆ [m]`, la suma y el producto de los `a_j` con `j ∈ J` tienen color `c`. Además,
`a₁ > R` y `a_d > R · (∑_{k<d} a_k + ∏_{k<d} a_k)^D` para `2 ≤ d ≤ m`.

Los índices van de `0` a `m - 1` (`Fin m`): el `a₁` del artículo es `a 0`. -/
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
