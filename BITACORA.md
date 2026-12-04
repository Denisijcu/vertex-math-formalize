# Bitácora — Vertex Math Formalize

Proyecto aparte de vertex-math-verify, en `E:\vertex-math-formalize`. Protocolo de siempre: bilingüe (ES/EN),
`libro/` fuera del repo desde el principio, y al cerrar: bitácora → video → libro.

## Día 1 — 2 de diciembre de 2026

**Origen (22:06).** Mirando en Vertex Math Verify Studio la familia 001 (la conjetura de racionalidad de Milne),
Denis preguntó si podíamos hacerle un Lean. Respuesta: no. El enunciado habla de reducción módulo un primo y de
cohomología ℓ-ádica y cristalina, y eso no está en Lean. Escribir un enunciado "parecido" sería justo lo que el
verificador está hecho para detectar.

**Corrección mía (Claude).** En la primera respuesta dije que Mathlib no tenía variedades abelianas y que "ni el
enunciado" se podía escribir. Era demasiado fuerte. Al revisar el repo de OpenAI vi que sí formalizaron la conjetura de
Hodge para variedades abelianas CM, apoyándose en el proyecto externo `Paul-Lez/HodgeConjecture`, que trae
variedades abelianas sobre ℂ y su cohomología racional. Lo que falta para Milne es la parte en característica *p*:
reducción, cohomología ℓ-ádica y cristalina. La conclusión (no se puede hacer honestamente hoy) se mantiene; la razón
correcta es esa.

**Decisión.** Proyecto aparte, como pidió Denis. Objetivo: escribir enunciados honestos de familias sin Lean cuyo
enunciado quepa en Mathlib, y demostrar solo lo que de verdad se pueda (casos pequeños, lemas), diciéndolo con todas
las letras.

**Por qué OpenAI no publicó Lean de 128 familias** (Denis pidió dejarlo claro): `docs/por-que-sin-lean.md` y
`docs/why-no-lean.md`. Separan lo que dice OpenAI (en curso; ~42 % de resultados principales, 300/719; estado
"Partial progress"; revisión `unchecked`; método `agent`; "algunos resultados sin formalizar podrían tener problemas")
de lo que deducimos nosotros (faltan cimientos en Mathlib para la mayoría). OpenAI no da la razón familia por familia.

**Lista (`docs/familias-sin-lean.csv`).** Las 128 familias con área y título (de `resultados/catalogo.json` de
vertex-math-verify, clon de openai/math en el commit `3344da59`). Estados: `enunciado-viable` (029, 022, 164, 166, 171,
201, 239), `viable-con-definiciones-propias` (004, 178), `faltan-bases-revisado` (001) y `sin-revisar` (las otras 118,
sobre las que no afirmamos nada).

**Primer objetivo: familia 029** (Artin). El enunciado cabe en una línea; el artículo tiene 92 + 21 páginas.

**Esqueleto creado:** README (EN) + README.es, NOTICE, .gitignore (con `libro/`), BITACORA, docs/.
Siguiente paso: proyecto Lean fijado a la misma versión de Lean y Mathlib que openai/math, y el enunciado de la 029.

**Proyecto Lean (22:30).** `lean/` con `lean-toolchain` 4.34.1 y Mathlib fijado en `d13f23b7`, la misma revisión que
`openai/math/lean/lake-manifest.json` (comprobado en la PC). Así los enunciados usan el mismo vocabulario que los retos
de OpenAI. Disco E: con 483 GB libres.

**Enunciado de la 029** (`lean/VMF/F029/Statement.lean`): `Admissible`, `primitiveRootPrimesIn`, el Teorema 1.1
(`artin_lower_bound`) y su consecuencia de infinitud (`artin_infinitely_many`), los dos con `sorry`. La tabla artículo →
Lean está en `docs/029-enunciado.md` (EN: `029-statement.md`). Fuera por ahora: el Teorema 1.2 (ceros de funciones L de
Hecke) y el segundo manuscrito, que es condicional. No hay Lean en el entorno de Claude: el archivo no se ha compilado
todavía; lo compila Denis.

## Día 2 — 3 de diciembre de 2026

