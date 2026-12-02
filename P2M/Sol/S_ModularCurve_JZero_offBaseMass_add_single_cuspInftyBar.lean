import Mathlib
import Definitions.Def_ModularCurve_JZeroHeightForm
import Definitions.Def_ModularCurve_JZeroHeightFormPositivity
import P2M.Util
namespace P2MW.S_ModularCurve_JZero_offBaseMass_add_single_cuspInftyBar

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

theorem JZero_offBaseMass_add_single_cuspInftyBar
    (D : Divisor (AlgebraicClosure ℚ) (modularFunctionFieldBar N)) (m : ℤ) :
    JZero.offBaseMass N (D + Finsupp.single (cuspInftyBar N) m) = JZero.offBaseMass N D := by
  unfold JZero.offBaseMass
  rw [Finsupp.erase_add, Finsupp.erase_single, add_zero]

end LevelN
end P2MQalg

end

theorem solution (N : ℕ) [NeZero N]
    (D : Divisor (AlgebraicClosure ℚ) (modularFunctionFieldBar N)) (m : ℤ) :
    JZero.offBaseMass N (D + Finsupp.single (cuspInftyBar N) m) = JZero.offBaseMass N D :=
  P2MQalg.JZero_offBaseMass_add_single_cuspInftyBar N D m
