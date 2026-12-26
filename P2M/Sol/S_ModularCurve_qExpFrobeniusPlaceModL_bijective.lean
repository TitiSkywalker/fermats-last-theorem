module
public import Mathlib
public import Definitions.Def_ModularCurve_XHDifferentialsModL
public import Definitions.Def_ModularCurve_QExpCoeffSemilinearAut
public import Theorems.Thm_AlgebraicCurve_Place_restrictAlong_eq_smul_of_forall_eq_inv_smul_pow
public import Theorems.Thm_ModularCurve_pow_mem_ssJSet_iff_of_perfectField
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_ModularCurve_qExpFrobeniusPlaceModL_bijective

set_option autoImplicit false

noncomputable section

p2m_open "ModularCurve P2MW.S_ModularCurve_qExpFrobeniusPlaceModL_bijective.ModularCurve AlgebraicCurve HahnSeries"

namespace ModularCurve
p2m_export "ModularCurve" "ssPlacesQExp qExpFunctionFieldC qExpand qExpand_coeff_mul qExpand_coeff_of_not_dvd coeffMap coeffMap_coeff coeffMap_coeffMap qExpFrobeniusModL coe_qExpFrobeniusModL qExpFrobeniusModL_isIntegral qExpFrobeniusPlaceModL pow_char_eq_coeffMap_frobenius_qExpand intCast_pow_char_eq jqModC jqModC_eq_map_intCast ssJSet qExpArithFrobC baseAut_qExpArithFrobC_apply qExpArithFrobC_smul_eq_self_of_coeff_pow_eq pow_mem_ssJSet_iff_of_perfectField"
p2m_open "ModularCurve"

namespace FrobPlaces

variable (K : Type*) [Field K] (p : ℕ) [Fact p.Prime] [CharP K p]

omit [CharP K p] in

theorem qExpand_coeffMap {K' : Type*} [Field K'] (τ : K →+* K') (s : LaurentSeries K) :
    qExpand K' p (coeffMap τ s) = coeffMap τ (qExpand K p s) := by
  ext k
  by_cases hk : (p : ℤ) ∣ k
  · obtain ⟨m, rfl⟩ := hk
    rw [qExpand_coeff_mul, coeffMap_coeff, coeffMap_coeff, qExpand_coeff_mul]
  · rw [qExpand_coeff_of_not_dvd p _ hk, coeffMap_coeff, qExpand_coeff_of_not_dvd p _ hk, map_zero]

variable [PerfectField K]

theorem qExpand_eq_coeffMap_symm_pow (s : LaurentSeries K) :
    qExpand K p s = (coeffMap ((frobeniusEquiv K p).symm : K →+* K) s) ^ p := by
  rw [pow_char_eq_coeffMap_frobenius_qExpand p, qExpand_coeffMap, coeffMap_coeffMap]
  have h : (frobenius K p).comp ((frobeniusEquiv K p).symm : K →+* K) = RingHom.id K :=
    RingHom.ext fun a => (frobeniusEquiv K p).apply_symm_apply a
  rw [h]
  ext k
  rw [coeffMap_coeff, RingHom.id_apply]

variable (Γ : Subgroup (Matrix.SpecialLinearGroup (Fin 2) ℤ))

theorem qExpFrobeniusModL_eq_inv_smul_pow (f : qExpFunctionFieldC K Γ) :
    qExpFrobeniusModL K Γ p f = ((qExpArithFrobC p K Γ)⁻¹ • f) ^ p := by
  apply Subtype.ext
  rw [coe_qExpFrobeniusModL, SubmonoidClass.coe_pow, SemilinearAut.inv_smul_def]
  exact qExpand_eq_coeffMap_symm_pow K p (f : LaurentSeries K)

theorem qExpFrobeniusPlaceModL_eq_smul (w : Place K (qExpFunctionFieldC K Γ)) :
    qExpFrobeniusPlaceModL K Γ p w = qExpArithFrobC p K Γ • w :=
  Place.restrictAlong_eq_smul_of_forall_eq_inv_smul_pow p (Fact.out : p.Prime).ne_zero
    (qExpArithFrobC p K Γ) (qExpFrobeniusModL K Γ p) (qExpFrobeniusModL_isIntegral K Γ p)
    (qExpFrobeniusModL_eq_inv_smul_pow K p Γ) w

private theorem _root_.ModularCurve.FrobPlaces.bijective : Function.Bijective (qExpFrobeniusPlaceModL K Γ p) := by
  have hfun : qExpFrobeniusPlaceModL K Γ p = fun w => qExpArithFrobC p K Γ • w :=
    funext (qExpFrobeniusPlaceModL_eq_smul K p Γ)
  rw [hfun]
  exact MulAction.bijective _

p2m_export "ModularCurve.FrobPlaces" "bijective"
end FrobPlaces

end ModularCurve

end

open _root_.ModularCurve _root_.P2MW.S_ModularCurve_qExpFrobeniusPlaceModL_bijective.ModularCurve in
theorem solution
    (K : Type*) [Field K] [IsAlgClosed K] (p : ℕ) [Fact p.Prime] [CharP K p]
    (Γ : Subgroup (Matrix.SpecialLinearGroup (Fin 2) ℤ)) :
    Function.Bijective (ModularCurve.qExpFrobeniusPlaceModL K Γ p) := by
  haveI : PerfectField K := IsAlgClosed.perfectField K
  exact FrobPlaces.bijective K p Γ
