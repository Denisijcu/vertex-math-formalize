/-
Vertex Math Formalize — familia 201 de openai/math.
"A Counterexample to Kurosh's Division-Ring Problem" (OpenAI, 23 de septiembre de 2026),
Teorema 1.1.

Esto es SOLO el enunciado. La demostración es `sorry`: el artículo tiene 45 páginas y no lo
hemos formalizado. Ver docs/201-enunciado.md.
-/
import Mathlib

namespace VMF.F201

/-- **Teorema 1.1.** Existe un anillo de división `D` numerable y de característica cero, con
centro `F = Z(D)`, y elementos `x, y ∈ D` tales que `D = F[x, y]` (generado por `x, y` como
`F`-álgebra), `[D : F] = ∞`, y todo elemento de `D` es algebraico sobre `F`.

Es una respuesta negativa al problema de Kurosh para anillos de división. -/
theorem kurosh_counterexample :
    ∃ (D : Type) (_ : DivisionRing D), Countable D ∧ CharZero D ∧
      ∃ x y : D,
        Algebra.adjoin (Subring.center D) ({x, y} : Set D) = ⊤ ∧
        ¬ FiniteDimensional (Subring.center D) D ∧
        Algebra.IsAlgebraic (Subring.center D) D := by
  sorry

end VMF.F201
