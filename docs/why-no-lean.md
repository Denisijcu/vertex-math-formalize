# Why do 128 families have no Lean?

*Versión en español: [por-que-sin-lean.md](por-que-sin-lean.md).*

This document separates two things that are easy to mix up: **what OpenAI says** and **what we infer**. Everything attributed to OpenAI comes from its `openai/math` repository (commit `3344da59`, November 24, 2026). The rest is our reading, and it is marked as such.

## What OpenAI says

OpenAI does not explain, family by family, why one has no Lean. What it does write is this:

- Its README says the collection includes results **"at different stages of verification"**, that **not all** have Lean formalizations, and that **it will add formalizations as it obtains them**.
- The same README warns that **some of the unformalized results could have issues**, and that it will try to fix them quickly.
- It also says the manuscripts are best understood as **"raw research data"** rather than polished papers.
- In its changelog, the official count is **300 of 719 top-line results formalized, about 42%**.
- The formalization catalogue (`lean/formalization.yaml`) gives the overall status as **"Partial progress"**. Review is listed as **`unchecked`**, and the formalization method is listed as **`agent`**: the formalizations were done by an agent.

In short, according to OpenAI, formalization is ongoing. It does not say those 128 families cannot be formalized, and it gives no per-family reason.

A note on the numbers: OpenAI counts *top-line results* (300 of 719), while our verifier counts *families* (247 of 375 with Lean, 128 without). They are different units, so the percentages differ.

## What we infer

This is **our interpretation**, not a claim by OpenAI. Here are the 128 families grouped by area (the area is the one OpenAI assigns):

| Area | Families without Lean |
|---|--:|
| Algebraic and complex geometry | 28 |
| Topology | 15 |
| Number theory | 14 |
| Differential geometry | 14 |
| Probability and statistical mechanics | 10 |
| Algebra | 8 |
| Mathematical physics | 8 |
| Real and complex analysis | 5 |
| Theoretical computer science | 5 |
| Partial differential equations | 5 |
| Combinatorics | 4 |
| Operator algebras | 4 |
| Dynamical systems and ergodic theory | 3 |
| Convex and metric geometry | 2 |
| Group theory | 2 |
| Functional analysis | 1 |

For most of them, the likeliest explanation is that **Mathlib lacks the foundations**. To formalize a result you must first be able to *write its statement*, and that requires the objects it talks about to exist in Lean:

- **Whole objects are missing.** Many results in critical probability talk about SLE curves, CLE ensembles or the Gaussian free field. Others, in number theory, talk about *p*-adic Galois representations, automorphic forms or the Langlands program. Much of that theory is not in Mathlib yet.
- **Sometimes the object exists but a part is missing.** A case we reviewed: family 001 (Milne's rationality conjecture). OpenAI did formalize a neighbouring result, the Hodge conjecture for CM abelian varieties, building on an external project (`Paul-Lez/HodgeConjecture`) that provides abelian varieties over ℂ and their rational cohomology. But Milne's statement involves reduction modulo a prime and **ℓ-adic** and **crystalline** cohomology, and that part is not there.
- **Algorithms need a model of computation.** Several computer-science results claim things like "in O(2^0.49n) time". Stating that rigorously requires a formal machine model and a way to measure time: possible, but it has to be built.
- **Some could be stated.** A few families talk about objects Mathlib already has: primes, graphs, matrices, division rings, colorings of the integers. For those, the statement is feasible. The proof, however, is a research paper of 45 to 172 pages.

That last category is what this project takes on.

## What we have actually reviewed

So as not to claim more than we know, `familias-sin-lean.csv` tags each family with one of these states:

- `enunciado-compilado` (statement compiled): the statement is written in Lean and builds with OpenAI's Mathlib (029, 164, 201 and 239).
- `enunciado-viable` (statement feasible): we reviewed it and believe the statement fits with what Mathlib already has (022, 166 and 171).
- `viable-con-definiciones-propias` (feasible with own definitions): some new, small, checkable definition is needed (004 and 178).
- `faltan-bases-revisado` (foundations missing, reviewed): whole theories are missing (001).
- `sin-revisar` (not reviewed): we have not looked at it in detail yet. We say **nothing** about these.
