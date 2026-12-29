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
namespace P2MW.S_ModularCurve_JZero_offBaseMass_single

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

theorem JZero_offBaseMass_single {v : Place (AlgebraicClosure ℚ) (modularFunctionFieldBar N)}
    (hv : v ≠ cuspInftyBar N) (n : ℤ) :
    JZero.offBaseMass N (Finsupp.single v n) = n := by
  unfold JZero.offBaseMass
  rw [Finsupp.erase_single_ne (Ne.symm hv), Finsupp.sum_single_index rfl]

end LevelN
end P2MQalg

end

theorem solution (N : ℕ) [NeZero N] {v : Place (AlgebraicClosure ℚ) (modularFunctionFieldBar N)}
    (hv : v ≠ cuspInftyBar N) (n : ℤ) :
    JZero.offBaseMass N (Finsupp.single v n) = n :=
  P2MQalg.JZero_offBaseMass_single N hv n
