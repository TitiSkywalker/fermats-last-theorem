import Definitions.Def_ModularCurve_ModularUnit
import Definitions.Def_ModularCurve_CuspidalClass
import Theorems.Thm_ModularCurve_ord_cuspInftyBar
import Theorems.Thm_ModularCurve_order_coeffEmb
import Theorems.Thm_ModularCurve_coe_frickeInvolutionFull_modularUnitSeries
import Theorems.Thm_ModularCurve_modularUnitSeries_mem_modularFunctionFieldFull
import Theorems.Thm_ModularCurve_isIntegral_adjoin_jq_modularUnitSeries
import Theorems.Thm_ModularCurve_isIntegral_adjoin_jq_modularUnitSeries_inv
import Theorems.Thm_AlgebraicCurve_Place_ord_eq_zero_of_isIntegral_adjoin
import Theorems.Thm_AlgebraicCurve_Place_ord_smul_of_ne_zero
import Theorems.Thm_AlgebraicCurve_isIntegral_adjoin_map_algHom
import Theorems.Thm_AlgebraicCurve_isIntegral_adjoin_of_isScalarTower
import Theorems.Thm_AlgebraicCurve_isIntegral_adjoin_intermediateField_mk
import Theorems.Thm_AlgebraicCurve_Place_mem_iff_ord_nonneg
import Theorems.Thm_AlgebraicCurve_Pic0_zsmul_mk_eq_zero_of_isPrincipal
import Theorems.Thm_AlgebraicCurve_Pic0_addOrderOf_mk_dvd_of_isPrincipal
import Theorems.Thm_ModularCurve_isFrickeAutFull_frickeInvolutionFull_prime
import Theorems.Thm_ModularCurve_eq_cuspInftyBar_or_eq_cuspZeroBar
import Theorems.Thm_ModularCurve_coeffEmb_injective
import Theorems.Thm_ModularCurve_cuspZeroBar_ne_cuspInftyBar
import Theorems.Thm_ModularCurve_transcendental_jqModC
import Theorems.Thm_ModularCurve_coeffEmb_jq
import Theorems.Thm_ModularCurve_laurentBaseChange_modularFunctionField
import Theorems.Thm_ModularCurve_full_eq_of_prime
import Theorems.Thm_ModularCurve_nonempty_modularPolynomialData_of_squarefree
import Theorems.Thm_ModularCurve_finiteDimensional_adjoin_jqNModC
import Mathlib.Algebra.Algebra.Rat
import Theorems.Thm_ModularCurve_isCusp_cuspZeroBar
import Theorems.Thm_ModularCurve_isCusp_cuspInftyBar
import P2M.Util
namespace P2MW.S_ModularCurve_finiteDimensional_adjoin_coeffEmb_jq
attribute [-instance] ModularCurve.PhiGen.instNeZeroPhiGenCosetA AlgebraicCurve.IsCurveOver.instNontrivialKaehler AlgebraicCurve.IsCurveOver.instFreeKaehler AlgebraicCurve.IsCurveOver.toHasPrincipalDivisors AlgebraicCurve.IsCurveOver.instFiniteResidue AlgebraicCurve.instFundamentalIdentityOfSumRamificationInertia AlgebraicCurve.Place.instIsScalarTowerResidueFieldRestrictPushforward AlgebraicCurve.Place.instAlgebraResidueFieldRestrictPushforward AlgebraicCurve.Place.instIsLocalHomRestrictInclusion AlgebraicCurve.Place.instIsRankOneDiscreteWithZeroMultiplicativeIntAdicValuation AlgebraicCurve.Place.instIsTrivialOnWithZeroMultiplicativeIntAdicValuation instDecEqAlgebraicClosureRat WeierstrassCurve.Affine.Point.instDistribMulActionAlgEquiv WeierstrassCurve.Affine.Point.instModuleZModTorsionBy WeierstrassCurve.Affine.Point.instSMulTorsionBy WeierstrassCurve.Affine.Point.instDistribMulActionTorsionBy WeierstrassCurve.Affine.Point.instSMulAlgEquiv WeierstrassCurve.Affine.Point.instSMulCommClassAlgEquivZModTorsionBy AlgebraicCurve.Place.instIsPrimeCenter AlgebraicCurve.Place.instIsFractionRingIntegralClosureAt AlgebraicCurve.Place.instIsTorsionFreeSubtypeMemValuationSubringToValuationSubringIntegralClosureAt AlgebraicCurve.Place.instIsDedekindDomainIntegralClosureAt AlgebraicCurve.Place.instFiniteSubtypeMemValuationSubringToValuationSubringIntegralClosureAt
attribute [-simp] ModularForm.val_heckeDiagMatrix ModularForm.heckeU_zero ModularForm.heckeU_zero_left ModularForm.heckeT_zero ModularForm.val_heckeMatrix ModularForm.heckeMatrix_zero ModularForm.heckeT_zero_left ModularForm.heckeDiagMatrix_zero ModularForm.val_upperTriangularGL ModularCurve.evalAtJqN_X ModularCurve.qTwistFun_coeff ModularCurve.swapBivar_C_X ModularCurve.PhiGen.cosetA_succ ModularCurve.qTwist_coeff ModularCurve.PhiGen.cosetB_zero ModularCurve.PhiGen.cosetA_zero ModularCurve.qTwist_single ModularCurve.swapBivar_X ModularCurve.aeval_toRingHom_X ModularCurve.PhiGen.cosetB_succ AlgebraicCurve.IsFrobeniusEndo.frobNormRingHom_apply ModularCurve.frobeniusPushforwardGeomLevelPic0_mk ModularCurve.coe_frobeniusGeomLevelEquiv_apply ModularCurve.coe_frobeniusPushforwardGeomLevelDegZero ModularCurve.heckeFibreGeomLevelPic0OfIsCurveOver_mk ModularCurve.frobeniusGeomLevel_apply_coe ModularCurve.frobeniusPullbackGeomLevelPic0OfIsCurveOver_mk ModularCurve.coe_heckeFibreGeomLevelDegZero ModularCurve.coe_frobeniusPullbackGeomLevelDegZero ModularCurve.frobeniusPullbackGeomLevelPic0_mk ModularCurve.frobeniusPullbackGeomLevel_single ModularCurve.heckeFibreGeomLevelPic0_mk ModularCurve.frobeniusPushforwardGeomLevelPic0OfIsCurveOver_mk ModularCurve.frobeniusPushforwardGeomLevel_single ModularCurve.qExpandAlgC_apply AlgebraicCurve.Divisor.mapRestrict_single AlgebraicCurve.Divisor.pushforward_single AlgebraicCurve.Place.coe_restrictInclusion AlgebraicCurve.Place.mem_fiber AlgebraicCurve.Place.restrict_toValuationSubring
attribute [-simp] AlgebraicCurve.Divisor.degree_pushforward AlgebraicCurve.Place.restrictResidueMap_residue AlgebraicCurve.Pic0.coe_pushforwardDegZeroHom AlgebraicCurve.Pic0.coe_pullbackDegZeroHom AlgebraicCurve.Place.congrEquiv_symm_apply AlgebraicCurve.RationalFunctionField.heightOneSpectrumOfIrreducible_asIdeal AlgebraicCurve.Place.congrRingEquiv_toValuationSubring AlgebraicCurve.Place.congrEquiv_apply AlgebraicCurve.Place.coe_comapSymmRingEquiv_apply AlgebraicCurve.RationalFunctionField.deg_placeOfPoint AlgebraicCurve.Divisor.degree_pushforwardAlong AlgebraicCurve.Pic0.coe_degZeroCorrespondence AlgebraicCurve.Place.mem_fiberAlong AlgebraicCurve.coe_frobeniusPushforwardDegZero AlgebraicCurve.IsFrobeniusEndo.coe_frobeniusPullbackDegZero ModularCurve.reduceModBivar_C_X ModularCurve.laurentMap_coeff ModularCurve.reduceModBivar_X ModularCurve.laurentMap_single ModularCurve.evalAtJInt_X ModularCurve.evalAtJMod_X ModularCurve.jqNMod_one ModularCurve.aeval_heckeGen ModularCurve.coe_mTorsionGaloisRep_apply ModularCurve.eisensteinSystem_of_dvd ModularCurve.eisensteinSystem_of_not_dvd FreyPackage.mk.sizeOf_spec FreyPackage.mk.injEq WeierstrassCurve.Affine.Point.galoisRepModuleEnd_apply AlgebraicCurve.Place.placeOfPrime_toValuationSubring AlgebraicCurve.Place.mem_fiberOver AlgebraicCurve.Place.fiberEquiv_symm_apply AlgebraicCurve.Place.fiberEquiv_apply AlgebraicCurve.Place.centerHeightOneSpectrum_asIdeal

