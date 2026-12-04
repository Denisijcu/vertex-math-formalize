/-
Vertex Math Formalize — familia 171, comprobaciones pequeñas de la definición del cubo.

No demuestran el Teorema 1.1. Sirven para ver que `cube` es el `Q_n` del artículo: vecinos
cuando difieren en una sola coordenada, y nada más.
-/
import VMF.F171.Statement

namespace VMF.F171

/-- La adyacencia del cubo, desplegada: ser vecinos es tener distancia de Hamming 1. -/
lemma cube_adj {n : ℕ} (x y : Fin n → Bool) : (cube n).Adj x y ↔ hammingDist x y = 1 :=
  Iff.rfl

/-- En `Q_2`, `00` y `01` son vecinos (difieren en una coordenada). -/
example : (cube 2).Adj ![false, false] ![false, true] := by rw [cube_adj]; decide

/-- En `Q_2`, `00` y `11` no son vecinos (difieren en dos coordenadas). -/
example : ¬ (cube 2).Adj ![false, false] ![true, true] := by rw [cube_adj]; decide

/-- En `Q_3`, `010` y `110` son vecinos. -/
example : (cube 3).Adj ![false, true, false] ![true, true, false] := by rw [cube_adj]; decide

/-- `Q_n` está dentro de sí mismo (la identidad es un homomorfismo inyectivo). -/
lemma contains_self (n : ℕ) : Contains (cube n) (cube n) :=
  ⟨SimpleGraph.Hom.id, Function.injective_id⟩

end VMF.F171
