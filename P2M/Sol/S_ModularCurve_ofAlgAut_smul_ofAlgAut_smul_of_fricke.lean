module
public import Mathlib
public import Definitions.Def_ModularCurve_ArithmeticGalois
public import Definitions.Def_AlgebraicCurve_FunctionFieldWeilPairingDivisorial
public import Definitions.Def_AlgebraicCurve_PlaceEvaluationAlgebra
public import Theorems.Thm_ModularCurve_adjoin_jBar_jNBar_eq_top
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_ModularCurve_ofAlgAut_smul_ofAlgAut_smul_of_fricke
attribute [-instance] ModularCurve.PhiGen.instNeZeroPhiGenCosetA AlgebraicCurve.instFundamentalIdentityOfSumRamificationInertia AlgebraicCurve.Place.instIsScalarTowerResidueFieldRestrictPushforward AlgebraicCurve.Place.instAlgebraResidueFieldRestrictPushforward AlgebraicCurve.Place.instIsLocalHomRestrictInclusion AlgebraicCurve.Place.instIsRankOneDiscreteWithZeroMultiplicativeIntAdicValuation AlgebraicCurve.Place.instIsTrivialOnWithZeroMultiplicativeIntAdicValuation AlgebraicCurve.Place.instIsPrimeCenter AlgebraicCurve.Place.instIsFractionRingIntegralClosureAt AlgebraicCurve.Place.instIsTorsionFreeSubtypeMemValuationSubringToValuationSubringIntegralClosureAt AlgebraicCurve.Place.instIsDedekindDomainIntegralClosureAt AlgebraicCurve.Place.instFiniteSubtypeMemValuationSubringToValuationSubringIntegralClosureAt AlgebraicCurve.IsCurveOver.instNontrivialKaehler AlgebraicCurve.IsCurveOver.instFreeKaehler AlgebraicCurve.IsCurveOver.toHasPrincipalDivisors AlgebraicCurve.IsCurveOver.instFiniteResidue instDecEqAlgebraicClosureRat WeierstrassCurve.Affine.Point.instDistribMulActionAlgEquiv WeierstrassCurve.Affine.Point.instModuleZModTorsionBy WeierstrassCurve.Affine.Point.instSMulTorsionBy WeierstrassCurve.Affine.Point.instDistribMulActionTorsionBy WeierstrassCurve.Affine.Point.instSMulAlgEquiv WeierstrassCurve.Affine.Point.instSMulCommClassAlgEquivZModTorsionBy AlgebraicCurve.RationalFunctionField.instNontrivialSubtypeUnitsWithZeroMultiplicativeIntMemSubgroupValueGroupRatFuncValuationInftyValuation_definitions
attribute [-simp] HahnSeries.ramScale_apply ModularCurve.evalAtJqN_X ModularCurve.qTwistFun_coeff ModularCurve.swapBivar_C_X ModularCurve.PhiGen.cosetA_succ ModularCurve.qTwist_coeff ModularCurve.PhiGen.cosetB_zero ModularCurve.PhiGen.cosetA_zero ModularCurve.qTwist_single ModularCurve.swapBivar_X ModularCurve.aeval_toRingHom_X ModularCurve.PhiGen.cosetB_succ ModularForm.val_heckeDiagMatrix ModularForm.heckeU_zero ModularForm.heckeU_zero_left ModularForm.heckeT_zero ModularForm.val_heckeMatrix ModularForm.heckeMatrix_zero ModularForm.heckeT_zero_left ModularForm.heckeDiagMatrix_zero ModularForm.val_upperTriangularGL AlgebraicCurve.Divisor.mapRestrict_single AlgebraicCurve.Divisor.pushforward_single AlgebraicCurve.Place.coe_restrictInclusion AlgebraicCurve.Place.mem_fiber AlgebraicCurve.Place.restrict_toValuationSubring AlgebraicCurve.Divisor.degree_pushforward AlgebraicCurve.Place.restrictResidueMap_residue AlgebraicCurve.Pic0.coe_pushforwardDegZeroHom AlgebraicCurve.Pic0.coe_pullbackDegZeroHom AlgebraicCurve.Place.congrEquiv_symm_apply AlgebraicCurve.RationalFunctionField.heightOneSpectrumOfIrreducible_asIdeal AlgebraicCurve.Place.congrRingEquiv_toValuationSubring AlgebraicCurve.Place.congrEquiv_apply AlgebraicCurve.Place.coe_comapSymmRingEquiv_apply AlgebraicCurve.RationalFunctionField.deg_placeOfPoint AlgebraicCurve.RationalFunctionField.placeInfty_toValuationSubring AlgebraicCurve.Place.placeOfPrime_toValuationSubring AlgebraicCurve.Place.mem_fiberOver AlgebraicCurve.Place.fiberEquiv_symm_apply
attribute [-simp] AlgebraicCurve.Place.fiberEquiv_apply AlgebraicCurve.Place.centerHeightOneSpectrum_asIdeal AlgebraicCurve.IsFrobeniusEndo.frobNormRingHom_apply ModularCurve.frobeniusPushforwardGeomLevelPic0_mk ModularCurve.coe_frobeniusGeomLevelEquiv_apply ModularCurve.coe_frobeniusPushforwardGeomLevelDegZero ModularCurve.heckeFibreGeomLevelPic0OfIsCurveOver_mk ModularCurve.frobeniusGeomLevel_apply_coe ModularCurve.frobeniusPullbackGeomLevelPic0OfIsCurveOver_mk ModularCurve.coe_heckeFibreGeomLevelDegZero ModularCurve.coe_frobeniusPullbackGeomLevelDegZero ModularCurve.frobeniusPullbackGeomLevelPic0_mk ModularCurve.frobeniusPullbackGeomLevel_single ModularCurve.heckeFibreGeomLevelPic0_mk ModularCurve.frobeniusPushforwardGeomLevelPic0OfIsCurveOver_mk ModularCurve.frobeniusPushforwardGeomLevel_single ModularCurve.qExpandAlgC_apply AlgebraicCurve.Divisor.degree_pushforwardAlong AlgebraicCurve.Pic0.coe_degZeroCorrespondence AlgebraicCurve.Place.mem_fiberAlong AlgebraicCurve.coe_frobeniusPushforwardDegZero AlgebraicCurve.IsFrobeniusEndo.coe_frobeniusPullbackDegZero ModularCurve.jqNModC_one ModularCurve.reduceModBivar_C_X ModularCurve.laurentMap_coeff ModularCurve.reduceModBivar_X ModularCurve.laurentMap_single ModularCurve.evalAtJInt_X ModularCurve.evalAtJMod_X ModularCurve.jqNMod_one ModularCurve.aeval_heckeGen ModularCurve.coe_mTorsionGaloisRep_apply ModularCurve.eisensteinSystem_of_dvd ModularCurve.eisensteinSystem_of_not_dvd FreyPackage.mk.sizeOf_spec FreyPackage.mk.injEq WeierstrassCurve.Affine.Point.galoisRepModuleEnd_apply AlgebraicCurve.RationalFunctionField.placeEquivOption_placeInfty AlgebraicCurve.RationalFunctionField.placeEquivOption_symm_some AlgebraicCurve.RationalFunctionField.placeEquivOption_placeOfPoint
attribute [-simp] AlgebraicCurve.RationalFunctionField.placeEquivOption_symm_none

