/-
Vertex Math Formalize — familia 171 de openai/math.
"The hypercube Ramsey number has linear order" (OpenAI, 23 de septiembre de 2026), Teorema 1.1.

Esto es SOLO el enunciado. La demostración es `sorry`: el artículo tiene 172 páginas y no lo
hemos formalizado. Ver docs/171-enunciado.md.
-/
import Mathlib

namespace VMF.F171

/-- El cubo `Q_n`: los vértices son las tiras de `n` bits, y dos son vecinos cuando difieren
en exactamente una coordenada (distancia de Hamming 1). -/
def cube (n : ℕ) : SimpleGraph (Fin n → Bool) where
  Adj x y := hammingDist x y = 1
  symm := ⟨fun x y h => by rwa [hammingDist_comm]⟩
  loopless := ⟨fun x h => by simp at h⟩

/-- `H` aparece en `G` como subgrafo (no necesariamente inducido): hay un homomorfismo
inyectivo de `H` en `G`, es decir, `|V(H)|` vértices distintos de `G` donde cada arista de `H`
es arista de `G`. -/
def Contains {V W : Type*} (H : SimpleGraph V) (G : SimpleGraph W) : Prop :=
  ∃ f : H →g G, Function.Injective f

/-- **Teorema 1.1.** Hay una constante absoluta `C > 0` con `R(Q_n) ≤ C · 2^n` para todo `n ≥ 0`.

Se enuncia sin definir el número de Ramsey: para todo `M ≥ C · 2^n`, toda coloración roja/azul
de las aristas de `K_M` tiene un `Q_n` monocromático. La coloración es el grafo rojo `G` sobre
`Fin M`; las aristas azules son las de su complemento `Gᶜ`. Ver en docs/171-enunciado.md por qué
esta forma equivale a la del artículo. -/
theorem hypercube_ramsey_linear :
    ∃ C : ℝ, 0 < C ∧ ∀ n M : ℕ, C * 2 ^ n ≤ (M : ℝ) →
      ∀ G : SimpleGraph (Fin M), Contains (cube n) G ∨ Contains (cube n) Gᶜ := by
  sorry

end VMF.F171
