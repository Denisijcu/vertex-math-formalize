/-
Vertex Math Formalize — familia 029: pruebas de las definiciones con casos concretos.

Como con el verificador ("probar al que prueba"), antes de confiar en `Admissible` y en el
conjunto de primos del enunciado, comprobamos que se comportan bien en casos que se pueden
calcular a mano:
- 2 es admisible.
- 2 es raíz primitiva módulo 3, 5, 11 y 13 (su orden es p − 1).
- 2 NO es raíz primitiva módulo 7 (2³ = 8 ≡ 1, así que su orden es 3, no 6).

Esto NO demuestra nada de la conjetura de Artin: solo que las definiciones dicen lo que creemos.
-/
import VMF.F029.Statement

namespace VMF.F029

/-- 2 es admisible: no es −1 ni un cuadrado. -/
theorem admissible_two : Admissible 2 := by
  refine ⟨by norm_num, ?_⟩
  rintro ⟨r, hr⟩
  have h1 : r ≤ 1 := by nlinarith
  have h2 : -1 ≤ r := by nlinarith
  interval_cases r <;> norm_num at hr

theorem two_primitive_mod_three : orderOf ((2 : ℤ) : ZMod 3) = 3 - 1 := by
  have h2 : ((2 : ℤ) : ZMod 3) = 2 := by norm_num
  rw [h2, orderOf_eq_iff (by norm_num)]
  refine ⟨by decide, ?_⟩
  intro m hm hm0
  interval_cases m  -- módulo 3 solo queda m = 1
  decide

theorem two_primitive_mod_five : orderOf ((2 : ℤ) : ZMod 5) = 5 - 1 := by
  have h2 : ((2 : ℤ) : ZMod 5) = 2 := by norm_num
  rw [h2, orderOf_eq_iff (by norm_num)]
  refine ⟨by decide, ?_⟩
  intro m hm hm0
  interval_cases m <;> decide

theorem two_primitive_mod_eleven : orderOf ((2 : ℤ) : ZMod 11) = 11 - 1 := by
  have h2 : ((2 : ℤ) : ZMod 11) = 2 := by norm_num
  rw [h2, orderOf_eq_iff (by norm_num)]
  refine ⟨by decide, ?_⟩
  intro m hm hm0
  interval_cases m <;> decide

theorem two_primitive_mod_thirteen : orderOf ((2 : ℤ) : ZMod 13) = 13 - 1 := by
  have h2 : ((2 : ℤ) : ZMod 13) = 2 := by norm_num
  rw [h2, orderOf_eq_iff (by norm_num)]
  refine ⟨by decide, ?_⟩
  intro m hm hm0
  interval_cases m <;> decide

/-- El control negativo: módulo 7, el orden de 2 es 3, no 6. -/
theorem two_not_primitive_mod_seven : orderOf ((2 : ℤ) : ZMod 7) ≠ 7 - 1 := by
  have h2 : ((2 : ℤ) : ZMod 7) = 2 := by norm_num
  have h3 : orderOf (2 : ZMod 7) = 3 := by
    rw [orderOf_eq_iff (by norm_num)]
    refine ⟨by decide, ?_⟩
    intro m hm hm0
    interval_cases m <;> decide
  rw [h2, h3]
  norm_num

end VMF.F029
