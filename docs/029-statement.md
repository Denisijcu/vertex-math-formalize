# Family 029: from the paper to the Lean statement

*Versión en español: [029-enunciado.md](029-enunciado.md).*

**Paper:** *Primitive roots for every admissible integer base* (OpenAI, October 4, 2026), 92 pages.
**Lean file:** `lean/VMF/F029/Statement.lean`. **Mathlib:** the same version as openai/math (`d13f23b7`).

Statement only. Both proofs are `sorry`.

## What the paper says (Theorem 1.1)

> For every admissible integer *a*, there are constants *c_a* > 0 and *x_a* ≥ 2 such that, for every real *x* ≥ *x_a*,
> #{*p* prime : *x* < *p* < 2*x*, *p* ∤ *a*, ord_p(*a*) = *p* − 1} ≥ *c_a* · *x* / (log *x*)².

"Admissible" means: *a* ≠ −1 and *a* is not the square of an integer.

## Line-by-line correspondence

| Paper | Lean | Note |
|---|---|---|
| *a* integer | `a : ℤ` | |
| *a* ≠ −1 and not a square | `Admissible a := a ≠ -1 ∧ ¬ IsSquare a` | `IsSquare a` in Mathlib: there is `r` with `a = r * r`. |
| *p* prime | `p.Prime` (with `p : ℕ`) | |
| *x* < *p* < 2*x* | `x < (p : ℝ) ∧ (p : ℝ) < 2 * x` | *x* is real, as in the paper. |
| *p* ∤ *a* | `¬ ((p : ℤ) ∣ a)` | Redundant (if *p* ∣ *a*, the order of 0 is 0 ≠ *p* − 1), but kept because the paper writes it. |
| ord_p(*a*) = *p* − 1 | `orderOf (a : ZMod p) = p - 1` | `orderOf` is the least *k* > 0 with *a*^*k* = 1 in `ZMod p`, the paper's definition. |
| #{…} | `(primitiveRootPrimesIn a x).ncard` | The set is finite (every *p* < 2*x*), so `ncard` is its number of elements. |
| log *x* | `Real.log x` | Natural logarithm. With *x* ≥ 2, log *x* > 0. |
| there are *c_a* > 0, *x_a* ≥ 2, for every *x* ≥ *x_a* | `∃ c, 0 < c ∧ ∃ x₀, 2 ≤ x₀ ∧ ∀ x, x₀ ≤ x → …` | The constants depend on *a*, as in the paper. |

**Consequence** (`artin_infinitely_many`): every admissible *a* is a primitive root modulo infinitely many primes. The paper presents it as a direct consequence of Theorem 1.1.

## What we left out, and why

- **Theorem 1.2** (no Hecke L-function of a cyclotomic field containing μ₁₂ has zeros with Re *s* > 1 − 10⁻⁶). It needs Hecke characters on the idele class group. We do not state it until we check whether our Mathlib version allows it without definitions of our own.
- **The family's second manuscript** (*Simultaneous primitive roots: a conditional lower bound for prime bases*). It is a conditional result; it stays out for now.

## What is missing

1. ✅ Builds with OpenAI's Mathlib (`lake build`, only `sorry` warnings).
2. A mathematician reviewing the correspondence in this table. That review is what gives the statement its value.
