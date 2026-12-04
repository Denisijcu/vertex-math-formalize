# Familia 022: del artículo al enunciado en Lean

*English version: [022-statement.md](022-statement.md).*

**Artículo:** *The Weak Inhomogeneous Duffin–Schaeffer Conjecture* (OpenAI, 25 de septiembre de 2026), 87 páginas.
**Archivo Lean:** `lean/VMF/F022/Statement.lean`. **Mathlib:** la misma versión que openai/math (`d13f23b7`).

Solo el enunciado. La demostración es `sorry`.

## Qué dice el artículo (Teorema 1.1)

> Sea γ ∈ ℝ fijo y ψ : ℕ → [0, ∞) con valores finitos. Si
> ∑_{q≥1} φ(q) ψ(q) / q = ∞,
> entonces, para casi todo x ∈ ℝ (medida de Lebesgue), la desigualdad ‖q x − γ‖ < ψ(q) se cumple para infinitos enteros positivos q.

Aquí φ es la función de Euler y ‖t‖ es la distancia de t al entero más cercano. El conjunto excepcional de medida cero puede depender de γ y de ψ, y no se pide que el numerador sea coprimo con q.

## Correspondencia línea por línea

| Artículo | Lean | Nota |
|---|---|---|
| γ ∈ ℝ fijo | `(γ : ℝ)` | Ninguna condición diofántica sobre γ, igual que en el artículo. |
| ψ : ℕ → [0, ∞) con valores finitos | `(ψ : ℕ → ℝ) (hψ : ∀ q, 0 ≤ ψ q)` | Un real siempre es finito. El valor en `q = 0` no se usa. |
| ∑_{q≥1} φ(q) ψ(q)/q = ∞ | `¬ Summable (fun q => (q.totient : ℝ) / q * ψ q)` | Para términos no negativos, "la serie diverge" equivale a "no es sumable". El término `q = 0` vale 0. |
| ‖t‖ | `distNearestInt t := \|t − round t\|` | En los empates (t = k + 1/2) da 1/2 hacia cualquier lado, así que la elección de `round` no importa. |
| para casi todo x ∈ ℝ | `∀ᵐ x : ℝ, …` | Medida de Lebesgue (`volume`) en ℝ. |
| para infinitos enteros positivos q | `{q : ℕ \| 0 < q ∧ …}.Infinite` | |
| ‖q x − γ‖ < ψ(q) | `distNearestInt ((q : ℝ) * x - γ) < ψ q` | Desigualdad estricta, como en el artículo. |

## Comprobaciones pequeñas (demostradas, sin `sorry`)

En `lean/VMF/F022/Examples.lean`:
- `distNearestInt_le_half`: ‖t‖ ≤ 1/2 para todo t.
- `distNearestInt_intCast`: ‖n‖ = 0 para todo entero n.
- `infinitely_many_of_large`: si ψ(q) > 1/2 para infinitos q, la conclusión vale para todo x. Es el caso trivial, y sirve para ver que el enunciado no está mal planteado en ese extremo.

## Lo que dejamos fuera

- **Corolario 1.2** (la versión con medida de Hausdorff). Necesita la medida de Hausdorff con función de calibre general; Mathlib tiene `MeasureTheory.Measure.mkMetric`, pero el enunciado pide más cuidado del que vale la pena por ahora.

## Lo que falta

1. ✅ Compila con la Mathlib de OpenAI (`lake build`, solo avisos de `sorry`).
2. Que un matemático revise esta tabla.
