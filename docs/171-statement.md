# Family 171: from the paper to the Lean statement

*Versión en español: [171-enunciado.md](171-enunciado.md).*

**Paper:** *The hypercube Ramsey number has linear order* (OpenAI, September 23, 2026), 172 pages.
**Lean file:** `lean/VMF/F171/Statement.lean`. **Mathlib:** the same version as openai/math (`d13f23b7`).

Statement only. The proof is `sorry`.

## What the paper says (Theorem 1.1)

> Let Qₙ be the graph with vertex set {0, 1}ⁿ, in which two vertices are adjacent when they differ in exactly one coordinate. For a finite graph H, let R(H) be the least positive integer M such that every red-blue coloring of the edges of K_M contains a monochromatic subgraph isomorphic to H (the copy need not be induced).
> There is an absolute constant C > 0 such that R(Qₙ) ≤ C · 2ⁿ for every integer n ≥ 0.

This is the Burr–Erdős (1975) cube conjecture.

## Line-by-line correspondence

| Paper | Lean | Note |
|---|---|---|
| Qₙ, vertices {0, 1}ⁿ, adjacent if they differ in one coordinate | `cube n : SimpleGraph (Fin n → Bool)` with `Adj x y := hammingDist x y = 1` | Hamming distance 1 is exactly "differ in one coordinate". |
| red-blue coloring of the edges of K_M | `G : SimpleGraph (Fin M)` (red) and `Gᶜ` (blue) | Every edge of K_M is in `G` or in its complement, never both. |
| monochromatic subgraph isomorphic to H, not necessarily induced | `Contains H G := ∃ f : H →g G, Function.Injective f` | An injective homomorphism is a copy of H as a subgraph. We use this rather than `↪g` because in Mathlib `↪g` is an **induced** copy, which the paper does not require. |
| ∃ C > 0, ∀ n ≥ 0, R(Qₙ) ≤ C · 2ⁿ | `∃ C : ℝ, 0 < C ∧ ∀ n M : ℕ, C * 2 ^ n ≤ M → ∀ G, Contains (cube n) G ∨ Contains (cube n) Gᶜ` | See below. |

## Why we do not define R(H)

The direct form would define `R(H) := sInf {M | …}` and write `R(Qₙ) ≤ C · 2ⁿ`. That has a trap: in Lean, the infimum of an empty set of natural numbers is 0. If a mistake in the definition left the set empty, the statement would become trivially true and no seal would catch it.

So we state what R(Qₙ) ≤ C · 2ⁿ means: **every** M ≥ C · 2ⁿ forces a monochromatic Qₙ. The two forms are equivalent once C is quantified:
- If R(Qₙ) ≤ C · 2ⁿ, every M ≥ C · 2ⁿ is ≥ R(Qₙ), and since the property passes to larger M, it forces a monochromatic Qₙ.
- If every M ≥ C · 2ⁿ forces one, then R(Qₙ) ≤ ⌈C · 2ⁿ⌉ ≤ (C + 1) · 2ⁿ, so replacing C by C + 1 suffices.

## Small checks (proved, no `sorry`)

In `lean/VMF/F171/Examples.lean`: in Q₂, `00` and `01` are adjacent and `00` and `11` are not; in Q₃, `010` and `110` are adjacent; and Qₙ is contained in itself.

## What is missing

1. ✅ Builds with OpenAI's Mathlib (`lake build`, only `sorry` warnings).
2. A mathematician reviewing this table, especially the equivalence above.
