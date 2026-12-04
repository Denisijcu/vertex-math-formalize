# Familia 164: del artículo al enunciado en Lean

*English version: [164-statement.md](164-statement.md).*

**Artículo:** *Monochromatic finite sums and products in the positive integers* (OpenAI, 23 de septiembre de 2026), 70 páginas.
**Archivo Lean:** `lean/VMF/F164/Statement.lean`. **Mathlib:** la misma versión que openai/math (`d13f23b7`).

Solo el enunciado. La demostración es `sorry`.

## Qué dice el artículo (Teorema 1.1)

> Sean *r*, *m* ≥ 1 enteros, y fijemos reales *R* ≥ 2 y *D* ≥ 1. Para toda coloración χ : ℕ → [*r*] hay enteros positivos distintos *a*₁ < ⋯ < *a*ₘ y un color *c* ∈ [*r*] tales que
> χ(∑_{j∈J} *a*ⱼ) = χ(∏_{j∈J} *a*ⱼ) = *c* para todo ∅ ≠ *J* ⊆ [*m*].
> Además, se pueden escoger con *a*₁ > *R* y *a*_d > *R* (∑_{k<d} *a*ₖ + ∏_{k<d} *a*ₖ)^*D* para 2 ≤ *d* ≤ *m*. (1.1)

Es la conjetura de Hindman: en cualquier coloración finita de los enteros positivos hay conjuntos de cualquier tamaño cuyas sumas y productos de subconjuntos no vacíos tienen todos el mismo color.

## Correspondencia línea por línea

| Artículo | Lean | Nota |
|---|---|---|
| *r*, *m* ≥ 1 enteros | `(r m : ℕ) (hr : 1 ≤ r) (hm : 1 ≤ m)` | |
| reales *R* ≥ 2, *D* ≥ 1 | `(R D : ℝ) (hR : 2 ≤ R) (hD : 1 ≤ D)` | |
| coloración χ : ℕ → [*r*], con ℕ = {1, 2, …} | `χ : ℕ → Fin r` | En Mathlib ℕ incluye el 0. No cambia nada: el teorema solo evalúa χ en sumas y productos de números positivos, y toda coloración de los positivos se extiende a ℕ dándole al 0 cualquier color. `Fin r` son los colores {0, …, *r* − 1}. |
| *a*₁ < ⋯ < *a*ₘ | `a : Fin m → ℕ` con `StrictMono a` | Índices de 0 a *m* − 1: el *a*₁ del artículo es `a 0`. Son positivos porque `a 0 > R ≥ 2` y la sucesión es creciente. |
| existe un color *c* | `∃ c : Fin r` | |
| para todo ∅ ≠ *J* ⊆ [*m*]: χ(∑) = χ(∏) = *c* | `∀ J : Finset (Fin m), J.Nonempty → χ (∑ j ∈ J, a j) = c ∧ χ (∏ j ∈ J, a j) = c` | Cada elemento aparece como mucho una vez en cada suma o producto, como en el artículo. |
| *a*₁ > *R* | `R < (a ⟨0, hm⟩ : ℝ)` | |
| *a*_d > *R* (∑_{k<d} *a*ₖ + ∏_{k<d} *a*ₖ)^*D*, 2 ≤ *d* ≤ *m* | `∀ d : Fin m, 1 ≤ d.val → R * ((∑ k<d, a k) + ∏ k<d, a k) ^ D < a d` | El *d* ≥ 2 del artículo es `d.val ≥ 1` con índices desde 0. La potencia es real (`Real.rpow`), porque *D* es real; la base es positiva. |

## Qué dejamos fuera

- **El Corolario 1.2** (|FS(*A*)| = |FP(*A*)| = 2^*m* − 1 y FS(*A*) ∩ FP(*A*) = *A*). El artículo dice que su demostración es elemental a partir de la separación (1.1). Es un buen candidato para demostrarlo entero más adelante, como la parte fácil de Artin.

## Lo que falta

1. ✅ Compila con la Mathlib de OpenAI (`lake build`, solo avisos de `sorry`).
2. Que un matemático revise esta tabla.
