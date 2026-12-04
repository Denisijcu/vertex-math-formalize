# Why 128 families without Lean?

*Versión en español: [por-que-128-familias.md](por-que-128-familias.md). December 2026.*

## The question

In an experiment, the most revealing data point is sometimes not what you measure but what is missing. OpenAI published 730 AI-written mathematics manuscripts, grouped into 375 families, and backed 247 of them with proofs in Lean, the language in which a computer checks every logical step. The other **128 families have no Lean**.

For four days we worked on what was there: on a Windows PC we checked 23 of those formal challenges, with four seals and two independent kernels. But the absence was still there, like a gap in a periodic table. And a gap, in science, is a question: **why not those 128?**

Is it that they cannot be formalized? That nobody has tried yet? That what they claim would not survive the test? That question is what set off this second investigation. And it cannot be answered by speculating: you have to try.

## What OpenAI says, and what it does not

The first step in any investigation is to read the source before assuming. In its own repository, OpenAI writes:

- that the collection includes results at different stages of verification, that not all have Lean, and that it will add formalizations;
- that some of the unformalized results could have issues;
- that the manuscripts are raw research data, not polished papers;
- that 300 of 719 top-line results are formalized, about 42%, with the overall status at "partial progress", review marked `unchecked`, and the formalizations done by an agent.

What it does **not** say is the reason for each family. It does not claim those 128 are impossible to formalize, nor that they are wrong. It leaves the question open, and that is an invitation.

## Our hypothesis: the limit is in the foundations

Our hypothesis, and we label it as such, is that in most cases the obstacle is not the proof but the **vocabulary**. Before proving something in Lean you must be able to *write it*, and that requires the objects it talks about to exist in Mathlib, Lean's mathematics library.

The areas point that way. Of the 128 families, 28 are in algebraic and complex geometry, 15 in topology, 14 in number theory and 14 in differential geometry: territory where Mathlib still lacks many of the theories those papers take for granted.

An example we reviewed in depth: family 001, on Milne's rationality conjecture. OpenAI did formalize a neighbouring result on abelian varieties, building on an external project that provides them over the complex numbers. But Milne's statement involves reduction modulo a prime and ℓ-adic and crystalline cohomology, and that part does not exist in Lean yet. Writing a statement that only "looks like" it would be exactly what a verifier must catch.

The hypothesis makes a testable prediction: **if the problem is vocabulary, families that talk about objects Mathlib already has should be statable**. Primes, graphs, matrices, division rings, colorings of the integers. We went to check.

## The method: the statement first

A formal statement is a contract. If it is written wrong, the most perfect proof proves something else, and every seal still comes out green. So the method reverses the usual order: **the statement first, with full care, and only then, if possible, the proof**.

1. Read the paper's exact theorem, not the summary.
2. Write it in Lean with the same Mathlib version OpenAI uses, to speak its language.
3. Record, line by line, how each part of the paper becomes Lean, and why.
4. Build it. A statement that does not compile is not a statement.
5. Put it in the same format as OpenAI's challenges, so the verifier treats it the same way.
6. Prove only what can really be proved, and say plainly what it is and what it is not.

The rule that holds it all together is the same as in the first project: a `sorry` is never hidden. A statement without a proof comes out `CON_SORRY`, and that is an honest result, not a failure.

## What we have, and what we do not claim

The prediction held in the four cases we tried: all four statements built with OpenAI's Mathlib, three of them on the first attempt.

| Family | Problem | Lean statement | Proof |
| --- | --- | --- | --- |
| 029 | Artin's primitive roots (1927) | Builds | `sorry`; the easy half, proved |
| 164 | Hindman's finite sums and products | Builds | `sorry` |
| 201 | Kurosh's problem for division rings (1941) | Builds | `sorry` |
| 239 | Singularity of symmetric sign matrices | Builds | `sorry` |

The "easy half" of Artin is the converse the paper itself uses to justify the word "admissible": if an integer is a primitive root modulo infinitely many primes, it is not −1 and not a square. It is fully proved, uses only the three standard axioms, and the second kernel, nanoda, re-checked it from scratch: 9,263 declarations without an error.

And what we do not claim, just as clearly:

- **We have not proved any of the four main theorems.** Their papers run from 45 to 92 pages of research mathematics.
- **We do not yet know whether our statements are faithful.** That is why each comes with its paper-to-Lean table.
- **We say nothing about the 118 families we have not reviewed.** The foundations hypothesis is just that, a hypothesis.

## An invitation to mathematicians

When OpenAI published its manuscripts, many mathematicians felt the game was being played without them. This project starts from the opposite idea: **the most important question of all is theirs**. A machine can check that a proof is correct. Only someone who knows the field can say whether the statement says what the paper promises.

Each of our four statements is open to that review, with its paper-to-Lean table and its page in Vertex Math Verify Studio for leaving a signed verdict: faithful, weaker or doubtful. If you find a mistake, that is the best possible outcome: we will have learned something no compiler could tell us.

AI produces. Lean checks. People decide what it means.
