module
public import Mathlib
public import Definitions.Def_ModularCurve_X1
public import Definitions.Def_ModularCurve_JqCoeff
public import Definitions.Def_GaloisRep_Flat
public import Definitions.Def_AlgebraicCurve_TwoChartIntegralModel
public import Definitions.Def_ModularCurve_GeometricBaseChange
public import Definitions.Def_FieldTheory_RatAlgClosureGalois
public import Theorems.Thm_AlgebraicCurve_TwoChartIntegralModel_isIntegral_pullback_toBase_of_isDomain_tensorProduct_chartAlg
public import Theorems.Thm_GaloisRep_isFractionRing_ratLocalizedAt
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_ModularCurve_isIntegral_pullback_toBase_twoChartIntegralModel_qExpFunctionFieldC_of_charZero

set_option autoImplicit false
set_option synthInstance.maxHeartbeats 1600000
set_option maxHeartbeats 3200000

open scoped MatrixGroups TensorProduct
p2m_open "CategoryTheory CategoryTheory.Limits AlgebraicGeometry AlgebraicCurve ModularCurve P2MW.S_ModularCurve_isIntegral_pullback_toBase_twoChartIntegralModel_qExpFunctionFieldC_of_charZero.ModularCurve"

namespace ModularCurve
p2m_export "ModularCurve" "qExpFunctionFieldC"
namespace QExpCharZeroFibre
p2m_open "ModularCurve"

theorem algebraMap_eq_of_charZero (p : ℕ) (K : Type) [Field K] [CharZero K] [Algebra ↥(GaloisRep.ratLocalizedAt p) K]
    (x : ↥(GaloisRep.ratLocalizedAt p)) : algebraMap ↥(GaloisRep.ratLocalizedAt p) K x = algebraMap ℚ K (x : ℚ) := by
  have hd : (((x : ℚ).den : ℕ) : K) ≠ 0 := by exact_mod_cast (x : ℚ).den_ne_zero
  have hxR : x * (((x : ℚ).den : ℕ) : ↥(GaloisRep.ratLocalizedAt p)) = (((x : ℚ).num : ℤ) : ↥(GaloisRep.ratLocalizedAt p)) :=
    Subtype.ext (by push_cast; exact Rat.mul_den_eq_num _)
  apply mul_right_cancel₀ hd
  have h1 := congrArg (algebraMap ↥(GaloisRep.ratLocalizedAt p) K) hxR
  rw [map_mul, map_natCast, map_intCast] at h1
  rw [h1, ← map_natCast (algebraMap ℚ K), ← map_mul, Rat.mul_den_eq_num, map_intCast]

theorem isDomain_tensor_subalgebra (Γ : Subgroup SL(2, ℤ)) (p : ℕ) [Fact p.Prime]
    (K : Type) [Field K] [CharZero K] [Algebra ↥(GaloisRep.ratLocalizedAt p) K] (𝒪 : Subalgebra ↥(GaloisRep.ratLocalizedAt p) ↥(qExpFunctionFieldC ℚ Γ)) :
    IsDomain (K ⊗[↥(GaloisRep.ratLocalizedAt p)] ↥𝒪) := by
  haveI : IsScalarTower ↥(GaloisRep.ratLocalizedAt p) ℚ K :=
    IsScalarTower.of_algebraMap_eq fun x => algebraMap_eq_of_charZero p K x
  haveI : IsFractionRing ↥(GaloisRep.ratLocalizedAt p) ℚ := GaloisRep.isFractionRing_ratLocalizedAt p
  haveI : Module.Flat ↥(GaloisRep.ratLocalizedAt p) ℚ := IsLocalization.flat ℚ (nonZeroDivisors ↥(GaloisRep.ratLocalizedAt p))
  haveI : Module.Flat ↥(GaloisRep.ratLocalizedAt p) K := Module.Flat.trans ↥(GaloisRep.ratLocalizedAt p) ℚ K

  haveI hdom : IsDomain (K ⊗[↥(GaloisRep.ratLocalizedAt p)] ↥(qExpFunctionFieldC ℚ Γ)) :=
    (IsLocalization.algebraTensorEquiv (nonZeroDivisors ↥(GaloisRep.ratLocalizedAt p)) ℚ K ↥(qExpFunctionFieldC ℚ Γ)).symm.injective.isDomain
      (IsLocalization.algebraTensorEquiv (nonZeroDivisors ↥(GaloisRep.ratLocalizedAt p)) ℚ K ↥(qExpFunctionFieldC ℚ Γ)).symm.toAlgHom.toRingHom

  let ι := Algebra.TensorProduct.map (AlgHom.id ↥(GaloisRep.ratLocalizedAt p) K) 𝒪.val
  have hlt : ∀ z, LinearMap.lTensor K 𝒪.val.toLinearMap z = ι z := fun z => by
    induction z using TensorProduct.induction_on with
    | zero => simp
    | tmul a b => simp [ι, Algebra.TensorProduct.map_tmul]
    | add u v hu hv => rw [map_add, map_add, hu, hv]
  have hι : Function.Injective ι := by
    have h := Module.Flat.lTensor_preserves_injective_linearMap (M := K) 𝒪.val.toLinearMap Subtype.val_injective
    intro x y hxy
    exact h ((hlt x).trans (hxy.trans (hlt y).symm))
  exact hι.isDomain ι

end ModularCurve.QExpCharZeroFibre

open ModularCurve.QExpCharZeroFibre in

theorem solution
    (Γ : Subgroup SL(2, ℤ)) (p : ℕ) [Fact p.Prime]
    (j : ↥(qExpFunctionFieldC ℚ Γ)) [Fact (j ≠ 0)]
    (K : Type) [Field K] [CharZero K] [Algebra ↥(GaloisRep.ratLocalizedAt p) K] :
    IsIntegral ↑(pullback (TwoChartIntegralModel.toBase ↥(GaloisRep.ratLocalizedAt p) ↥(qExpFunctionFieldC ℚ Γ) j)
      (Spec.map (CommRingCat.ofHom (algebraMap ↥(GaloisRep.ratLocalizedAt p) K)))) := by
  haveI := isDomain_tensor_subalgebra Γ p K (TwoChartIntegralModel.chartAlgFin ↥(GaloisRep.ratLocalizedAt p) ↥(qExpFunctionFieldC ℚ Γ) j)
  haveI := isDomain_tensor_subalgebra Γ p K (TwoChartIntegralModel.chartAlgInf ↥(GaloisRep.ratLocalizedAt p) ↥(qExpFunctionFieldC ℚ Γ) j)
  haveI : Nontrivial (K ⊗[↥(GaloisRep.ratLocalizedAt p)] ↥(TwoChartIntegralModel.chartAlgMid ↥(GaloisRep.ratLocalizedAt p) ↥(qExpFunctionFieldC ℚ Γ) j)) :=
    (isDomain_tensor_subalgebra Γ p K (TwoChartIntegralModel.chartAlgMid ↥(GaloisRep.ratLocalizedAt p) ↥(qExpFunctionFieldC ℚ Γ) j)).toNontrivial
  exact AlgebraicCurve.TwoChartIntegralModel.isIntegral_pullback_toBase_of_isDomain_tensorProduct_chartAlg
    ↥(GaloisRep.ratLocalizedAt p) ↥(qExpFunctionFieldC ℚ Γ) j K
