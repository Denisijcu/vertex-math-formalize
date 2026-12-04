# ¿Por qué 128 familias no tienen Lean?

*English version: [why-no-lean.md](why-no-lean.md).*

Este documento separa dos cosas que es fácil mezclar: **lo que dice OpenAI** y **lo que deducimos nosotros**. Todo lo que dice OpenAI está citado de su repositorio `openai/math` (commit `3344da59`, 24 de noviembre de 2026). Lo demás es nuestra lectura, y así se marca.

## Lo que dice OpenAI

OpenAI no explica familia por familia por qué una no tiene Lean. Lo que sí escribe es esto:

- En su README dice que la colección tiene resultados **"en distintas etapas de verificación"**, que **no todos** tienen formalización en Lean y que **irán añadiendo formalizaciones a medida que las obtengan**.
- En el mismo README avisa de que **algunos de los resultados sin formalizar podrían tener problemas**, y que intentarán arreglarlos rápido.
- También dice que los manuscritos deben entenderse como **"datos de investigación en bruto"** y no como artículos pulidos.
- En su historial de cambios, la cuenta oficial es de **300 de 719 resultados principales formalizados, alrededor del 42 %**.
- El catálogo de formalizaciones (`lean/formalization.yaml`) marca el estado general como **"Partial progress"** (progreso parcial). La revisión figura como **`unchecked`**, y como método de formalización aparece **`agent`**: las formalizaciones las hizo un agente.

En resumen, según OpenAI la formalización es un trabajo en curso. No dicen que esas 128 familias no se puedan formalizar, ni dan la razón de cada una.

Una nota sobre las cifras: OpenAI cuenta *resultados principales* (300 de 719), y nuestro verificador cuenta *familias* (247 de 375 con Lean, 128 sin Lean). Son unidades distintas, por eso los porcentajes no coinciden.

## Lo que deducimos nosotros

Esto es **nuestra interpretación**, no una afirmación de OpenAI. Agrupamos las 128 familias por área (el área es la que les asigna OpenAI):

| Área | Familias sin Lean |
|---|--:|
| Geometría algebraica y compleja | 28 |
| Topología | 15 |
| Teoría de números | 14 |
| Geometría diferencial | 14 |
| Probabilidad y mecánica estadística | 10 |
| Álgebra | 8 |
| Física matemática | 8 |
| Análisis real y complejo | 5 |
| Ciencias de la computación teóricas | 5 |
| Ecuaciones en derivadas parciales | 5 |
| Combinatoria | 4 |
| Álgebras de operadores | 4 |
| Sistemas dinámicos y teoría ergódica | 3 |
| Geometría convexa y métrica | 2 |
| Teoría de grupos | 2 |
| Análisis funcional | 1 |

La explicación más probable, para la mayoría, es que **a Mathlib le faltan los cimientos**. Para formalizar un resultado hace falta, primero, poder *escribir el enunciado*, y eso exige que existan en Lean los objetos de los que habla:

- **Faltan objetos enteros.** Muchos resultados de probabilidad crítica hablan de curvas SLE, ensambles CLE o el campo libre gaussiano. Otros, de teoría de números, hablan de representaciones de Galois *p*-ádicas, formas automorfas o el programa de Langlands. Gran parte de esa teoría aún no está en Mathlib.
- **A veces el objeto existe, pero falta una parte.** Ejemplo revisado: la familia 001 (la conjetura de racionalidad de Milne). OpenAI sí formalizó un resultado vecino, la conjetura de Hodge para variedades abelianas CM, apoyándose en un proyecto externo (`Paul-Lez/HodgeConjecture`) que trae variedades abelianas sobre ℂ y su cohomología racional. Pero el enunciado de Milne habla de la reducción módulo un primo y de cohomología **ℓ-ádica** y **cristalina**, y esa parte no está.
- **Los algoritmos necesitan un modelo de cómputo.** Varios resultados de ciencias de la computación afirman cosas como "en tiempo O(2^0,49n)". Para enunciar eso con rigor hace falta formalizar un modelo de máquina y medir el tiempo, cosa que se puede hacer pero que hay que construir.
- **Algunos sí se podrían enunciar.** Unas pocas familias hablan de objetos que Mathlib ya tiene: números primos, grafos, matrices, anillos de división, colorear los enteros. Para esas, el enunciado es viable. La demostración, en cambio, es un artículo de investigación de 45 a 172 páginas.

Esa última categoría es la que aborda este proyecto.

## Lo que hemos revisado de verdad

Para no afirmar más de lo que sabemos, `familias-sin-lean.csv` marca cada familia con uno de estos estados:

- `enunciado-compilado`: el enunciado ya está escrito en Lean y compila con la Mathlib de OpenAI (029, 164, 201 y 239).
- `enunciado-viable`: lo revisamos y creemos que el enunciado cabe con lo que ya tiene Mathlib (022, 166 y 171).
- `viable-con-definiciones-propias`: hay que escribir alguna definición nueva, pequeña y comprobable (004 y 178).
- `faltan-bases-revisado`: lo revisamos y faltan teorías enteras (001).
- `sin-revisar`: aún no lo hemos mirado con detalle. **No** decimos nada sobre estas.
