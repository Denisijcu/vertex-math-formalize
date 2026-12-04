# Family 164: from the paper to the Lean statement

*Versión en español: [164-enunciado.md](164-enunciado.md).*

**Paper:** *Monochromatic finite sums and products in the positive integers* (OpenAI, September 23, 2026), 70 pages.
**Lean file:** `lean/VMF/F164/Statement.lean`. **Mathlib:** the same version as openai/math (`d13f23b7`).

Statement only. The proof is `sorry`.

## What the paper says (Theorem 1.1)

> Let *r*, *m* ≥ 1 be integers, and fix real numbers *R* ≥ 2 and *D* ≥ 1. For every coloring χ : ℕ → [*r*], there are distinct positive integers *a*₁ < ⋯ < *a*ₘ and a color *c* ∈ [*r*] such that
> χ(∑_{j∈J} *a*ⱼ) = χ(∏_{j∈J} *a*ⱼ) = *c* for every ∅ ≠ *J* ⊆ [*m*].
> The elements can additionally be chosen with *a*₁ > *R* and *a*_d > *R* (∑_{k<d} *a*ₖ + ∏_{k<d} *a*ₖ)^*D* for 2 ≤ *d* ≤ *m*. (1.1)

This is Hindman's conjecture: every finite coloring of the positive integers contains sets of any size whose nonempty subset sums and products all share one color.

## Line-by-line correspondence

| Paper | Lean | Note |
|---|---|---|
| integers *r*, *m* ≥ 1 | `(r m : ℕ) (hr : 1 ≤ r) (hm : 1 ≤ m)` | |
| reals *R* ≥ 2, *D* ≥ 1 | `(R D : ℝ) (hR : 2 ≤ R) (hD : 1 ≤ D)` | |
| coloring χ : ℕ → [*r*], with ℕ = {1, 2, …} | `χ : ℕ → Fin r` | In Mathlib ℕ includes 0. It changes nothing: the theorem only evaluates χ at sums and products of positive numbers, and any coloring of the positives extends to ℕ by giving 0 any color. `Fin r` is the set of colors {0, …, *r* − 1}. |
| *a*₁ < ⋯ < *a*ₘ | `a : Fin m → ℕ` with `StrictMono a` | Indices run from 0 to *m* − 1: the paper's *a*₁ is `a 0`. They are positive because `a 0 > R ≥ 2` and the sequence is increasing. |
| there is a color *c* | `∃ c : Fin r` | |
| for every ∅ ≠ *J* ⊆ [*m*]: χ(∑) = χ(∏) = *c* | `∀ J : Finset (Fin m), J.Nonempty → χ (∑ j ∈ J, a j) = c ∧ χ (∏ j ∈ J, a j) = c` | Each element occurs at most once in each sum or product, as in the paper. |
| *a*₁ > *R* | `R < (a ⟨0, hm⟩ : ℝ)` | |
| *a*_d > *R* (∑_{k<d} *a*ₖ + ∏_{k<d} *a*ₖ)^*D*, 2 ≤ *d* ≤ *m* | `∀ d : Fin m, 1 ≤ d.val → R * ((∑ k<d, a k) + ∏ k<d, a k) ^ D < a d` | The paper's *d* ≥ 2 is `d.val ≥ 1` with indices from 0. The power is real (`Real.rpow`), because *D* is real; the base is positive. |

## What we left out

- **Corollary 1.2** (|FS(*A*)| = |FP(*A*)| = 2^*m* − 1 and FS(*A*) ∩ FP(*A*) = *A*). The paper says its proof is elementary from the separation (1.1). It is a good candidate to prove in full later, like the easy half of Artin.

## What is missing

1. ✅ Builds with OpenAI's Mathlib (`lake build`, only `sorry` warnings).
2. A mathematician reviewing this table.
