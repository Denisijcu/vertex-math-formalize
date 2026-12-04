/-
Vertex Math Formalize — familia 022 de openai/math.
"The Weak Inhomogeneous Duffin–Schaeffer Conjecture" (OpenAI, 25 de septiembre de 2026),
Teorema 1.1.

Esto es SOLO el enunciado. La demostración es `sorry`: el artículo tiene 87 páginas y no lo
hemos formalizado. Ver docs/022-enunciado.md.
-/
import Mathlib

namespace VMF.F022

open MeasureTheory

/-- `‖t‖`, la distancia de `t` al entero más cercano. Se escribe con `round`: da lo mismo
hacia dónde redondee `round` en los empates, porque ahí la distancia es `1/2` por los dos lados. -/
noncomputable def distNearestInt (t : ℝ) : ℝ :=
  |t - round t|

/-- **Teorema 1.1 (Duffin–Schaeffer inhomogéneo débil).** Sea `γ` real fijo y `ψ : ℕ → [0, ∞)`.
Si `∑ φ(q) ψ(q) / q = ∞`, entonces para casi todo `x` real (medida de Lebesgue) la desigualdad
`‖q x − γ‖ < ψ(q)` se cumple para infinitos enteros positivos `q`.

La divergencia de una serie de términos no negativos se escribe como `¬ Summable`. El término
con `q = 0` vale `0` (`φ(0) = 0` y `x / 0 = 0` en Lean), así que no cambia nada. -/
theorem weak_inhomogeneous_duffin_schaeffer (γ : ℝ) (ψ : ℕ → ℝ) (hψ : ∀ q, 0 ≤ ψ q)
    (hdiv : ¬ Summable (fun q : ℕ => (q.totient : ℝ) / q * ψ q)) :
    ∀ᵐ x : ℝ, {q : ℕ | 0 < q ∧ distNearestInt ((q : ℝ) * x - γ) < ψ q}.Infinite := by
  sorry

end VMF.F022
