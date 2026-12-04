/-
Vertex Math Formalize — familia 029, la mitad fácil: la admisibilidad es NECESARIA.

El artículo (sección 1) justifica la definición de "admisible" así: el orden de −1 es como mucho 2,
y un cuadrado no nulo módulo un primo impar tiene orden que divide a (p − 1)/2. Por tanto, si a = −1
o a es un cuadrado, a solo es raíz primitiva módulo un número finito de primos.

Aquí está demostrado entero, sin `sorry`. NO es la conjetura de Artin: es el recíproco fácil.
-/
import VMF.F029.Statement

namespace VMF.F029

/-- Un conjunto de naturales acotado por 3 es finito. -/
lemma finite_of_le_three {S : Set ℕ} (h : ∀ p ∈ S, p ≤ 3) : S.Finite :=
  (Set.finite_Iic 3).subset (by
    intro p hp
    exact Set.mem_Iic.mpr (h p hp))

/-- Si −1 es raíz primitiva módulo `p`, entonces `p ≤ 3`: el orden de −1 divide a 2. -/
lemma le_three_of_neg_one {p : ℕ} (h : orderOf (((-1 : ℤ)) : ZMod p) = p - 1) : p ≤ 3 := by
  have h1 : (((-1 : ℤ)) : ZMod p) ^ 2 = 1 := by norm_num
  have h2 : orderOf (((-1 : ℤ)) : ZMod p) ∣ 2 := orderOf_dvd_of_pow_eq_one h1
  have h3 : orderOf (((-1 : ℤ)) : ZMod p) ≤ 2 := Nat.le_of_dvd (by norm_num) h2
  rw [h] at h3
  omega

/-- Si un cuadrado `r * r` es raíz primitiva módulo un primo `p`, entonces `p ≤ 3`:
para `p` impar, el orden de un cuadrado no nulo divide a `(p - 1) / 2`. -/
lemma le_three_of_square {p : ℕ} (hp : p.Prime) (r : ℤ)
    (h : orderOf (((r * r : ℤ)) : ZMod p) = p - 1) : p ≤ 3 := by
  have := Fact.mk hp
  by_contra hp3
  have hodd : Odd p := hp.odd_of_ne_two (by omega)
  obtain ⟨k, hk⟩ := hodd
  have hcast : (((r * r : ℤ)) : ZMod p) = (r : ZMod p) ^ 2 := by
    push_cast
    ring
  rw [hcast] at h
  by_cases hx0 : (r : ZMod p) = 0
  · -- el cuadrado es 0, y el orden de 0 es 0
    have h0 : orderOf ((r : ZMod p) ^ 2) = 0 := by
      rw [hx0, orderOf_eq_zero_iff']
      intro n hn
      have hz : ((0 : ZMod p) ^ 2) ^ n = 0 := by
        rw [← pow_mul]
        exact zero_pow (by omega)
      rw [hz]
      exact zero_ne_one
    rw [h0] at h
    omega
  · -- pequeño teorema de Fermat: x^(p-1) = 1, así que (x²)^k = 1 con p = 2k + 1
    have hfermat : (r : ZMod p) ^ (p - 1) = 1 := ZMod.pow_card_sub_one_eq_one hx0
    have h2k : 2 * k = p - 1 := by omega
    have hpow : ((r : ZMod p) ^ 2) ^ k = 1 := by
      rw [← pow_mul, h2k]
      exact hfermat
    have hdvd : orderOf ((r : ZMod p) ^ 2) ∣ k := orderOf_dvd_of_pow_eq_one hpow
    have hk0 : 0 < k := by omega
    have hle : orderOf ((r : ZMod p) ^ 2) ≤ k := Nat.le_of_dvd hk0 hdvd
    rw [h] at hle
    omega

/-- **La admisibilidad es necesaria.** Si un entero `a` es raíz primitiva módulo infinitos
primos, entonces `a ≠ -1` y `a` no es un cuadrado. (El recíproco es `artin_infinitely_many`,
que sigue siendo `sorry`.) -/
theorem admissible_of_infinitely_many (a : ℤ)
    (h : {p : ℕ | p.Prime ∧ orderOf (a : ZMod p) = p - 1}.Infinite) : Admissible a := by
  refine ⟨?_, ?_⟩
  · rintro rfl
    exact h (finite_of_le_three fun p hp => le_three_of_neg_one hp.2)
  · rintro ⟨r, rfl⟩
    exact h (finite_of_le_three fun p hp => le_three_of_square hp.1 r hp.2)

end VMF.F029
