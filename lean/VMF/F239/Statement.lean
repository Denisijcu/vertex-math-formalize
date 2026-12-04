/-
Vertex Math Formalize — familia 239 de openai/math.
"The sharp exponential rate of singularity for symmetric Bernoulli matrices"
(OpenAI, 3 de octubre de 2026), Teorema 1.1.

Esto es SOLO el enunciado. La demostración es `sorry`: el artículo tiene 67 páginas y no lo
hemos formalizado. Ver docs/239-enunciado.md.
-/
import Mathlib

namespace VMF.F239

open Filter Topology

/-- La matriz simétrica de signos que se construye con `s`: la entrada `(i, j)` es `+1` o `-1`
según el bit `s i j` si `i ≤ j`, y según `s j i` si `i > j`. Así solo cuentan los bits de la
diagonal y de encima, y la matriz es simétrica por construcción. -/
def symSign (n : ℕ) (s : Fin n → Fin n → Bool) : Matrix (Fin n) (Fin n) ℤ :=
  fun i j => if (if i ≤ j then s i j else s j i) then 1 else -1

/-- `Pr(det A_n = 0)` con `s` uniforme entre las `2^(n·n)` tablas de bits. Los bits de debajo
de la diagonal no se usan, así que los de la diagonal y de encima son independientes y
uniformes, como en el artículo. -/
noncomputable def singProb (n : ℕ) : ℝ :=
  ((Finset.univ.filter (fun s : Fin n → Fin n → Bool => (symSign n s).det = 0)).card : ℝ) /
    2 ^ (n * n)

/-- **Teorema 1.1.** `Pr(det A_n = 0) = (1/2 + o(1))^n`, escrito de forma equivalente como
`Pr(det A_n = 0)^(1/n) → 1/2` cuando `n → ∞`. -/
theorem singularity_rate :
    Tendsto (fun n : ℕ => singProb n ^ (1 / (n : ℝ))) atTop (𝓝 (1 / 2)) := by
  sorry

end VMF.F239
