# ¿Por qué 128 familias sin Lean?

*English version: [why-128-families.md](why-128-families.md). Diciembre de 2026.*

## La pregunta

En un experimento, a veces el dato más revelador no es lo que se mide sino lo que falta. OpenAI publicó 730 manuscritos de matemáticas escritos por una IA, agrupados en 375 familias, y acompañó 247 de ellas con demostraciones en Lean, el lenguaje en el que una computadora revisa cada paso lógico. Las otras **128 familias no tienen Lean**.

Durante cuatro días nos dedicamos a lo que sí estaba: comprobamos en una PC con Windows 23 de esos retos formales, con cuatro sellos y dos núcleos independientes. Pero la ausencia seguía ahí, como un hueco en una tabla periódica. Y un hueco, en ciencia, es una pregunta: **¿por qué esas 128 no?**

¿Es que no se pueden formalizar? ¿Que nadie lo ha intentado todavía? ¿Que lo que dicen no aguantaría la prueba? Esa pregunta es la que desató esta segunda investigación. Y para contestarla no basta con especular: hay que intentarlo.

## Lo que dice OpenAI, y lo que no dice

Lo primero en cualquier investigación es leer la fuente antes de suponer. En su propio repositorio, OpenAI escribe:

- que la colección tiene resultados en distintas etapas de verificación, que no todos tienen Lean y que irá añadiendo formalizaciones;
- que algunos de los resultados sin formalizar podrían tener problemas;
- que los manuscritos son datos de investigación en bruto, no artículos pulidos;
- que lleva formalizados 300 de 719 resultados principales, alrededor del 42 %, con el estado general en "progreso parcial", la revisión marcada como `unchecked` y las formalizaciones hechas por un agente.

Lo que **no** dice es el porqué de cada familia. No afirma que esas 128 sean imposibles de formalizar, ni que estén mal. Deja la pregunta abierta, y eso es una invitación.

## Nuestra hipótesis: el límite está en los cimientos

Nuestra hipótesis, y la marcamos como tal, es que en la mayoría de los casos el obstáculo no es la demostración sino el **vocabulario**. Antes de demostrar algo en Lean hay que poder *escribirlo*, y eso exige que los objetos de los que habla existan en Mathlib, la biblioteca matemática de Lean.

Las áreas apuntan en esa dirección. De las 128 familias, 28 son de geometría algebraica y compleja, 15 de topología, 14 de teoría de números y 14 de geometría diferencial: territorios donde Mathlib todavía no tiene muchas de las teorías que esos artículos dan por hechas.

Un ejemplo que revisamos a fondo: la familia 001, sobre la conjetura de racionalidad de Milne. OpenAI sí formalizó un resultado vecino sobre variedades abelianas, apoyándose en un proyecto externo que las trae sobre los números complejos. Pero el enunciado de Milne habla de reducción módulo un primo y de cohomología ℓ-ádica y cristalina, y esa parte no existe todavía en Lean. Escribir un enunciado "parecido" sería exactamente lo que un verificador debe detectar.

La hipótesis hace una predicción que se puede poner a prueba: **si el problema es el vocabulario, las familias que hablan de objetos que Mathlib ya tiene deberían poder enunciarse**. Números primos, grafos, matrices, anillos de división, coloraciones de los enteros. Fuimos a comprobarlo.

## El método: el enunciado primero

Un enunciado formal es un contrato. Si está mal escrito, la demostración más perfecta demuestra otra cosa, y todos los sellos salen en verde igual. Por eso el método invierte el orden habitual: **primero el enunciado, con todo el cuidado, y solo después, si se puede, la demostración**.

1. Leer el teorema exacto del artículo, no el resumen.
2. Escribirlo en Lean con la misma versión de Mathlib que usa OpenAI, para hablar su mismo idioma.
3. Dejar por escrito, línea por línea, cómo cada parte del artículo se convierte en Lean, y por qué.
4. Compilarlo. Un enunciado que no compila no es un enunciado.
5. Ponerlo en el mismo formato que los retos de OpenAI, para que el verificador lo trate igual.
6. Demostrar solo lo que de verdad se pueda demostrar, y decir con todas las letras qué es y qué no es.

La regla que lo sostiene todo es la misma del primer proyecto: un `sorry` no se esconde. Un enunciado sin demostración sale `CON_SORRY`, y eso es un resultado honesto, no un fracaso.

## Lo que llevamos, y lo que no afirmamos

La predicción se cumplió en los cuatro casos que probamos: los cuatro enunciados compilaron con la Mathlib de OpenAI, tres de ellos al primer intento.

| Familia | Problema | Enunciado en Lean | Demostración |
| --- | --- | --- | --- |
| 029 | Raíces primitivas de Artin (1927) | Compila | `sorry`; la mitad fácil, demostrada |
| 164 | Sumas y productos finitos de Hindman | Compila | `sorry` |
| 201 | Problema de Kurosh para anillos de división (1941) | Compila | `sorry` |
| 239 | Singularidad de matrices simétricas de signos | Compila | `sorry` |

La "mitad fácil" de Artin es el recíproco que el propio artículo usa para justificar la palabra "admisible": si un entero es raíz primitiva módulo infinitos primos, no es −1 ni un cuadrado. Está demostrada entera, solo usa los tres axiomas estándar, y el segundo núcleo, nanoda, la revisó desde cero: 9263 declaraciones sin un error.

Y lo que no afirmamos, con la misma claridad:

- **No hemos demostrado ninguno de los cuatro teoremas principales.** Sus artículos tienen entre 45 y 92 páginas de matemática de investigación.
- **No sabemos todavía si nuestros enunciados son fieles.** Por eso cada uno viene con su tabla del artículo al Lean.
- **No decimos nada de las 118 familias que no hemos revisado.** La hipótesis de los cimientos es solo eso, una hipótesis.

## Una invitación a los matemáticos

Cuando OpenAI publicó sus manuscritos, muchos matemáticos sintieron que la partida se jugaba sin ellos. Este proyecto parte de la idea contraria: **la pregunta más importante de todas es suya**. Una máquina puede comprobar que una demostración es correcta. Solo una persona que conoce el campo puede decir si el enunciado dice lo que promete el artículo.

Cada uno de nuestros cuatro enunciados está abierto a esa revisión, con su tabla del artículo al Lean y su página en Vertex Math Verify Studio para dejar un veredicto firmado: fiel, más débil o dudoso. Si encuentras un error, ese es el mejor resultado posible: habremos aprendido algo que ningún compilador podía decirnos.

La IA produce. Lean comprueba. Las personas deciden qué significa.
