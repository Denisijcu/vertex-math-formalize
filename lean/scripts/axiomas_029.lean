import VMF.F029.Necessity
import VMF.F029.Examples

-- Deben listar solo axiomas estándar (propext, Classical.choice, Quot.sound), sin sorryAx.
#print axioms VMF.F029.admissible_of_infinitely_many
#print axioms VMF.F029.admissible_two
#print axioms VMF.F029.two_primitive_mod_thirteen
#print axioms VMF.F029.two_not_primitive_mod_seven
-- Este sí debe mostrar sorryAx: es el enunciado de Artin, sin demostrar.
#print axioms VMF.F029.artin_infinitely_many
