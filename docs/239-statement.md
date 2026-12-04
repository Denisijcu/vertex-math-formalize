# Family 239: from the paper to the Lean statement

*Versión en español: [239-enunciado.md](239-enunciado.md).*

**Paper:** *The sharp exponential rate of singularity for symmetric Bernoulli matrices* (OpenAI, October 3, 2026), 67 pages.
**Lean file:** `lean/VMF/F239/Statement.lean`. **Mathlib:** the same version as openai/math (`d13f23b7`).

Statement only. The proof is `sorry`.

## What the paper says (Theorem 1.1)

> Let *A*ₙ be a symmetric *n* × *n* matrix whose entries on and above the diagonal are independent uniform signs ±1. Then
> Pr(det *A*ₙ = 0) = (1/2 + *o*(1))ⁿ = 2^(−*n*+*o*(*n*)) as *n* → ∞.

The paper explains why 1/2 is the natural number: two given rows are equal with probability 2⁻ⁿ, which already makes the matrix singular. The theorem says no other cause is more likely.

## Line-by-line correspondence

| Paper | Lean | Note |
|---|---|---|
| symmetric *n* × *n* sign matrix | `symSign n s : Matrix (Fin n) (Fin n) ℤ` | Entry (*i*, *j*) is +1 or −1 according to bit `s i j` if *i* ≤ *j*, or `s j i` if *i* > *j*. It is symmetric by construction. |
| entries on and above the diagonal, independent and uniform | `s` uniform among the 2^(*n*·*n*) tables `Fin n → Fin n → Bool` | Bits below the diagonal are not used. So counting over all tables gives the paper's probability: each matrix appears the same number of times. This avoids measure theory, and the probability becomes a ratio of counts. |
| Pr(det *A*ₙ = 0) | `singProb n` = #{*s* : det = 0} / 2^(*n*·*n*) | |
| Pr = (1/2 + *o*(1))ⁿ | `Tendsto (fun n => singProb n ^ (1 / n)) atTop (𝓝 (1/2))` | Equivalent because the probability is nonnegative: if Pr = (1/2 + εₙ)ⁿ with εₙ → 0, then Pr^(1/*n*) = 1/2 + εₙ → 1/2; conversely, take εₙ = Pr^(1/*n*) − 1/2. The power is the real one (`Real.rpow`). |

## What we left out

- **The family's second manuscript**, with biased signs (+1 with probability *p* ≠ 1/2), where the rate is (*p*² + (1 − *p*)² + *o*(1))ⁿ. There the probability is no longer a uniform count and the weights must be written out; it comes later.

## What is missing

1. ✅ Builds with OpenAI's Mathlib (`lake build`, only `sorry` warnings).
2. A mathematician reviewing this table, especially the equivalence in the last row.
