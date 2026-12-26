module
public import Definitions.Def_ModularCurve_JqCoeff
public import Theorems.Thm_ModularCurve_qExpand_jqModC_eq_pow_unconditional
public import Theorems.Thm_ModularCurve_frobenius_identity_geom_unconditional
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_ModularCurve_jqNModC_mul_mem

noncomputable section
open HahnSeries IntermediateField

namespace ModularCurve
p2m_export "ModularCurve" "jqModC jqNModC modularFunctionFieldC jqModC_mem jqNModC_mem modularFunctionFieldC_one qExpand_qExpand qExpand_jqModC_eq_pow_unconditional frobenius_identity_geom_unconditional"
p2m_open "ModularCurve"
namespace Collapse

section ring
variable (K : Type*) [CommRing K] (N : ℕ) [NeZero N] {ℓ : ℕ} [Fact ℓ.Prime] [CharP K ℓ]

theorem jqNModC_mul_eq_pow : jqNModC K (N * ℓ) = (jqNModC K N) ^ ℓ := by
  rw [jqNModC, jqNModC, ← qExpand_qExpand, qExpand_jqModC_eq_pow_unconditional K, map_pow]

end ring

section field
variable (K : Type*) [Field K] (N : ℕ) [NeZero N] {ℓ : ℕ} [Fact ℓ.Prime] [CharP K ℓ]

theorem jqNModC_mul_mem : jqNModC K (N * ℓ) ∈ modularFunctionFieldC K N := by
  rw [jqNModC_mul_eq_pow K N]
  exact pow_mem (jqNModC_mem K N) ℓ

end field
end Collapse

end ModularCurve
end

open _root_.ModularCurve _root_.P2MW.S_ModularCurve_jqNModC_mul_mem.ModularCurve in
theorem solution (K : Type*) [Field K] (N : ℕ) [NeZero N] {ℓ : ℕ} [Fact ℓ.Prime] [CharP K ℓ] :
    jqNModC K (N * ℓ) ∈ modularFunctionFieldC K N :=
  Collapse.jqNModC_mul_mem K N
