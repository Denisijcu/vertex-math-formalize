# Familia 171: del artículo al enunciado en Lean

*English version: [171-statement.md](171-statement.md).*

**Artículo:** *The hypercube Ramsey number has linear order* (OpenAI, 23 de septiembre de 2026), 172 páginas.
**Archivo Lean:** `lean/VMF/F171/Statement.lean`. **Mathlib:** la misma versión que openai/math (`d13f23b7`).

Solo el enunciado. La demostración es `sorry`.

## Qué dice el artículo (Teorema 1.1)

> Sea Qₙ el grafo con vértices {0, 1}ⁿ, donde dos vértices son vecinos cuando difieren en exactamente una coordenada. Para un grafo finito H, sea R(H) el menor entero positivo M tal que toda coloración roja/azul de las aristas de K_M contiene un subgrafo monocromático isomorfo a H (no tiene que ser inducido).
> Hay una constante absoluta C > 0 tal que R(Qₙ) ≤ C · 2ⁿ para todo entero n ≥ 0.

Es la conjetura de Burr y Erdős (1975) sobre el cubo.

## Correspondencia línea por línea

| Artículo | Lean | Nota |
|---|---|---|
| Qₙ, vértices {0, 1}ⁿ, vecinos si difieren en una coordenada | `cube n : SimpleGraph (Fin n → Bool)` con `Adj x y := hammingDist x y = 1` | Distancia de Hamming 1 es exactamente "difieren en una coordenada". |
| coloración roja/azul de las aristas de K_M | `G : SimpleGraph (Fin M)` (rojo) y `Gᶜ` (azul) | Cada arista de K_M está en `G` o en su complemento, nunca en los dos. |
| subgrafo monocromático isomorfo a H, no necesariamente inducido | `Contains H G := ∃ f : H →g G, Function.Injective f` | Un homomorfismo inyectivo es una copia de H como subgrafo. Usamos esto y no `↪g` porque en Mathlib `↪g` es una copia **inducida**, que el artículo no pide. |
| ∃ C > 0, ∀ n ≥ 0, R(Qₙ) ≤ C · 2ⁿ | `∃ C : ℝ, 0 < C ∧ ∀ n M : ℕ, C * 2 ^ n ≤ M → ∀ G, Contains (cube n) G ∨ Contains (cube n) Gᶜ` | Ver abajo. |

## Por qué no definimos R(H)

La forma directa sería definir `R(H) := sInf {M | …}` y escribir `R(Qₙ) ≤ C · 2ⁿ`. Tiene una trampa: en Lean, el ínfimo de un conjunto vacío de naturales es 0. Si la definición tuviera un error que dejara el conjunto vacío, el enunciado se volvería trivialmente cierto y ningún sello lo detectaría.

Por eso enunciamos la propiedad que R(Qₙ) ≤ C · 2ⁿ significa: **todo** M ≥ C · 2ⁿ obliga a un Qₙ monocromático. Las dos formas son equivalentes cuando se cuantifica sobre C:
- Si R(Qₙ) ≤ C · 2ⁿ, todo M ≥ C · 2ⁿ es ≥ R(Qₙ) y, como la propiedad se hereda a M mayores, obliga a un Qₙ monocromático.
- Si todo M ≥ C · 2ⁿ obliga, entonces R(Qₙ) ≤ ⌈C · 2ⁿ⌉ ≤ (C + 1) · 2ⁿ, y basta con cambiar C por C + 1.

## Comprobaciones pequeñas (demostradas, sin `sorry`)

En `lean/VMF/F171/Examples.lean`: en Q₂, `00` y `01` son vecinos y `00` y `11` no; en Q₃, `010` y `110` son vecinos; y Qₙ está contenido en sí mismo.

## Lo que falta

1. ✅ Compila con la Mathlib de OpenAI (`lake build`, solo avisos de `sorry`).
2. Que un matemático revise esta tabla, en especial la equivalencia de arriba.
