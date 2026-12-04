# Familia 239: del artículo al enunciado en Lean

*English version: [239-statement.md](239-statement.md).*

**Artículo:** *The sharp exponential rate of singularity for symmetric Bernoulli matrices* (OpenAI, 3 de octubre de 2026), 67 páginas.
**Archivo Lean:** `lean/VMF/F239/Statement.lean`. **Mathlib:** la misma versión que openai/math (`d13f23b7`).

Solo el enunciado. La demostración es `sorry`.

## Qué dice el artículo (Teorema 1.1)

> Sea *A*ₙ una matriz simétrica *n* × *n* cuyas entradas de la diagonal y de encima son signos ±1 independientes y uniformes. Entonces
> Pr(det *A*ₙ = 0) = (1/2 + *o*(1))ⁿ = 2^(−*n*+*o*(*n*)) cuando *n* → ∞.

El artículo explica por qué 1/2 es el número natural: dos filas dadas son iguales con probabilidad 2⁻ⁿ, y eso ya hace la matriz singular. El teorema dice que no hay otra causa más probable.

## Correspondencia línea por línea

| Artículo | Lean | Nota |
|---|---|---|
| matriz simétrica *n* × *n* de signos | `symSign n s : Matrix (Fin n) (Fin n) ℤ` | La entrada (*i*, *j*) es +1 o −1 según el bit `s i j` si *i* ≤ *j*, o `s j i` si *i* > *j*. Es simétrica por construcción. |
| entradas de la diagonal y de encima, independientes y uniformes | `s` uniforme entre las 2^(*n*·*n*) tablas `Fin n → Fin n → Bool` | Los bits de debajo de la diagonal no se usan. Por eso, contar sobre todas las tablas da la misma probabilidad que el artículo: cada matriz aparece el mismo número de veces. Así nos ahorramos la teoría de la medida y la probabilidad es un cociente de conteos. |
| Pr(det *A*ₙ = 0) | `singProb n` = #{*s* : det = 0} / 2^(*n*·*n*) | |
| Pr = (1/2 + *o*(1))ⁿ | `Tendsto (fun n => singProb n ^ (1 / n)) atTop (𝓝 (1/2))` | Son equivalentes porque la probabilidad no es negativa: si Pr = (1/2 + εₙ)ⁿ con εₙ → 0, entonces Pr^(1/*n*) = 1/2 + εₙ → 1/2; y al revés, basta tomar εₙ = Pr^(1/*n*) − 1/2. La potencia es la real (`Real.rpow`). |

## Qué dejamos fuera

- **El segundo manuscrito** de la familia, con signos sesgados (+1 con probabilidad *p* ≠ 1/2), donde la tasa es (*p*² + (1 − *p*)² + *o*(1))ⁿ. Ahí la probabilidad ya no es un conteo uniforme y hay que escribir los pesos; queda para después.

## Lo que falta

1. ✅ Compila con la Mathlib de OpenAI (`lake build`, solo avisos de `sorry`).
2. Que un matemático revise esta tabla, sobre todo la equivalencia de la última fila.