set_option autoImplicit false

noncomputable section

p2m_open "AlgebraicCurve ModularCurve P2MW.S_ModularCurve_ofAlgAut_smul_ofAlgAut_smul_of_fricke.ModularCurve"

namespace ModularCurve
p2m_export "ModularCurve" "arithmeticRingAut arithmeticRingAut_algebraMap arithmeticGalois galois_smul_pic0_def modularFunctionFieldBar JZero qExpand qExpand_one_apply jq modularFunctionFieldFull jqd_mem_full coeffEmb coeffMap_coeffEmb coeffEmb_mem_laurentBaseChange adjoin_jBar_jNBar_eq_top jq_mem_full"
namespace PEdge
p2m_open "ModularCurve"

section Fricke

variable (N : ℕ) [NeZero N]

def IsFrickeBar (σ : modularFunctionFieldBar N ≃ₐ[AlgebraicClosure ℚ] modularFunctionFieldBar N) : Prop :=
  ∀ (a b : ℕ) [NeZero a] [NeZero b], a * b = N →
    ∀ x : modularFunctionFieldBar N,
      (x : LaurentSeries (AlgebraicClosure ℚ)) = coeffEmb (AlgebraicClosure ℚ) (qExpand ℚ a jq) →
        ((σ x : modularFunctionFieldBar N) : LaurentSeries (AlgebraicClosure ℚ))
          = coeffEmb (AlgebraicClosure ℚ) (qExpand ℚ b jq)

def jBarGen : modularFunctionFieldBar N :=
  ⟨coeffEmb (AlgebraicClosure ℚ) jq, coeffEmb_mem_laurentBaseChange (AlgebraicClosure ℚ) (jq_mem_full N)⟩

def jNBarGen : modularFunctionFieldBar N :=
  ⟨coeffEmb (AlgebraicClosure ℚ) (qExpand ℚ N jq),
    coeffEmb_mem_laurentBaseChange (AlgebraicClosure ℚ) (jqd_mem_full N (dvd_refl N))⟩

theorem adjoin_gens_eq_top :
    IntermediateField.adjoin (AlgebraicClosure ℚ) ({jBarGen N, jNBarGen N} : Set (modularFunctionFieldBar N))
      = ⊤ :=
  ModularCurve.adjoin_jBar_jNBar_eq_top (AlgebraicClosure ℚ) N

