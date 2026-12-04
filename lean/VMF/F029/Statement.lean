/-
Vertex Math Formalize — familia 029 de openai/math.
"Primitive roots for every admissible integer base" (OpenAI, 4 de octubre de 2026),
Teorema 1.1 y su consecuencia (la afirmación de infinitud de la conjetura de Artin).

Esto es SOLO el enunciado. Las demostraciones son `sorry`: el artículo tiene 92 páginas
y no lo hemos formalizado. Ver docs/029-enunciado.md.
-/
import Mathlib

namespace VMF.F029

/-- Un entero `a` es *admisible* si no es `-1` ni el cuadrado de un entero
(definición del artículo, sección 1). -/
def Admissible (a : ℤ) : Prop :=
  a ≠ -1 ∧ ¬ IsSquare a

/-- Los primos `p` con `x < p < 2x`, `p ∤ a` y `ord_p(a) = p - 1`
(el conjunto que cuenta el Teorema 1.1). -/
def primitiveRootPrimesIn (a : ℤ) (x : ℝ) : Set ℕ :=
  {p | p.Prime ∧ x < (p : ℝ) ∧ (p : ℝ) < 2 * x ∧ ¬ ((p : ℤ) ∣ a) ∧
    orderOf (a : ZMod p) = p - 1}

/-- **Teorema 1.1.** Para todo entero admisible `a` hay constantes `c_a > 0` y `x_a ≥ 2`
tales que, para todo real `x ≥ x_a`, el número de primos `p` con `x < p < 2x`, `p ∤ a`
y `ord_p(a) = p - 1` es al menos `c_a · x / (log x)²`. -/
theorem artin_lower_bound (a : ℤ) (ha : Admissible a) :
    ∃ c : ℝ, 0 < c ∧ ∃ x₀ : ℝ, 2 ≤ x₀ ∧ ∀ x : ℝ, x₀ ≤ x →
      c * x / (Real.log x) ^ 2 ≤ ((primitiveRootPrimesIn a x).ncard : ℝ) := by
  sorry

/-- **Consecuencia (infinitud en la conjetura de Artin).** Todo entero admisible es raíz
primitiva módulo infinitos primos. -/
theorem artin_infinitely_many (a : ℤ) (ha : Admissible a) :
    {p : ℕ | p.Prime ∧ orderOf (a : ZMod p) = p - 1}.Infinite := by
  sorry

end VMF.F029
