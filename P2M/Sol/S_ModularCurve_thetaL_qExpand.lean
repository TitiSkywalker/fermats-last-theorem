module
public import Definitions.Def_ModularCurve_X0ModL
public import Definitions.Def_ModularCurve_QExpansionDiff
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_ModularCurve_thetaL_qExpand
set_option autoImplicit false
noncomputable section
namespace ModularCurve
p2m_export "ModularCurve" "jqModC jqNModC qExpand qExpand_coeff_mul qExpand_coeff_of_not_dvd qExpand_single algebraMap_laurentSeries_eq_single coeff_jqModC_neg_one thetaL thetaL_apply"
p2m_open "ModularCurve"

section Theta

variable (K : Type*) [Field K]

def thetaCoeff (x : LaurentSeries K) : LaurentSeries K where
  coeff n := (n : K) * x.coeff n
  isPWO_support' := x.isPWO_support.mono fun n hn h => hn (by simp [h])

variable {K}

@[scoped simp] theorem coeff_thetaCoeff (x : LaurentSeries K) (n : ℤ) : (thetaCoeff K x).coeff n = (n : K) * x.coeff n :=
  rfl

variable (K)

scoped instance isScalarTower_intermediateField_laurentSeries (F : IntermediateField K (LaurentSeries K)) :
    IsScalarTower K F (LaurentSeries K) :=
  ⟨fun c f x => by
    rw [IntermediateField.smul_def, IntermediateField.smul_def, IntermediateField.coe_smul, smul_eq_mul,
      smul_eq_mul, Algebra.smul_def, algebraMap_laurentSeries_eq_single, ← HahnSeries.single_zero_mul_eq_smul,
      mul_assoc]⟩

end Theta

section ChainRule

variable (K : Type*) [Field K] (N : ℕ) [NeZero N]

theorem thetaCoeff_qExpand (x : LaurentSeries K) :
    thetaCoeff K (qExpand K N x) = HahnSeries.single 0 (N : K) * qExpand K N (thetaCoeff K x) := by
  ext m
  rw [coeff_thetaCoeff, HahnSeries.coeff_single_zero_mul]
  by_cases hdvd : (N : ℤ) ∣ m
  · obtain ⟨k, rfl⟩ := hdvd
    rw [qExpand_coeff_mul, qExpand_coeff_mul, coeff_thetaCoeff, Int.cast_mul, Int.cast_natCast]
    ring
  · rw [qExpand_coeff_of_not_dvd N _ hdvd, qExpand_coeff_of_not_dvd N _ hdvd, mul_zero, mul_zero]

end ChainRule

section Identification

variable (K : Type*) [Field K]

end Identification

section Range

variable (K : Type*) [Field K] (p : ℕ) [NeZero p]

end Range

section ThetaLForms

variable {K : Type*} [Field K]

theorem coeff_thetaL (f : LaurentSeries K) (n : ℤ) : (thetaL K f).coeff n = (n : K) * f.coeff n := by
  rw [thetaL_apply, HahnSeries.coeff_single_mul, one_mul, LaurentSeries.derivative_apply, LaurentSeries.hasseDeriv_coeff,
    show n - 1 + ((1 : ℕ) : ℤ) = n by push_cast; ring, Ring.choose_one_right, zsmul_eq_mul]

theorem thetaL_eq_thetaCoeff (f : LaurentSeries K) : thetaL K f = thetaCoeff K f := by
  ext n
  rw [coeff_thetaL, coeff_thetaCoeff]

end ThetaLForms

end ModularCurve
p2m_reactivate "P2MW.S_ModularCurve_thetaL_qExpand.ModularCurve"

namespace ModularCurve p2m_export "ModularCurve" "jqModC jqNModC qExpand qExpand_coeff_mul qExpand_coeff_of_not_dvd qExpand_single algebraMap_laurentSeries_eq_single coeff_jqModC_neg_one thetaL thetaL_apply" end ModularCurve
p2m_open_scoped "ModularCurve" in
private theorem ModularCurve.solution_impl (K : Type*) [Field K] (N : ℕ) [NeZero N] (x : LaurentSeries K) :
    ModularCurve.thetaL K (ModularCurve.qExpand K N x) =
      HahnSeries.single (0 : ℤ) (N : K) * ModularCurve.qExpand K N (ModularCurve.thetaL K x) := by
  simp only [ModularCurve.thetaL_eq_thetaCoeff]
  exact ModularCurve.thetaCoeff_qExpand K N x

end
p2m_reactivate "P2MW.S_ModularCurve_thetaL_qExpand.ModularCurve"

theorem solution (K : Type*) [Field K] (N : ℕ) [NeZero N] (x : LaurentSeries K) :
    ModularCurve.thetaL K (ModularCurve.qExpand K N x) =
      HahnSeries.single (0 : ℤ) (N : K) * ModularCurve.qExpand K N (ModularCurve.thetaL K x) :=
  ModularCurve.solution_impl K N x