open ModularCurve AlgebraicCurve IntermediateField
open scoped Pointwise

noncomputable section

namespace DivUSol

local notation "𝕂" => AlgebraicClosure ℚ

variable (ℓ : ℕ)

section inf
variable [NeZero ℓ]

def ubar (hmem : modularUnitSeries ℓ ∈ modularFunctionFieldFull ℓ) : modularFunctionFieldBar ℓ :=
  ⟨coeffEmb 𝕂 (modularUnitSeries ℓ), coeffEmb_mem_laurentBaseChange 𝕂 hmem⟩

theorem coe_ubar (hmem : modularUnitSeries ℓ ∈ modularFunctionFieldFull ℓ) :
    (ubar ℓ hmem : LaurentSeries 𝕂) = coeffEmb 𝕂 (modularUnitSeries ℓ) := rfl

theorem ord_inf (hmem : modularUnitSeries ℓ ∈ modularFunctionFieldFull ℓ) :
    (cuspInftyBar ℓ).ord (ubar ℓ hmem) = 1 - (ℓ : ℤ) := by
  rw [ord_cuspInftyBar, coe_ubar, order_coeffEmb, order_modularUnitSeries]

end inf

variable [Fact ℓ.Prime]

theorem coeffEmb_smul (c : ℚ) (x : LaurentSeries ℚ) :
    coeffEmb 𝕂 (c • x) = (c : 𝕂) • coeffEmb 𝕂 x := by
  rw [← HahnSeries.C_mul_eq_smul, ← HahnSeries.C_mul_eq_smul, map_mul]
  congr 1
  ext k
  simp

