# Vertex Math Formalize

*English version: [README.md](README.md).*

Proyecto compañero de [vertex-math-verify](https://github.com/Denisijcu/vertex-math-verify). El repositorio `openai/math` de OpenAI tiene 375 familias de manuscritos escritos por una IA, y **128 no tienen formalización en Lean**. Este proyecto escoge las pocas cuyo **enunciado** se puede escribir de forma honesta con lo que ya trae Mathlib, y las formaliza como retos en el mismo formato que los de OpenAI, para que el verificador y los matemáticos las comprueben.

## Qué es este proyecto y qué no

- **Escribe enunciados, con cuidado.** Cada enunciado es un archivo Lean que termina en `sorry`, en el mismo formato de reto que usa OpenAI. Un enunciado solo sirve si dice exactamente lo que dice el artículo, así que cada uno se compara con el artículo y queda abierto a la revisión de los matemáticos.
- **No afirma demostraciones que no tiene.** Los artículos detrás de estos resultados son de 45 a 172 páginas de matemática de investigación. Cuando demostremos algo, como un caso pequeño o un lema, diremos exactamente qué, y pasará por los mismos cuatro sellos que en vertex-math-verify.
- **No se inventa cimientos.** Si un enunciado necesita una teoría que Mathlib no tiene, se queda fuera.

## Por qué 128 familias no tienen Lean

La historia y la pregunta detrás de este proyecto: [docs/por-que-128-familias.md](docs/por-que-128-familias.md).


Ver [docs/por-que-sin-lean.md](docs/por-que-sin-lean.md): lo que dice OpenAI, separado de lo que deducimos nosotros. La lista familia por familia está en [docs/familias-sin-lean.csv](docs/familias-sin-lean.csv).

## Primer objetivo

**Familia 029: raíces primitivas para toda base entera admisible (Artin).** Para todo entero *a* que no sea −1 ni un cuadrado perfecto, *a* es raíz primitiva módulo infinitos primos.

## Estado

Empezando. Ver [BITACORA.md](BITACORA.md).

## Atribución

Copyright 2026 Denis Sánchez Leyva — Vertex Coders LLC. Licencia Apache 2.0: ver [LICENSE](LICENSE) y [NOTICE](NOTICE). Si reutilizas este trabajo, conserva el copyright y el NOTICE, e indica qué cambiaste.

Los resultados, títulos y manuscritos pertenecen al repositorio `openai/math` de OpenAI (Apache-2.0). Este proyecto no está afiliado a OpenAI.
