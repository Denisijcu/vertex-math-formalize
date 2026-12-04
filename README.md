# Vertex Math Formalize

*Versión en español: [README.es.md](README.es.md).*

A companion project to [vertex-math-verify](https://github.com/Denisijcu/vertex-math-verify). OpenAI's `openai/math` repository has 375 families of AI-written manuscripts; **128 have no Lean formalization**. This project picks the few whose **statements** can be written honestly with what Mathlib already provides, and formalizes them as challenges in the same format as OpenAI's, so that the verifier and mathematicians can check them.

## What this project is, and is not

- **It writes statements, carefully.** Each statement is a Lean file ending in `sorry`, in the same challenge format OpenAI uses. A statement is only useful if it says exactly what the paper says, so every one is checked against the paper and left open for mathematicians to review.
- **It does not claim proofs it does not have.** The papers behind these results run from 45 to 172 pages of research mathematics. Where we prove something, such as a small case or a lemma, we say exactly what, and it goes through the same four seals as vertex-math-verify.
- **It does not invent foundations.** If a statement needs a theory Mathlib lacks, it stays out.

## Why 128 families have no Lean

The story and the question behind this project: [docs/why-128-families.md](docs/why-128-families.md).


See [docs/why-no-lean.md](docs/why-no-lean.md): what OpenAI says, kept apart from what we infer. The per-family list is in [docs/familias-sin-lean.csv](docs/familias-sin-lean.csv).

## First target

**Family 029: primitive roots for every admissible integer base (Artin).** For every integer *a* that is neither −1 nor a perfect square, *a* is a primitive root modulo infinitely many primes.

## Status

Starting. See [BITACORA.md](BITACORA.md).

## Attribution

Copyright 2026 Denis Sánchez Leyva — Vertex Coders LLC. Licensed under the Apache License 2.0: see [LICENSE](LICENSE) and [NOTICE](NOTICE). If you reuse this work, keep the copyright and the NOTICE, and say what you changed.

The results, titles and manuscripts belong to OpenAI's `openai/math` repository (Apache-2.0). This project is not affiliated with OpenAI.
