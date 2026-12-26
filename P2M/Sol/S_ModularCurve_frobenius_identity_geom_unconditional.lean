module
public import Definitions.Def_ModularCurve_JqCoeff
public import Theorems.Thm_ModularCurve_map_intCast_pow_char_eq_qExpand
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_ModularCurve_frobenius_identity_geom_unconditional

noncomputable section
open HahnSeries

namespace ModularCurve
p2m_export "ModularCurve" "jqModC jqNModC jqModC_eq_map_intCast qExpand qExpand_congr qExpand_qExpand jNum constantCoeff_jNum ofPowerSeries_coeff_of_neg jq_pow map_intCast_pow_char_eq_qExpand"
p2m_open "ModularCurve"
namespace CharLRows

variable (K : Type*) [CommRing K]

theorem qExpand_jqModC_eq_pow (ℓ : ℕ) [Fact ℓ.Prime] [CharP K ℓ] :
    qExpand K ℓ (jqModC K) = (jqModC K) ^ ℓ := by
  rw [jqModC_eq_map_intCast K]
  exact (map_intCast_pow_char_eq_qExpand ℓ _).symm

theorem frobenius_identity_geom (ℓ : ℕ) [Fact ℓ.Prime] [CharP K ℓ] : jqNModC K ℓ = (jqModC K) ^ ℓ := by
  rw [jqNModC]; exact qExpand_jqModC_eq_pow K ℓ

end CharLRows

end ModularCurve
end

open _root_.ModularCurve _root_.P2MW.S_ModularCurve_frobenius_identity_geom_unconditional.ModularCurve in
theorem solution (K : Type*) [CommRing K] {ℓ : ℕ} [Fact ℓ.Prime] [CharP K ℓ] :
    jqNModC K ℓ = (jqModC K) ^ ℓ :=
  CharLRows.frobenius_identity_geom K ℓ
