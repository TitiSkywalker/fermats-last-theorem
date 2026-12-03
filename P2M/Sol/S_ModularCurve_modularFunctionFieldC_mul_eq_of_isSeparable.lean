import Definitions.Def_ModularCurve_JqCoeff
import Theorems.Thm_ModularCurve_qExpand_jqModC_eq_pow_unconditional
import Theorems.Thm_ModularCurve_frobenius_identity_geom_unconditional
import Mathlib.FieldTheory.PurelyInseparable.PerfectClosure
import P2M.Util
import Lean
import Mathlib.FieldTheory.Finite.Basic
namespace P2MW.S_ModularCurve_modularFunctionFieldC_mul_eq_of_isSeparable

noncomputable section
open HahnSeries IntermediateField

namespace ModularCurve
p2m_export "ModularCurve" "jqModC jqNModC modularFunctionFieldC jqModC_mem jqNModC_mem modularFunctionFieldC_one qExpand_qExpand qExpand_jqModC_eq_pow_unconditional frobenius_identity_geom_unconditional"
p2m_open "ModularCurve"
namespace Collapse

section ring
variable (K : Type*) [CommRing K] (N : ℕ) [NeZero N] {ℓ : ℕ} [Fact ℓ.Prime] [CharP K ℓ]

end ring

section field
variable (K : Type*) [Field K] (N : ℕ) [NeZero N] {ℓ : ℕ} [Fact ℓ.Prime] [CharP K ℓ]

end field
end Collapse

end ModularCurve
end

