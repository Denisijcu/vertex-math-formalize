# Familia 201: del artículo al enunciado en Lean

*English version: [201-statement.md](201-statement.md).*

**Artículo:** *A Counterexample to Kurosh's Division-Ring Problem* (OpenAI, 23 de septiembre de 2026), 45 páginas.
**Archivo Lean:** `lean/VMF/F201/Statement.lean`. **Mathlib:** la misma versión que openai/math (`d13f23b7`).

Solo el enunciado. La demostración es `sorry`.

## Qué dice el artículo (Teorema 1.1)

> Existe un anillo de división numerable *D* de característica cero, con centro *F* = Z(*D*), y elementos *x*, *y* ∈ *D* tales que
> *D* = *F*[*x*, *y*] = *F*(*x*, *y*), [*D* : *F*] = ∞, y todo elemento de *D* es algebraico sobre *F*.

El problema de Kurosh (1941) preguntaba si un anillo de división algebraico sobre su centro tiene que ser *localmente finito*: si todo subconjunto finito genera algo de dimensión finita sobre el centro. El teorema dice que no.

## Correspondencia línea por línea

| Artículo | Lean | Nota |
|---|---|---|
| existe un anillo de división *D* | `∃ (D : Type) (_ : DivisionRing D)` | |
| numerable | `Countable D` | |
| característica cero | `CharZero D` | |
| centro *F* = Z(*D*) | `Subring.center D` | El centro de verdad, no un subcuerpo central cualquiera (el artículo insiste en esto, sección 1). Mathlib lo define como subanillo; cuando `D` es anillo de división le da estructura de cuerpo (`Subring.instField`) y `D` es álgebra sobre él. |
| elementos *x*, *y* ∈ *D* | `∃ x y : D` | |
| *D* = *F*[*x*, *y*] | `Algebra.adjoin (Subring.center D) {x, y} = ⊤` | La subálgebra *unital* generada por *x*, *y* sobre el centro es todo *D*. Los generadores no tienen por qué conmutar. |
| *D* = *F*(*x*, *y*) | (no se escribe aparte) | Se deduce de lo anterior: el subanillo de división generado contiene la subálgebra generada, que ya es todo *D*. |
| [*D* : *F*] = ∞ | `¬ FiniteDimensional (Subring.center D) D` | |
| todo elemento es algebraico sobre *F* | `Algebra.IsAlgebraic (Subring.center D) D` | Cada elemento anula un polinomio no nulo con coeficientes en el centro; el polinomio puede depender del elemento, como en el artículo. |

## Lo que falta

1. ✅ Compila con la Mathlib de OpenAI (`lake build`, solo avisos de `sorry`).
2. Que un matemático revise esta tabla.