variable {N}
variable {σ : modularFunctionFieldBar N ≃ₐ[AlgebraicClosure ℚ] modularFunctionFieldBar N}

theorem fricke_jBarGen (hσ : IsFrickeBar N σ) : σ (jBarGen N) = jNBarGen N := by
  refine Subtype.ext ?_
  refine hσ 1 N (one_mul N) (jBarGen N) ?_
  show coeffEmb (AlgebraicClosure ℚ) jq = coeffEmb (AlgebraicClosure ℚ) (qExpand ℚ 1 jq)
  rw [qExpand_one_apply]

theorem fricke_jNBarGen (hσ : IsFrickeBar N σ) : σ (jNBarGen N) = jBarGen N := by
  refine Subtype.ext ?_
  have h := hσ N 1 (mul_one N) (jNBarGen N) rfl
  rw [qExpand_one_apply] at h
  exact h

theorem algHom_ext_gens {φ ψ : modularFunctionFieldBar N →ₐ[AlgebraicClosure ℚ] modularFunctionFieldBar N}
    (h1 : φ (jBarGen N) = ψ (jBarGen N)) (h2 : φ (jNBarGen N) = ψ (jNBarGen N)) : φ = ψ := by

  let T : IntermediateField (AlgebraicClosure ℚ) (modularFunctionFieldBar N) :=
    (AlgHom.equalizer φ ψ).toIntermediateField (fun x hx => by
      rw [AlgHom.mem_equalizer] at hx ⊢
      rw [map_inv₀, map_inv₀, hx])
  have hle : IntermediateField.adjoin (AlgebraicClosure ℚ)
      ({jBarGen N, jNBarGen N} : Set (modularFunctionFieldBar N)) ≤ T := by
    rw [IntermediateField.adjoin_le_iff]
    intro x hx
    rcases hx with rfl | rfl
    · exact h1
    · exact h2
  rw [adjoin_gens_eq_top] at hle
  refine AlgHom.ext fun x => ?_
  have hx : x ∈ T := hle IntermediateField.mem_top
  exact hx

theorem fricke_fricke (hσ : IsFrickeBar N σ) (x : modularFunctionFieldBar N) : σ (σ x) = x := by
  have key : (σ.trans σ).toAlgHom = AlgHom.id (AlgebraicClosure ℚ) (modularFunctionFieldBar N) := by
    refine algHom_ext_gens ?_ ?_
    · show σ (σ (jBarGen N)) = jBarGen N
      rw [fricke_jBarGen hσ, fricke_jNBarGen hσ]
    · show σ (σ (jNBarGen N)) = jNBarGen N
      rw [fricke_jNBarGen hσ, fricke_jBarGen hσ]
  exact AlgHom.congr_fun key x

theorem fricke_smul_fricke_smul (hσ : IsFrickeBar N σ) (z : JZero N) :
    SemilinearAut.ofAlgAut σ • (SemilinearAut.ofAlgAut σ • z) = z := by
  have hσσ : σ * σ = 1 :=
    AlgEquiv.ext fun x => (AlgEquiv.mul_apply σ σ x).trans ((fricke_fricke hσ x).trans (AlgEquiv.one_apply x).symm)
  rw [← mul_smul, ← map_mul, hσσ, map_one, one_smul]

end Fricke

section FrobLevel

variable {N : ℕ} [NeZero N] {n : ℕ} [NeZero n]
variable {σ : modularFunctionFieldBar N ≃ₐ[AlgebraicClosure ℚ] modularFunctionFieldBar N}

end FrobLevel

end ModularCurve.PEdge

theorem solution (N : ℕ) [NeZero N]
    (σ : ModularCurve.modularFunctionFieldBar N ≃ₐ[AlgebraicClosure ℚ] ModularCurve.modularFunctionFieldBar N)
    (hσ : ∀ (a b : ℕ) [NeZero a] [NeZero b], a * b = N →
      ∀ x : ModularCurve.modularFunctionFieldBar N,
        (x : LaurentSeries (AlgebraicClosure ℚ))
            = ModularCurve.coeffEmb (AlgebraicClosure ℚ) (ModularCurve.qExpand ℚ a ModularCurve.jq) →
          ((σ x : ModularCurve.modularFunctionFieldBar N) : LaurentSeries (AlgebraicClosure ℚ))
            = ModularCurve.coeffEmb (AlgebraicClosure ℚ) (ModularCurve.qExpand ℚ b ModularCurve.jq))
    (z : ModularCurve.JZero N) :
    AlgebraicCurve.SemilinearAut.ofAlgAut σ • (AlgebraicCurve.SemilinearAut.ofAlgAut σ • z) = z :=
  ModularCurve.PEdge.fricke_smul_fricke_smul hσ z

end