theorem fricke_ubar (hmem : modularUnitSeries ℓ ∈ modularFunctionFieldFull ℓ) :
    ((frickeInvolutionBar ℓ (ubar ℓ hmem) : modularFunctionFieldBar ℓ) : LaurentSeries 𝕂) =
      ((ℓ : 𝕂) ^ 12) • (coeffEmb 𝕂 (modularUnitSeries ℓ))⁻¹ := by
  have h := coe_geomAut_coeffEmb 𝕂 (modularFunctionFieldFull ℓ) (frickeInvolutionFull ℓ)
    ⟨modularUnitSeries ℓ, hmem⟩
  rw [coe_frickeInvolutionFull_modularUnitSeries ℓ hmem, coeffEmb_smul, map_inv₀] at h
  rw [frickeInvolutionBar_def]
  push_cast at h
  exact h

theorem fricke_ubar_elt (hmem : modularUnitSeries ℓ ∈ modularFunctionFieldFull ℓ) :
    frickeInvolutionBar ℓ (ubar ℓ hmem) =
      algebraMap 𝕂 (modularFunctionFieldBar ℓ) ((ℓ : 𝕂) ^ 12) * (ubar ℓ hmem)⁻¹ := by
  apply Subtype.ext
  rw [fricke_ubar, ← HahnSeries.C_mul_eq_smul, HahnSeries.C_eq_algebraMap]
  simp [coe_ubar]

