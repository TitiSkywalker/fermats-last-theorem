module
public import Definitions.Def_ModularCurve_EtaQuotient
public import Definitions.Def_ModularCurve_LaurentCoeff
public import Mathlib.Analysis.Complex.TaylorSeries
public import Mathlib.Analysis.Complex.UpperHalfPlane.Topology
public import Mathlib.RingTheory.PowerSeries.NoZeroDivisors
public import Theorems.Thm_ModularCurve_hasSum_modularUnitSeries_qParam
public import Theorems.Thm_ModularCurve_sharpUnitSeries_pow_sharpIndex
public import Theorems.Thm_ModularCurve_isMonicOfOrder_sharpUnitSeries
public import Theorems.Thm_ModularCurve_discriminant_div_discriminant_heckeDiagMatrix_smul
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_ModularCurve_hasSum_smul_sharpUnitSeries_qParam

set_option autoImplicit false

noncomputable section

open UpperHalfPlane Complex Filter Topology Function HahnSeries
open scoped MatrixGroups ModularForm

local notation "𝕢" => Function.Periodic.qParam

namespace ModularCurve
p2m_export "ModularCurve" "sharpIndex sharpExp sharpIndex_pos sharpExp_mul_sharpIndex two_mul_sharpExp_div_two sharpExp_mul_sub_one sharpUnitFun sharpUnitFun_apply sharpUnitSeries modularUnitSeries eisensteinNumerator coeffMap coeffMap_coeff hasSum_modularUnitSeries_qParam hasSum_qParam_mul_laurent laurent_qParam_coeff_unique sharpUnitSeries_pow_sharpIndex isMonicOfOrder_sharpUnitSeries discriminant_div_discriminant_heckeDiagMatrix_smul"
p2m_open "ModularCurve"

namespace EIT

abbrev θ : LaurentSeries ℚ →+* LaurentSeries ℂ := coeffMap (Rat.castHom ℂ)

def P (w : ℂ) : ℂ := ∏' m : ℕ, (1 - w ^ (m + 1))

variable (ℓ : ℕ)

def Φ (w : ℂ) : ℂ := (P w / P (w ^ ℓ)) ^ sharpExp ℓ

variable [NeZero ℓ]

omit [NeZero ℓ] in
def taylorCoeff (f : ℂ → ℂ) (n : ℕ) : ℂ := ((n.factorial : ℂ))⁻¹ * iteratedDeriv n f 0

omit [NeZero ℓ] in
private lemma taylorCoeff_zero (f : ℂ → ℂ) : taylorCoeff f 0 = f 0 := by
  simp [taylorCoeff]

def bPS : PowerSeries ℂ := PowerSeries.mk (taylorCoeff (Φ ℓ))

def B : LaurentSeries ℂ :=
  HahnSeries.single (-(eisensteinNumerator ℓ : ℤ)) (1 : ℂ) * (bPS ℓ : LaurentSeries ℂ)

private abbrev _root_.ModularCurve.EIT.S : LaurentSeries ℂ := θ (sharpUnitSeries ℓ)

p2m_export "ModularCurve.EIT" "S"
end EIT

end ModularCurve

end

