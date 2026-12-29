module
public import Definitions.Def_ModularCurve_JqCoeff
public import Theorems.Thm_ModularCurve_qExpand_jqModC_eq_pow_unconditional
public import Theorems.Thm_ModularCurve_frobenius_identity_geom_unconditional
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_ModularCurve_jqNModC_mul_pow_eq_pow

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

omit [Fact ℓ.Prime] [CharP K ℓ] in

theorem jqNModC_congr {M M' : ℕ} [NeZero M] [NeZero M'] (h : M = M') : jqNModC K M = jqNModC K M' := by
  subst h; rfl

theorem jqNModC_mul_pow_eq_pow (k : ℕ) : jqNModC K (N * ℓ ^ k) = (jqNModC K N) ^ (ℓ ^ k) := by
  induction k with
  | zero => rw [jqNModC_congr K (show N * ℓ ^ 0 = N by rw [pow_zero, mul_one]), pow_zero, pow_one]
  | succ k ih =>
    rw [jqNModC_congr K (show N * ℓ ^ (k + 1) = N * ℓ ^ k * ℓ by ring), jqNModC_mul_eq_pow K (N * ℓ ^ k), ih,
      ← pow_mul, ← pow_succ]

end ring

section field
variable (K : Type*) [Field K] (N : ℕ) [NeZero N] {ℓ : ℕ} [Fact ℓ.Prime] [CharP K ℓ]

end field
end Collapse

end ModularCurve
end

open _root_.ModularCurve _root_.P2MW.S_ModularCurve_jqNModC_mul_pow_eq_pow.ModularCurve in
theorem solution (K : Type*) [CommRing K] (N : ℕ) [NeZero N] {ℓ : ℕ} [Fact ℓ.Prime] [CharP K ℓ] (k : ℕ) :
    jqNModC K (N * ℓ ^ k) = (jqNModC K N) ^ (ℓ ^ k) :=
  Collapse.jqNModC_mul_pow_eq_pow K N k
