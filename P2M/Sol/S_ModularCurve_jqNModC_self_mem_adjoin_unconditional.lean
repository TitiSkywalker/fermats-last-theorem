module
public import Definitions.Def_ModularCurve_JqCoeff
public import Theorems.Thm_ModularCurve_qExpand_jqModC_eq_pow_unconditional
public import Theorems.Thm_ModularCurve_frobenius_identity_geom_unconditional
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_ModularCurve_jqNModC_self_mem_adjoin_unconditional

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

theorem jqNModC_self_mem_adjoin_unconditional :
    jqNModC K ℓ ∈ IntermediateField.adjoin K {jqModC K} := by
  rw [frobenius_identity_geom_unconditional K]
  exact pow_mem (IntermediateField.subset_adjoin _ _ (Set.mem_singleton _)) ℓ

end field
end Collapse

end ModularCurve
end

open _root_.ModularCurve _root_.P2MW.S_ModularCurve_jqNModC_self_mem_adjoin_unconditional.ModularCurve in
theorem solution (K : Type*) [Field K] {ℓ : ℕ} [Fact ℓ.Prime] [CharP K ℓ] :
    jqNModC K ℓ ∈ IntermediateField.adjoin K {jqModC K} :=
  Collapse.jqNModC_self_mem_adjoin_unconditional K
