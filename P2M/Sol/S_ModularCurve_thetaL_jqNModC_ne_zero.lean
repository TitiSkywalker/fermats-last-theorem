module
public import Definitions.Def_ModularCurve_X0ModL
public import Definitions.Def_ModularCurve_QExpansionDiff
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_ModularCurve_thetaL_jqNModC_ne_zero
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

theorem coeff_thetaCoeff_jqNModC_neg : (thetaCoeff K (jqNModC K N)).coeff (-(N : ℤ)) = -(N : K) := by
  rw [coeff_thetaCoeff, jqNModC, show (-(N : ℤ)) = (N : ℤ) * (-1) by ring, qExpand_coeff_mul,
    coeff_jqModC_neg_one, mul_one, Int.cast_mul, Int.cast_natCast, Int.cast_neg, Int.cast_one]
  ring

theorem thetaCoeff_jqNModC_ne_zero (hN : (N : K) ≠ 0) : thetaCoeff K (jqNModC K N) ≠ 0 := by
  intro h
  have := coeff_thetaCoeff_jqNModC_neg K N
  rw [h, HahnSeries.coeff_zero] at this
  exact hN (neg_eq_zero.mp this.symm)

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
p2m_reactivate "P2MW.S_ModularCurve_thetaL_jqNModC_ne_zero.ModularCurve"

namespace ModularCurve p2m_export "ModularCurve" "jqModC jqNModC qExpand qExpand_coeff_mul qExpand_coeff_of_not_dvd qExpand_single algebraMap_laurentSeries_eq_single coeff_jqModC_neg_one thetaL thetaL_apply" end ModularCurve
p2m_open_scoped "ModularCurve" in
private theorem ModularCurve.solution_impl (K : Type*) [Field K] (N : ℕ) [NeZero N] (hN : (N : K) ≠ 0) :
    ModularCurve.thetaL K (ModularCurve.jqNModC K N) ≠ 0 := by
  simp only [ModularCurve.thetaL_eq_thetaCoeff]
  exact ModularCurve.thetaCoeff_jqNModC_ne_zero K N hN

end
p2m_reactivate "P2MW.S_ModularCurve_thetaL_jqNModC_ne_zero.ModularCurve"

theorem solution (K : Type*) [Field K] (N : ℕ) [NeZero N] (hN : (N : K) ≠ 0) :
    ModularCurve.thetaL K (ModularCurve.jqNModC K N) ≠ 0 :=
  ModularCurve.solution_impl K N hN