theorem ell_pow_ne_zero : ((ℓ : 𝕂) ^ 12) ≠ 0 :=
  pow_ne_zero _ (Nat.cast_ne_zero.mpr (NeZero.ne ℓ))

theorem fricke_symm_ubar (hmem : modularUnitSeries ℓ ∈ modularFunctionFieldFull ℓ) :
    (frickeInvolutionBar ℓ).symm (ubar ℓ hmem) = ((((ℓ : 𝕂) ^ 12))⁻¹ • ubar ℓ hmem)⁻¹ := by
  apply (frickeInvolutionBar ℓ).injective
  rw [AlgEquiv.apply_symm_apply, map_inv₀, Algebra.smul_def, map_mul, AlgEquiv.commutes, fricke_ubar_elt,
    ← mul_assoc, ← map_mul, inv_mul_cancel₀ (ell_pow_ne_zero ℓ), map_one, one_mul, inv_inv]

theorem ord_zero (hmem : modularUnitSeries ℓ ∈ modularFunctionFieldFull ℓ) :
    (cuspZeroBar ℓ).ord (ubar ℓ hmem) = (ℓ : ℤ) - 1 := by
  have key : (frickeInvolutionBar ℓ • cuspInftyBar ℓ).ord (ubar ℓ hmem) =
      (cuspInftyBar ℓ).ord ((frickeInvolutionBar ℓ).symm (ubar ℓ hmem)) := by
    conv_lhs => rw [← (frickeInvolutionBar ℓ).apply_symm_apply (ubar ℓ hmem)]
    exact Place.ord_smul _ _ _
  rw [cuspZeroBar_def, key, fricke_symm_ubar, Place.ord_inv,
    Place.ord_smul_of_ne_zero _ (inv_ne_zero (ell_pow_ne_zero ℓ)), ord_inf]
  ring

def jb : modularFunctionFieldBar ℓ := ⟨coeffEmb 𝕂 jq, coeffEmb_mem_laurentBaseChange 𝕂 (jq_mem_full ℓ)⟩

theorem coe_jb : (jb ℓ : LaurentSeries 𝕂) = coeffEmb 𝕂 jq := rfl

theorem isScalarTower_rat :
    @IsScalarTower ℚ 𝕂 (LaurentSeries 𝕂) Algebra.toSMul Algebra.toSMul Algebra.toSMul :=
  IsScalarTower.of_algebraMap_eq fun r =>
    RingHom.congr_fun (Subsingleton.elim (algebraMap ℚ (LaurentSeries 𝕂))
      ((algebraMap 𝕂 (LaurentSeries 𝕂)).comp (algebraMap ℚ 𝕂))) r

attribute [local instance] isScalarTower_rat

theorem bar_eq_restrictScalars :
    modularFunctionFieldBar ℓ =
      (IntermediateField.adjoin (IntermediateField.adjoin 𝕂 ({jqModC 𝕂} : Set (LaurentSeries 𝕂)))
        ({jqNModC 𝕂 ℓ} : Set (LaurentSeries 𝕂))).restrictScalars 𝕂 := by
  have hℓ : ℓ.Prime := Fact.out
  show laurentBaseChange 𝕂 (modularFunctionFieldFull ℓ) = _
  rw [full_eq_of_prime hℓ, laurentBaseChange_modularFunctionField]
  exact (adjoin_simple_adjoin_simple 𝕂 (jqModC 𝕂) (jqNModC 𝕂 ℓ)).symm

theorem mem_bar_iff (x : LaurentSeries 𝕂) :
    x ∈ modularFunctionFieldBar ℓ ↔ x ∈ 𝕂⟮jqModC 𝕂⟯⟮jqNModC 𝕂 ℓ⟯ := by
  rw [bar_eq_restrictScalars ℓ, mem_restrictScalars]

