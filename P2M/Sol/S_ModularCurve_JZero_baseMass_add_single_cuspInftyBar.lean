module
public import Mathlib
public import Definitions.Def_ModularCurve_JZeroHeightForm
public import Definitions.Def_ModularCurve_JZeroHeightFormPositivity
public import P2M.Util
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_ModularCurve_JZero_baseMass_add_single_cuspInftyBar

set_option autoImplicit false

open AlgebraicCurve ModularCurve Finset

noncomputable section

namespace P2MQalg

variable {α : Type*}

variable {F : Type} [Field F] [Algebra (AlgebraicClosure ℚ) F]

variable {F : Type} [Field F] [Algebra (AlgebraicClosure ℚ) F]

variable {F : Type} [Field F] [Algebra (AlgebraicClosure ℚ) F]

end P2MQalg

namespace P2MQalg
section LevelN
variable (N : ℕ) [NeZero N]

theorem JZero_baseMass_add_single_cuspInftyBar {r : ℕ} (s : Fin r → modularFunctionFieldBar N)
    (D : Divisor (AlgebraicClosure ℚ) (modularFunctionFieldBar N)) (m : ℤ) :
    JZero.baseMass N s (D + Finsupp.single (cuspInftyBar N) m) = JZero.baseMass N s D := by
  unfold JZero.baseMass
  rw [Finsupp.erase_add, Finsupp.erase_single, add_zero]

end LevelN
end P2MQalg

end

theorem solution (N : ℕ) [NeZero N] {r : ℕ} (s : Fin r → modularFunctionFieldBar N)
    (D : Divisor (AlgebraicClosure ℚ) (modularFunctionFieldBar N)) (m : ℤ) :
    JZero.baseMass N s (D + Finsupp.single (cuspInftyBar N) m) = JZero.baseMass N s D :=
  P2MQalg.JZero_baseMass_add_single_cuspInftyBar N s D m
