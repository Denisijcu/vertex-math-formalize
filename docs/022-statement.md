# Family 022: from the paper to the Lean statement

*Versión en español: [022-enunciado.md](022-enunciado.md).*

**Paper:** *The Weak Inhomogeneous Duffin–Schaeffer Conjecture* (OpenAI, September 25, 2026), 87 pages.
**Lean file:** `lean/VMF/F022/Statement.lean`. **Mathlib:** the same version as openai/math (`d13f23b7`).

Statement only. The proof is `sorry`.

## What the paper says (Theorem 1.1)

> Let γ ∈ ℝ be fixed, and let ψ : ℕ → [0, ∞) be finite-valued. If
> ∑_{q≥1} φ(q) ψ(q) / q = ∞,
> then, for Lebesgue-almost every x ∈ ℝ, the inequality ‖q x − γ‖ < ψ(q) holds for infinitely many positive integers q.

Here φ is Euler's totient and ‖t‖ is the distance from t to the nearest integer. The exceptional null set may depend on γ and ψ, and the numerator is not required to be coprime to q.

## Line-by-line correspondence

| Paper | Lean | Note |
|---|---|---|
| fixed γ ∈ ℝ | `(γ : ℝ)` | No Diophantine condition on γ, as in the paper. |
| finite-valued ψ : ℕ → [0, ∞) | `(ψ : ℕ → ℝ) (hψ : ∀ q, 0 ≤ ψ q)` | A real number is always finite. The value at `q = 0` is never used. |
| ∑_{q≥1} φ(q) ψ(q)/q = ∞ | `¬ Summable (fun q => (q.totient : ℝ) / q * ψ q)` | For nonnegative terms, "the series diverges" is the same as "not summable". The `q = 0` term is 0. |
| ‖t‖ | `distNearestInt t := \|t − round t\|` | At ties (t = k + 1/2) it gives 1/2 either way, so the choice made by `round` does not matter. |
| for almost every x ∈ ℝ | `∀ᵐ x : ℝ, …` | Lebesgue measure (`volume`) on ℝ. |
| for infinitely many positive integers q | `{q : ℕ \| 0 < q ∧ …}.Infinite` | |
| ‖q x − γ‖ < ψ(q) | `distNearestInt ((q : ℝ) * x - γ) < ψ q` | Strict inequality, as in the paper. |

## Small checks (proved, no `sorry`)

In `lean/VMF/F022/Examples.lean`:
- `distNearestInt_le_half`: ‖t‖ ≤ 1/2 for every t.
- `distNearestInt_intCast`: ‖n‖ = 0 for every integer n.
- `infinitely_many_of_large`: if ψ(q) > 1/2 for infinitely many q, the conclusion holds for every x. This is the trivial case, and it shows the statement behaves correctly at that extreme.

## What we left out

- **Corollary 1.2** (the Hausdorff-measure version). It needs Hausdorff measure with a general gauge function; Mathlib has `MeasureTheory.Measure.mkMetric`, but the statement needs more care than it is worth right now.

## What is missing

1. ✅ Builds with OpenAI's Mathlib (`lake build`, only `sorry` warnings).
2. A mathematician reviewing this table.