**Primera compilación (00:07).** Denis corrió en `lean\`: `lake update`, `lake exe cache get` (8908 archivos de la
caché de Mathlib descomprimidos, sin recompilar Mathlib) y `lake build`. Resultado: "Build completed successfully
(8926 jobs)", con solo dos avisos de `sorry` (líneas 27 y 34 de `Statement.lean`, los dos teoremas). El enunciado de
la 029 compila a la primera con la Mathlib de OpenAI. El truco de `GIT_CONFIG_COUNT` para `core.autocrlf=false`
funcionó: la caché coincidió.

**Primer teorema completo (07:52).** `lean/VMF/F029/Necessity.lean`: `admissible_of_infinitely_many`, que dice que si
un entero es raíz primitiva módulo infinitos primos, no es −1 ni un cuadrado. Es la mitad fácil de la conjetura de
Artin, la que el artículo usa para justificar "admisible"; **no** es Artin. Demostración: el orden de −1 divide a 2;
para p = 2k + 1, por Fermat, (r²)^k = 1, así que el orden de un cuadrado es ≤ k < p − 1 (el caso r ≡ 0 aparte). Solo
quedan p ≤ 3.
- Escrito sin poder compilar en el entorno de Claude. Compiló a la primera en la PC. Avisos de estilo de esta Mathlib
  (`haveI` → `have`; `push_neg` obsoleto, y no hacía falta porque `omega` entiende `¬ p ≤ 3`): corregidos.
- `lake build`: solo los dos avisos de `sorry` de `Statement.lean`.
- `lake env lean scripts\axiomas_029.lean`:
  - `admissible_of_infinitely_many` → `[propext, Classical.choice, Quot.sound]`. Sin `sorryAx`. ✅
  - `artin_infinitely_many` → `[propext, sorryAx, Classical.choice, Quot.sound]`. El control detecta el `sorry`,
    como debe. ✅

**Cuarto sello: nanoda (09:07).** Mismas herramientas de vertex-math-verify: `lean4export.exe` (v4.34.0 compilado con
4.34.1) y nanoda en la WSL Ubuntu-24.04 aislada, por la entrada estándar. Desde `lean\`:
`cmd /c "lake env …\lean4export.exe VMF.F029.Necessity -- VMF.F029.admissible_of_infinitely_many > ..\resultados\029_necesidad.ndjson"`
y `cmd /c "wsl -d Ubuntu-24.04 -- …/nanoda_bin /home/sandbox/nanoda_stdin.json < ..\resultados\029_necesidad.ndjson"`.
- Exportación: 31,4 MB. Contiene `admissible_of_infinitely_many` y `le_three_of_square`; no contiene `sorryAx`
  (comprobado con grep).
- nanoda: **"Checked 9263 declarations with no typechecker errors"**. La línea "Unable to print axioms" es la misma
  de siempre: el resumen final, no la verificación.
- Un tropiezo: el primer intento se lanzó desde la raíz del proyecto y elan no encontró `lean-toolchain` ("no default
  toolchain configured"). No hizo falta `elan default`: basta correrlo desde `lean\`.

**Estado del teorema `admissible_of_infinitely_many`:** compila ✅, solo axiomas estándar ✅, segundo núcleo ✅. El sello
de "mismo enunciado" no aplica: no es un reto de OpenAI sino un enunciado nuestro, y lo que hay que revisar es la tabla
de `docs/029-enunciado.md`.

**Pruebas de las definiciones (12:11).** `lean/VMF/F029/Examples.lean`: `admissible_two`; 2 es raíz primitiva módulo
3, 5, 11 y 13; y el control negativo, que módulo 7 el orden de 2 es 3 y no 6. Escrito sin compilar en el entorno de
Claude; compiló a la primera. Axiomas: `admissible_two`, `two_primitive_mod_thirteen` y
`two_not_primitive_mod_seven` → `[propext, Classical.choice, Quot.sound]`, sin `sorryAx`; `artin_infinitely_many`
sigue con `sorryAx`. Un aviso de estilo (línea 30, `<;>` innecesario porque módulo 3 solo queda el caso m = 1):
corregido. No demuestra nada de Artin; comprueba que las definiciones dicen lo que creemos.

**Familia 201, enunciado (13:14).** `lean/VMF/F201/Statement.lean`, Teorema 1.1 del artículo de Kurosh. Primer intento con
`Subfield.center`: **error mío**, ese nombre no existe en esta Mathlib ("Unknown constant"). Lo busqué en el código de
Mathlib de la PC: el centro es `Subring.center` (Mathlib/Algebra/Ring/Subring/Basic.lean), que para un anillo de
división trae estructura de cuerpo (`instField`), y `Algebra (Subring.center R) R` está en
Mathlib/Algebra/Algebra/Basic.lean. Cambiado en el `.lean` y en las dos tablas.
- Con `Subring.center` compila (13:31): "Build completed successfully (8929 jobs)", tres avisos de `sorry` (los dos de
  la 029 y `kurosh_counterexample` en `F201/Statement.lean:18`). El enunciado de la 201 queda escrito y compilado;
  falta la revisión de un matemático de `docs/201-enunciado.md`.

## Día 3 — 4 de diciembre de 2026

**Familia 164, enunciado (07:58).** `lean/VMF/F164/Statement.lean`: Teorema 1.1 del artículo de Hindman (sumas y
productos finitos monocromáticos), con la separación (1.1) completa. Decisiones: χ : ℕ → Fin r (ℕ de Mathlib incluye el
0; no cambia nada porque el teorema solo evalúa χ en números positivos); índices desde 0 (el a₁ del artículo es `a 0`);
potencia real (`Real.rpow`) porque D es real. Fuera por ahora: el Corolario 1.2, que el artículo dice que es elemental
(candidato a demostrarse entero). Tabla en `docs/164-enunciado.md` (EN: `164-statement.md`). Compiló a la primera:
"Build completed successfully (8930 jobs)", cuatro avisos de `sorry` (029 ×2, 201, 164).
- Al subir `VMF.lean`, el bridge rechazó sobrescribirlo sin haberlo leído; lo rehíce desde el shell de la PC.

**Familia 239, enunciado (08:39).** `lean/VMF/F239/Statement.lean`: Teorema 1.1 del artículo de matrices simétricas de
signos, Pr(det Aₙ = 0) = (1/2 + o(1))ⁿ. Sin teoría de la medida: `symSign n s` construye la matriz con los bits de la
diagonal y de encima de una tabla `s : Fin n → Fin n → Bool` (los de debajo no se usan), y `singProb n` es
#{s : det = 0} / 2^(n·n), que es la probabilidad del artículo porque cada matriz aparece el mismo número de veces.
(1/2 + o(1))ⁿ escrito como `singProb n ^ (1/n) → 1/2` (equivalente porque la probabilidad no es negativa). Fuera: el
segundo manuscrito (signos sesgados). Tabla en `docs/239-enunciado.md` (EN: `239-statement.md`). Compiló a la primera:
"Build completed successfully (8931 jobs)", cinco avisos de `sorry`.

**Plan acordado para probar en vertex-math-verify sin mezclar proyectos** (Denis, 08:00): (1) este proyecto adopta el
formato de retos de OpenAI (`lean/ComparatorChallenges/<Nombre>.lean` + `.json`); (2) vertex-math-verify lee una segunda
fuente, solo lectura, configurable, y en la app esos retos salen como "Vertex Math Formalize". La parte fácil de Artin
pasaría los cuatro sellos; los enunciados con `sorry` saldrían `CON_SORRY` y entrarían en "Revisar el enunciado".

**Formato de retos de OpenAI (09:23).** Paso 1 del plan. `lean/ComparatorChallenges/` con cinco retos, cada uno con su
`.lean` (definiciones + enunciado con `sorry`, como los de OpenAI) y su `.json` (los mismos campos que el de Catalan:
`challenge_module`, `solution_module`, `theorem_names`, `definition_names`, `enable_nanoda`, `permitted_axioms`, más
`vmf_family`, nuestro):
- `ArtinNecessity` → `VMF.F029.Necessity` (demostración completa: debería dar los cuatro sellos).
- `ArtinPrimitiveRoots` → `VMF.F029.Statement`; `HindmanSumsProducts` → `VMF.F164.Statement`;
  `KuroshDivisionRing` → `VMF.F201.Statement`; `SymmetricSignSingularity` → `VMF.F239.Statement` (deberían dar `CON_SORRY`).
- Antes de subirlos, un script comprobó que cada enunciado del reto es idéntico al de la solución, sin comentarios.
- `lakefile.toml`: segunda `lean_lib` `ComparatorChallenges` con `roots` uno por uno (sin módulo que los importe todos:
  los dos retos de la 029 definen el mismo `Admissible`).
- `lake build`: "Build completed successfully (8937 jobs)", once avisos de `sorry` (cinco de `VMF`, seis de los retos).
Siguiente: paso 2, que vertex-math-verify lea esta carpeta como segunda fuente, solo lectura.

**Artículo "¿Por qué 128 familias sin Lean?" (10:00).** Denis pidió una introducción con gancho sobre la pregunta que
desató esta investigación. Escrita como Claude Doc (pestañas Español e English) y copiada al repo como
`docs/por-que-128-familias.md` y `docs/why-128-families.md`, enlazada desde los dos README. Separa lo que dice OpenAI de
nuestra hipótesis (el límite está en el vocabulario de Mathlib), cuenta el método (el enunciado primero), lo que
llevamos y lo que no afirmamos. Para publicar en el Zulip de Lean hace falta antes: el repo en GitHub y la prueba de
ArtinNecessity con los cuatro sellos en vertex-math-verify.

**Cuatro sellos en vertex-math-verify 0.5.0 (10:09).** `ArtinNecessity` → `VERIFICADO`: compila, solo axiomas
estándar, **el enunciado del reto coincide con el de la demostración** (el sello que antes no aplicaba) y nanoda ok con
9263 declaraciones. El teorema fácil de la 029 queda con los cuatro sellos. Antes, regresión: `AbhyankarSathaye` de
OpenAI sigue igual (nanoda 13.555).
- `ArtinPrimitiveRoots` → `CON_SORRY` en vertex-math-verify, con `sorryAx` en los axiomas: el enunciado de Artin sigue sin
  demostrar y el verificador lo dice. La ficha de la familia 029 muestra "1 de 2 verificados".
  Detalle de la salida: los dos teoremas (`artin_lower_bound`, `artin_infinitely_many`) traen `sorryAx`, y el comparador
  dice **"coincide"** en los dos: el enunciado del reto y el de `Statement.lean` son exactamente el mismo, aunque falte la
  demostración.

**Repo y licencia (10:20).** Denis creó el repo `github.com/Denisijcu/vertex-math-formalize` y subió el README. Licencia
escogida por Denis: **Apache-2.0** (la misma que vertex-math-verify y openai/math): `LICENSE` con el texto oficial,
`NOTICE` con el copyright de Denis Sánchez Leyva — Vertex Coders LLC, y una sección de licencia en los dos README.
`.gitattributes` con LF para todo el texto (el aviso de CRLF de git al primer commit).
- Subido (10:23): commit `d5149f0` en `github.com/Denisijcu/vertex-math-formalize`, 41 archivos. Comprobado con un clon
  limpio: nada de `.lake` ni `resultados`, finales de línea LF, y `Necessity.lean` idéntico al de la PC.
- Zulip (10:47): mensaje publicado en leanprover.zulipchat.com, canal *Machine Learning for Theorem Proving*,
  tema "Lean statements for openai/math families with no Lean". Pide revisión de la fidelidad de los enunciados
  y declara la ayuda de IA. LinkedIn queda para después de las primeras respuestas.
- DEV (14:10): artículo publicado en dev.to/denisijcu ("Why do 128 of OpenAI's math families have no Lean?
  I started writing the statements"), durante la Global Hack Week: Open Source de MLH.

## Meta acordada (4 dic 2026)
- Denis: llegar a **28 enunciados** (o los más fáciles de las 128 familias), a un ritmo de 2 o 3 nuevos por día.
- Las verificaciones de vertex-math-verify las va haciendo Denis por su cuenta, poco a poco.
- Estado hoy: 4 compilados (029, 164, 201, 239), 3 viables (022, 166, 171), 2 viables con definiciones propias
  (004, 178), 1 revisado sin bases (001), 118 sin revisar.
- 022 y 171 (14:40): enunciados escritos. 022 compila a la primera. 171 falló: en esta Mathlib `symm` y `loopless`
  de `SimpleGraph` son las clases `Std.Symm`/`Std.Irrefl`, no funciones; corregido con constructores anónimos.
  Fallo mío: escribí la forma antigua sin comprobarla.
- 022 y 171 compilados (14:54): `lake build` completo, solo avisos de `sorry`. Los `decide` del cubo necesitaron el
  lema `cube_adj` (la adyacencia guardada en el grafo no se ve al buscar `Decidable`). Van 6 de 28.