def jTr : (𝕂⟮jqModC 𝕂⟯⟮jqNModC 𝕂 ℓ⟯) ≃+* modularFunctionFieldBar ℓ where
  toFun x := ⟨x, (mem_bar_iff ℓ _).mpr x.2⟩
  invFun y := ⟨y, (mem_bar_iff ℓ _).mp y.2⟩
  left_inv _ := rfl
  right_inv _ := rfl
  map_mul' _ _ := rfl
  map_add' _ _ := rfl

theorem coe_jTr (x : 𝕂⟮jqModC 𝕂⟯⟮jqNModC 𝕂 ℓ⟯) :
    ((jTr ℓ x : modularFunctionFieldBar ℓ) : LaurentSeries 𝕂) = x := by
  unfold jTr; rfl

def e₁ : (𝕂⟮jb ℓ⟯ : IntermediateField 𝕂 (modularFunctionFieldBar ℓ)) ≃ₐ[𝕂] 𝕂⟮jqModC 𝕂⟯ :=
  (liftAlgEquiv 𝕂⟮jb ℓ⟯).trans (equivOfEq (by rw [lift_adjoin_simple, coe_jb, coeffEmb_jq]))

theorem coe_e₁ (x : (𝕂⟮jb ℓ⟯ : IntermediateField 𝕂 (modularFunctionFieldBar ℓ))) :
    ((e₁ ℓ x : 𝕂⟮jqModC 𝕂⟯) : LaurentSeries 𝕂) = ((x : modularFunctionFieldBar ℓ) : LaurentSeries 𝕂) := by
  unfold e₁; rfl

theorem compat :
    (algebraMap (𝕂⟮jb ℓ⟯ : IntermediateField 𝕂 (modularFunctionFieldBar ℓ)) (modularFunctionFieldBar ℓ)).comp
        (e₁ ℓ).symm.toRingEquiv.toRingHom =
      (jTr ℓ).toRingHom.comp (algebraMap (𝕂⟮jqModC 𝕂⟯) (𝕂⟮jqModC 𝕂⟯⟮jqNModC 𝕂 ℓ⟯)) := by
  apply RingHom.ext
  intro y
  apply Subtype.ext
  show ((((e₁ ℓ).symm y : (𝕂⟮jb ℓ⟯ : IntermediateField 𝕂 (modularFunctionFieldBar ℓ))) :
      modularFunctionFieldBar ℓ) : LaurentSeries 𝕂) = ((jTr ℓ (algebraMap _ _ y) : modularFunctionFieldBar ℓ) :
        LaurentSeries 𝕂)
  rw [coe_jTr, ← coe_e₁, AlgEquiv.apply_symm_apply]
  rfl

theorem finiteDimensional_adjoin_jb :
    FiniteDimensional (IntermediateField.adjoin 𝕂 ({jb ℓ} : Set (modularFunctionFieldBar ℓ)))
      (modularFunctionFieldBar ℓ) := by
  have hℓ : ℓ.Prime := Fact.out
  obtain ⟨data⟩ := nonempty_modularPolynomialData_of_squarefree ℓ hℓ.squarefree hℓ.one_lt
  haveI := finiteDimensional_adjoin_jqNModC 𝕂 data
  exact Module.Finite.of_equiv_equiv (e₁ ℓ).symm.toRingEquiv (jTr ℓ) (compat ℓ)

end DivUSol

namespace BridgeSol

end BridgeSol

end

open ModularCurve AlgebraicCurve in
theorem solution (ℓ : ℕ) [Fact ℓ.Prime] :
    FiniteDimensional (IntermediateField.adjoin (AlgebraicClosure ℚ) ({⟨coeffEmb (AlgebraicClosure ℚ) jq, coeffEmb_mem_laurentBaseChange (AlgebraicClosure ℚ) (jq_mem_full ℓ)⟩} : Set (modularFunctionFieldBar ℓ))) (modularFunctionFieldBar ℓ) :=
  DivUSol.finiteDimensional_adjoin_jb ℓ
