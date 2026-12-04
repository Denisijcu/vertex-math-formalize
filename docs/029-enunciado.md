# Familia 029: del artículo al enunciado en Lean

*English version: [029-statement.md](029-statement.md).*

**Artículo:** *Primitive roots for every admissible integer base* (OpenAI, 4 de octubre de 2026), 92 páginas.
**Archivo Lean:** `lean/VMF/F029/Statement.lean`. **Mathlib:** la misma versión que openai/math (`d13f23b7`).

Solo el enunciado. Las dos demostraciones son `sorry`.

## Qué dice el artículo (Teorema 1.1)

> Para todo entero admisible *a* hay constantes *c_a* > 0 y *x_a* ≥ 2 tales que, para todo real *x* ≥ *x_a*,
> #{*p* primo : *x* < *p* < 2*x*, *p* ∤ *a*, ord_p(*a*) = *p* − 1} ≥ *c_a* · *x* / (log *x*)².

"Admisible" significa: *a* ≠ −1 y *a* no es el cuadrado de un entero.

## Correspondencia línea por línea

| Artículo | Lean | Nota |
|---|---|---|
| *a* entero | `a : ℤ` | |
| *a* ≠ −1 y no es un cuadrado | `Admissible a := a ≠ -1 ∧ ¬ IsSquare a` | `IsSquare a` en Mathlib: existe `r` con `a = r * r`. |
| *p* primo | `p.Prime` (con `p : ℕ`) | |
| *x* < *p* < 2*x* | `x < (p : ℝ) ∧ (p : ℝ) < 2 * x` | *x* es real, como en el artículo. |
| *p* ∤ *a* | `¬ ((p : ℤ) ∣ a)` | Es redundante (si *p* ∣ *a*, el orden de 0 es 0 ≠ *p* − 1), pero lo dejamos porque el artículo lo escribe. |
| ord_p(*a*) = *p* − 1 | `orderOf (a : ZMod p) = p - 1` | `orderOf` es el menor *k* > 0 con *a*^*k* = 1 en `ZMod p`, la definición del artículo. |
| #{…} | `(primitiveRootPrimesIn a x).ncard` | El conjunto es finito (todo *p* < 2*x*), así que `ncard` es su número de elementos. |
| log *x* | `Real.log x` | Logaritmo natural. Con *x* ≥ 2, log *x* > 0. |
| existen *c_a* > 0, *x_a* ≥ 2, para todo *x* ≥ *x_a* | `∃ c, 0 < c ∧ ∃ x₀, 2 ≤ x₀ ∧ ∀ x, x₀ ≤ x → …` | Las constantes dependen de *a*, como en el artículo. |

**Consecuencia** (`artin_infinitely_many`): todo *a* admisible es raíz primitiva módulo infinitos primos. El artículo la presenta como consecuencia directa del Teorema 1.1.

## Qué dejamos fuera, y por qué

- **El Teorema 1.2** (ninguna función L de Hecke de un cuerpo ciclotómico que contenga μ₁₂ tiene ceros con Re *s* > 1 − 10⁻⁶). Necesita caracteres de Hecke sobre el grupo de clases de ideles. No lo enunciamos hasta revisar si la versión de Mathlib que usamos lo permite sin definiciones nuestras.
- **El segundo manuscrito** de la familia (*Simultaneous primitive roots: a conditional lower bound for prime bases*). Es un resultado condicional; por ahora queda fuera.

## Lo que falta

1. ✅ Compila con la Mathlib de OpenAI (`lake build`, solo avisos de `sorry`).
2. Que un matemático revise la correspondencia de esta tabla. Esa revisión es la que da valor al enunciado.
