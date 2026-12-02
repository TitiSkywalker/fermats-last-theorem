import Mathlib
import Definitions.Def_ModularCurve_JZeroHeightForm
import Definitions.Def_ModularCurve_JZeroHeightFormPositivity
import P2M.Util
namespace P2MW.S_ModularCurve_JZero_baseMass_single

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

theorem JZero_baseMass_single {r : ℕ} (s : Fin r → modularFunctionFieldBar N)
    {v : Place (AlgebraicClosure ℚ) (modularFunctionFieldBar N)} (hv : v ≠ cuspInftyBar N) (n : ℤ) :
    JZero.baseMass N s (Finsupp.single v n) = (n : ℝ) * baseHt s (cuspInftyBar N) v := by
  unfold JZero.baseMass
  rw [Finsupp.erase_single_ne (Ne.symm hv), Finsupp.sum_single_index (by simp)]

end LevelN
end P2MQalg

end

theorem solution (N : ℕ) [NeZero N] {r : ℕ} (s : Fin r → modularFunctionFieldBar N)
    {v : Place (AlgebraicClosure ℚ) (modularFunctionFieldBar N)} (hv : v ≠ cuspInftyBar N) (n : ℤ) :
    JZero.baseMass N s (Finsupp.single v n) = (n : ℝ) * baseHt s (cuspInftyBar N) v :=
  P2MQalg.JZero_baseMass_single N s hv n
