import Mathlib.Algebra.GroupWithZero.Action.ConjAct
import Mathlib
import Definitions.Def_CuspForm_TwoCuspLattice
import Definitions.Def_AlgebraicCurve_CanonicalLocalResidueInstanceV2
import Definitions.Def_AlgebraicCurve_PlaceEvaluation
import Definitions.Def_AlgebraicCurve_PlacesOverDVR
import Definitions.Def_AlgebraicCurve_PoleDivisorPackage
import Definitions.Def_AlgebraicCurve_RatFuncPlaceClassification
import Definitions.Def_CohCarrier_Lower
import Definitions.Def_Gamma0HeckeOperatorHom
import Definitions.Def_ModularCurve_CharLFrobeniusGeomLevel
import Definitions.Def_ModularCurve_HeckeAlgebraHom
import Definitions.Def_ModularCurve_LevelNFunctionField
import Definitions.Def_ModularCurve_PeriodLattice
import Definitions.Def_AlgebraicCurve_FrobeniusEndoPic0
import Definitions.Def_AlgebraicCurve_IsCurveOver
import Definitions.Def_AlgebraicCurve_PlaceCompletion
import Definitions.Def_AlgebraicCurve_RatFuncPlaceInfty
import Definitions.Def_AlgebraicCurve_RatFuncPlaces
import Definitions.Def_AlgebraicCurve_WeilOfKaehler
import Definitions.Def_CuspForm_HeckeAlgebra
import Definitions.Def_HeckeGalois_EichlerShimura
import Definitions.Def_ModularCurve_FibrePoly
import Definitions.Def_ModularCurve_PeriodMap
import Definitions.Def_PeriodPair_Uniformization
import P2M.Sol.S_CuspForm_stableU
import P2M.Sol.S_ModularFormClass_qCoeff_comp_heckeDiagMatrix_smul
import P2M.Sol.S_ModularForm_finiteDimensional_of_isArithmetic
import Theorems.Thm_CuspForm_stableD
import Theorems.Thm_ModularCurve_frobenius_identity_geom_unconditional
import Definitions.Def_IharaAmalgamMap
import Definitions.Def_Gamma0Away
import Definitions.Def_IharaAmalgam
import Theorems.Thm_ModularForm_alSlash_add_heckeU_slash_eq_self_of_mem_GammaH
import Theorems.Thm_ModularForm_AtkinLehnerDatum_exists_mem_Gamma0_alGL_mul_eq
import P2M.Sol.S_CuspForm_finiteDimensional_of_isArithmetic
import Theorems.Thm_CuspForm_stableU
import Theorems.Thm_ModularFormClass_qCoeff_comp_heckeDiagMatrix_smul
import Theorems.Thm_CuspForm_alSlash_alSlash_eq_pow_smul_diamondLinH
namespace P2MW.S_CuspForm_exists_qCoeff_alSlash_heckeULinH_add_qCoeff_diamondLinH_eq_mul_of_mem_twoCuspLattice
attribute [-instance] CuspForm.heckeAlgebra.instCommRing CuspForm.heckeAlgebra.instIsMulCommutative CuspForm.heckeAlgebra.instIsAddTorsionFree instDecEqAlgebraicClosureRat WeierstrassCurve.Affine.Point.instDistribMulActionAlgEquiv WeierstrassCurve.Affine.Point.instModuleZModTorsionBy WeierstrassCurve.Affine.Point.instSMulTorsionBy WeierstrassCurve.Affine.Point.instDistribMulActionTorsionBy WeierstrassCurve.Affine.Point.instSMulAlgEquiv WeierstrassCurve.Affine.Point.instSMulCommClassAlgEquivZModTorsionBy HeckeEis.instFiniteIndexHeckeUpper ModularCurve.Period.parabolicHoms_int_moduleFinite ModularCurve.Period.instGroupFG_SL2Z ModularCurve.Period.instIsNoetherian_addHom_int ModularCurve.Period.instGroupFG_Gamma0 AlgebraicCurve.Place.instIsScalarTowerSubtypeMemValuationSubringToValuationSubring AlgebraicCurve.Divisor.instDistribMulActionAlgEquiv AlgebraicCurve.Place.instSMulAlgEquiv AlgebraicCurve.Place.instIsPrincipalIdealRingSubtypeMemValuationSubringToValuationSubring AlgebraicCurve.Place.instIsDiscreteValuationRingSubtypeMemValuationSubringToValuationSubring AlgebraicCurve.Pic0.instDistribMulActionAlgEquiv AlgebraicCurve.Place.instAlgebraSubtypeMemValuationSubringToValuationSubring AlgebraicCurve.Place.instMulActionAlgEquiv AlgebraicCurve.Pic0.instSMulAlgEquiv AlgebraicCurve.IsCurveOver.instNontrivialKaehler AlgebraicCurve.IsCurveOver.instFreeKaehler AlgebraicCurve.IsCurveOver.toHasPrincipalDivisors AlgebraicCurve.IsCurveOver.instFiniteResidue AlgebraicCurve.SemilinearAut.instDistribMulActionSubtypeProdRingAutMemSubgroupPic0 AlgebraicCurve.SemilinearAut.instDistribMulActionSubtypeProdRingAutMemSubgroupDivisor AlgebraicCurve.Pic0.instModuleZModTorsion AlgebraicCurve.SemilinearAut.instSMulSubtypeProdRingAutMemSubgroupPlace AlgebraicCurve.SemilinearAut.instDistribMulActionTorsion AlgebraicCurve.SemilinearAut.instSMulSubtypeProdRingAutMemSubgroupPic0 AlgebraicCurve.SemilinearAut.instSMulTorsion AlgebraicCurve.SemilinearAut.instMulActionSubtypeProdRingAutMemSubgroupPlace AlgebraicCurve.SemilinearAut.instSMulCommClassZModTorsion AlgebraicCurve.SemilinearAut.instMulSemiringActionSubtypeProdRingAutMemSubgroup AlgebraicCurve.instFundamentalIdentityOfSumRamificationInertia AlgebraicCurve.Place.instIsScalarTowerResidueFieldRestrictPushforward
attribute [-instance] AlgebraicCurve.Place.instAlgebraResidueFieldRestrictPushforward AlgebraicCurve.Place.instIsLocalHomRestrictInclusion AlgebraicCurve.Place.instIsPrimeCenter AlgebraicCurve.Place.instIsFractionRingIntegralClosureAt AlgebraicCurve.Place.instIsTorsionFreeSubtypeMemValuationSubringToValuationSubringIntegralClosureAt AlgebraicCurve.Place.instIsDedekindDomainIntegralClosureAt AlgebraicCurve.Place.instFiniteSubtypeMemValuationSubringToValuationSubringIntegralClosureAt AlgebraicCurve.Place.instIsRankOneDiscreteWithZeroMultiplicativeIntAdicValuation AlgebraicCurve.Place.instIsTrivialOnWithZeroMultiplicativeIntAdicValuation AlgebraicCurve.RationalFunctionField.instNontrivialSubtypeUnitsWithZeroMultiplicativeIntMemSubgroupValueGroupRatFuncValuationInftyValuation_definitions AlgebraicCurve.instHasLocalResidue_of_hasCanonicalLocalResidueK AlgebraicCurve.instHasCanonicalLocalResidueK_of_hasCanonicalLocalResidueKStar AlgebraicCurve.Place.kw_ffgc_finiteDimensional_adicCompletion instAlgebraSubtypeMemValuationSubring_definitions AlgebraicCurve.Place.kw_ffgc_isScalarTower_integersIntegersCompletion ModularCurve.KwF4gRRTate.instAlgebraKAdicCompletionIntegers AlgebraicCurve.Place.kw_ffgc_continuousSMul_adicCompletionComap AlgebraicCurve.Place.kw_ffgc_isScalarTower_integersCompletionCompletion IsDedekindDomain.HeightOneSpectrum.adicCompletion.instIsDiscreteValuationRingSubtypeMemValuationSubringAdicCompletionIntegers_definitions IsDedekindDomain.HeightOneSpectrum.adicCompletion.instDimensionLEOneSubtypeMemValuationSubringAdicCompletionIntegers_definitions IsDedekindDomain.HeightOneSpectrum.instLiesOverSubtypeAdicCompletionMemValuationSubringAdicCompletionIntegersCompletionIdealAsIdeal IsDedekindDomain.HeightOneSpectrum.adicCompletion.instIsPrincipalIdealRingSubtypeMemValuationSubringAdicCompletionIntegers_definitions IsDedekindDomain.HeightOneSpectrum.adicCompletion.instIsDiscreteValuationRingSubtypeMemSubringIntegerWithZeroMultiplicativeInt_definitions IsDedekindDomain.HeightOneSpectrum.instIsRankOneDiscreteWithZeroMultiplicativeIntAdicCompletionV_definitions AlgebraicCurve.instHasCanonicalLocalResidueK AlgebraicCurve.Place.instAlgebra_restrictResidueField AlgebraicCurve.Place.instIsScalarTower_restrictResidueField AlgebraicCurve.instHasLocalResidue AlgebraicCurve.HasSeparableResidue.of_perfectField_of_isCurveOver AlgebraicCurve.HasSeparableResidue.of_perfectField AlgebraicCurve.Place.instIsLocalHom_restrictSubringHom AlgebraicCurve.instHasCanonicalLocalResidueKStar ModularCurve.KwNo6Pin.isLocalRing_completion CohCarrier.GammaHLower_finiteIndex Ihara.instGroupIharaAmalgam
attribute [-simp] ModularCurve.dualHeckeRep_apply_apply ModularCurve.coe_segmentPath ModularCurve.cuspHeckeAeval_heckeGen ModularCurve.coe_periodLatticeRestrict_apply CuspForm.heckeAlgebra.coe_U CuspForm.heckeAlgebra.coe_T ModularForm.coe_heckeTLin_apply CuspForm.coe_heckeULin_apply CuspForm.coe_heckeTLin_apply ModularForm.coe_heckeULin_apply ModularCurve.aeval_heckeGen ModularCurve.coe_mTorsionGaloisRep_apply ModularCurve.eisensteinSystem_of_dvd ModularCurve.eisensteinSystem_of_not_dvd FreyPackage.mk.sizeOf_spec FreyPackage.mk.injEq WeierstrassCurve.Affine.Point.galoisRepModuleEnd_apply ModularCurve.Period.IsEquivariantPrimitive.periodHom_apply ModularCurve.Period.IsEquivariantPrimitive.period_one HeckeEis.heckeConjMat_apply_one_one HeckeEis.coe_heckeConjSL HeckeEis.mem_heckeUpperSL HeckeEis.resHom_apply HeckeEis.heckeConjMat_apply_zero_one HeckeEis.coe_transferAux HeckeEis.coe_heckeConj HeckeEis.alphaMat_apply_one_one HeckeEis.heckeConjMat_apply_one_zero HeckeEis.alphaMat_apply_zero_one HeckeEis.pullbackHom_apply HeckeEis.alphaMat_apply_one_zero HeckeEis.alphaMat_apply_zero_zero HeckeEis.heckeConjMat_apply_zero_zero ModularCurve.LevelN.coe_jGen PeriodPair.weierstrassCurve_a₆ PeriodPair.weierstrassCurve_a₃ PeriodPair.weierstrassCurve_a₁ PeriodPair.ofTau_ω₂ PeriodPair.scale_ω₂ PeriodPair.ofTau_ω₁
attribute [-simp] PeriodPair.toPoint_zero PeriodPair.toPoint_of_mem PeriodPair.weierstrassCurve_a₂ PeriodPair.ofTau_lattice PeriodPair.scale_ω₁ PeriodPair.weierstrassCurve_a₄ AlgebraicCurve.Place.mk.injEq AlgebraicCurve.Divisor.degree_single AlgebraicCurve.Divisor.smul_single AlgebraicCurve.Place.smul_toValuationSubring AlgebraicCurve.Place.heightOneSpectrum_asIdeal AlgebraicCurve.Place.coe_algebraMap AlgebraicCurve.Place.ord_one AlgebraicCurve.Place.coe_smulRingEquiv_apply AlgebraicCurve.Pic0.coe_degZeroSMulHom AlgebraicCurve.Place.deg_smul AlgebraicCurve.Pic0.mk_zero AlgebraicCurve.Place.mk.sizeOf_spec AlgebraicCurve.Divisor.degree_smul AlgebraicCurve.Pic0.mk_add AlgebraicCurve.Place.ord_zero AlgebraicCurve.Place.ofHeightOneSpectrum_toValuationSubring AlgebraicCurve.Place.differentialCoeff_zero AlgebraicCurve.Place.differentialCoeff_dCoord AlgebraicCurve.mulAdele_apply AlgebraicCurve.residuePairing_apply_coe AlgebraicCurve.mem_adeleBdd AlgebraicCurve.weilSmul_one AlgebraicCurve.diagonalHom_apply AlgebraicCurve.weilSmul_apply AlgebraicCurve.adeleSpaceMul_coe AlgebraicCurve.mulAdele_one AlgebraicCurve.SemilinearAut.toRingAut_inv AlgebraicCurve.SemilinearAut.smul_def AlgebraicCurve.SemilinearAut.smul_single AlgebraicCurve.SemilinearAut.smul_toValuationSubring AlgebraicCurve.SemilinearAut.baseAut_inv AlgebraicCurve.SemilinearAut.baseAut_ofAlgAut AlgebraicCurve.SemilinearAut.toRingAut_ofAlgAut AlgebraicCurve.SemilinearAut.torsionRep_apply
attribute [-simp] AlgebraicCurve.SemilinearAut.toRingAut_one AlgebraicCurve.SemilinearAut.deg_smul AlgebraicCurve.SemilinearAut.degree_smul AlgebraicCurve.SemilinearAut.coe_degZeroSMulHom AlgebraicCurve.SemilinearAut.baseAut_mul AlgebraicCurve.SemilinearAut.coe_smulValuationSubringEquiv_apply AlgebraicCurve.SemilinearAut.baseAut_one AlgebraicCurve.SemilinearAut.ofAlgAut_smul AlgebraicCurve.SemilinearAut.coe_torsion_smul AlgebraicCurve.SemilinearAut.toRingAut_mul AlgebraicCurve.Divisor.degree_pushforwardAlong AlgebraicCurve.Pic0.coe_degZeroCorrespondence AlgebraicCurve.Place.mem_fiberAlong AlgebraicCurve.Divisor.mapRestrict_single AlgebraicCurve.Divisor.pushforward_single AlgebraicCurve.Place.coe_restrictInclusion AlgebraicCurve.Place.mem_fiber AlgebraicCurve.Place.restrict_toValuationSubring AlgebraicCurve.Divisor.degree_pushforward AlgebraicCurve.Place.restrictResidueMap_residue AlgebraicCurve.Pic0.coe_pushforwardDegZeroHom AlgebraicCurve.Pic0.coe_pullbackDegZeroHom AlgebraicCurve.Place.placeOfPrime_toValuationSubring AlgebraicCurve.Place.mem_fiberOver AlgebraicCurve.Place.fiberEquiv_symm_apply AlgebraicCurve.Place.fiberEquiv_apply AlgebraicCurve.Place.centerHeightOneSpectrum_asIdeal AlgebraicCurve.Place.congrEquiv_symm_apply AlgebraicCurve.RationalFunctionField.heightOneSpectrumOfIrreducible_asIdeal AlgebraicCurve.Place.congrRingEquiv_toValuationSubring AlgebraicCurve.Place.congrEquiv_apply AlgebraicCurve.Place.coe_comapSymmRingEquiv_apply AlgebraicCurve.RationalFunctionField.deg_placeOfPoint AlgebraicCurve.IsFrobeniusEndo.frobNormRingHom_apply ModularCurve.frobeniusPushforwardGeomLevelPic0_mk ModularCurve.coe_frobeniusGeomLevelEquiv_apply ModularCurve.coe_frobeniusPushforwardGeomLevelDegZero ModularCurve.heckeFibreGeomLevelPic0OfIsCurveOver_mk ModularCurve.frobeniusGeomLevel_apply_coe ModularCurve.frobeniusPullbackGeomLevelPic0OfIsCurveOver_mk
attribute [-simp] ModularCurve.coe_heckeFibreGeomLevelDegZero ModularCurve.coe_frobeniusPullbackGeomLevelDegZero ModularCurve.frobeniusPullbackGeomLevelPic0_mk ModularCurve.frobeniusPullbackGeomLevel_single ModularCurve.heckeFibreGeomLevelPic0_mk ModularCurve.frobeniusPushforwardGeomLevelPic0OfIsCurveOver_mk ModularCurve.frobeniusPushforwardGeomLevel_single ModularCurve.qExpandAlgC_apply AlgebraicCurve.coe_frobeniusPushforwardDegZero AlgebraicCurve.IsFrobeniusEndo.coe_frobeniusPullbackDegZero ModularCurve.jqNModC_one ModularCurve.qExpand_coeff_mul ModularCurve.qExpandₐ_apply ModularCurve.jqN_one ModularCurve.qExpand_single ModularCurve.dedekindPsi_one ModularCurve.ModularPolynomialData.mk.sizeOf_spec ModularCurve.evalAtJ_X ModularCurve.ModularPolynomialData.mk.injEq ModularCurve.constantCoeff_jNum ModularCurve.constantCoeff_eisenstein4 ModularCurve.qExpand_C ModularCurve.coeff_jq_neg_one ModularCurve.constantCoeff_jNumQ ModularCurve.reduceModBivar_C_X ModularCurve.laurentMap_coeff ModularCurve.reduceModBivar_X ModularCurve.laurentMap_single ModularCurve.evalAtJInt_X ModularCurve.evalAtJMod_X ModularCurve.jqNMod_one AlgebraicCurve.TranscendenceTower.mk.sizeOf_spec AlgebraicCurve.IntegralBasisInLSpace.mk.injEq AlgebraicCurve.TranscendenceTower.mk.injEq AlgebraicCurve.PoleDivisorPackage.mk.sizeOf_spec AlgebraicCurve.IntegralBasisInLSpace.mk.sizeOf_spec AlgebraicCurve.PoleDivisorPackage.mk.injEq AlgebraicCurve.RationalFunctionField.placeInfty_toValuationSubring AlgebraicCurve.RationalFunctionField.placeEquivOption_placeInfty AlgebraicCurve.RationalFunctionField.placeEquivOption_symm_some
attribute [-simp] AlgebraicCurve.RationalFunctionField.placeEquivOption_placeOfPoint AlgebraicCurve.RationalFunctionField.placeEquivOption_symm_none AlgebraicCurve.Divisor.evalFun_zero AlgebraicCurve.Place.evalAt_one AlgebraicCurve.Place.CanonicalLocalResidueDataK.mk.sizeOf_spec AlgebraicCurve.Place.CanonicalLocalResidueDataK.mk.injEq AlgebraicCurve.adeleSingle_coe AlgebraicCurve.kaehlerResidueTermKFam_apply AlgebraicCurve.Place.LocalResidueData.mk.injEq AlgebraicCurve.Place.LocalResidueData.mk.sizeOf_spec AlgebraicCurve.Place.kw_ffgc_adicCompletionComapIntegers_coe AlgebraicCurve.Place.CanonicalLocalResidueDataS.mk.sizeOf_spec AlgebraicCurve.Place.mem_simplePoleSubmodule AlgebraicCurve.Place.coe_uniformizerSubring ModularCurve.Lg37.Lg37CompletionSection.mk.injEq AlgebraicCurve.Place.CoefficientFieldSection.mk.injEq AlgebraicCurve.Place.CanonicalLocalResidueDataS.mk.injEq ModularCurve.Lg37.Lg37CompletionSection.mk.sizeOf_spec AlgebraicCurve.Place.CoefficientFieldSection.mk.sizeOf_spec AlgebraicCurve.Place.poleSubmodule_one AlgebraicCurve.Place.mem_poleSubmodule CohCarrier.uMat_apply_10 CohCarrier.rightQuotEquivOfDvd_apply CohCarrier.uMat_apply_11 CohCarrier.uMat_apply_01 CohCarrier.uMat_apply_00 CohCarrier.coe_uElt Ihara.wConj_coe Ihara.wConj_symm_coe Ihara.coe_iota1 Ihara.coe_iota1SL Ihara.iota1Mat_apply_one_zero Ihara.iota1Mat_apply_zero_zero Ihara.iota1Mat_apply_zero_one Ihara.iota1Mat_apply_one_one Ihara.coe_iota0 Ihara.iharaEdge_one Ihara.pairFamily_zero Ihara.iharaEdge_zero Ihara.pairFamily_one
attribute [-simp] Ihara.coe_amalgamToGamma0Away Ihara.coe_vertexZero Ihara.coe_slToAway

set_option autoImplicit false

noncomputable section

open scoped MatrixGroups ModularForm Pointwise Manifold
open CongruenceSubgroup CohCarrier UpperHalfPlane

namespace AtkinLiRat

section Group

variable {M : ℕ} {H : Subgroup (ZMod M)ˣ}

abbrev Γ (M : ℕ) (H : Subgroup (ZMod M)ˣ) : Subgroup (GL (Fin 2) ℝ) :=
  ((GammaH M H : Subgroup SL(2, ℤ)) : Subgroup (GL (Fin 2) ℝ))

theorem T_mem_GammaH : ModularGroup.T ∈ GammaH M H := by
  rw [mem_GammaH_iff]
  have hT0 : ModularGroup.T ∈ Gamma0 M := by
    rw [Gamma0_mem]; simp [ModularGroup.T]
  refine ⟨hT0, ?_⟩
  have : gamma0Units M ⟨ModularGroup.T, hT0⟩ = 1 := by
    ext
    rw [val_gamma0Units]
    show ((ModularGroup.T 1 1 : ℤ) : ZMod M) = ((1 : (ZMod M)ˣ) : ZMod M)
    simp [ModularGroup.T]
  rw [this]
  exact one_mem H

theorem one_mem_strictPeriods : (1 : ℝ) ∈ (Γ M H).strictPeriods := by
  rw [Subgroup.strictPeriods_eq_zmultiples_one_of_T_mem T_mem_GammaH]
  exact AddSubgroup.mem_zmultiples _

theorem mem_GammaH_of_unitsMap_eq {R : ℕ} (hR : R ∣ M)
    (hHp : ∀ u : (ZMod M)ˣ, ZMod.unitsMap hR u = 1 → u ∈ H)
    {δ : SL(2, ℤ)} (hδ : δ ∈ Gamma0 M) {u : (ZMod M)ˣ} (hu : u ∈ H)
    (h : ZMod.unitsMap hR (gamma0Units M ⟨δ, hδ⟩) = ZMod.unitsMap hR u) :
    δ ∈ GammaH M H := by
  rw [mem_GammaH_iff]
  refine ⟨hδ, ?_⟩
  have hker : gamma0Units M ⟨δ, hδ⟩ * u⁻¹ ∈ H :=
    hHp _ (by rw [map_mul, map_inv, h, mul_inv_cancel])
  simpa using H.mul_mem hker hu

theorem hHp_transfer {R₁ R₂ : ℕ} (h₁ : R₁ ∣ M) (h₂ : R₂ ∣ M) (heq : R₁ = R₂)
    (hHp : ∀ u : (ZMod M)ˣ, ZMod.unitsMap h₁ u = 1 → u ∈ H) :
    ∀ u : (ZMod M)ˣ, ZMod.unitsMap h₂ u = 1 → u ∈ H := by
  subst heq
  exact hHp

theorem Gamma0_le_of_dvd {R : ℕ} (hR : R ∣ M) : Gamma0 M ≤ Gamma0 R := by
  intro γ hγ
  rw [Gamma0_mem] at hγ ⊢
  have := congrArg (ZMod.castHom hR (ZMod R)) hγ
  rw [map_zero, map_intCast] at this
  exact this

theorem unitsMap_gamma0Units {R : ℕ} [NeZero R] (hR : R ∣ M) (σ : Gamma0 M) :
    ZMod.unitsMap hR (gamma0Units M σ) = gamma0Units R ⟨σ, Gamma0_le_of_dvd hR σ.2⟩ := by
  ext
  rw [ZMod.unitsMap_val, val_gamma0Units, val_gamma0Units]
  show ((((σ : SL(2, ℤ)) 1 1 : ℤ) : ZMod M).cast : ZMod R) = (((σ : SL(2, ℤ)) 1 1 : ℤ) : ZMod R)
  rw [ZMod.cast_intCast hR]

end Group

section Forms

variable {M : ℕ} {H : Subgroup (ZMod M)ˣ} {k : ℤ}

scoped instance instFiniteDimensional [NeZero M] : FiniteDimensional ℂ (CuspForm (Γ M H) k) :=
  CuspForm.finiteDimensional_of_isArithmetic (Γ M H) k

def restrictCusp {Γ₁ Γ₂ : Subgroup (GL (Fin 2) ℝ)} (h : Γ₂ ≤ Γ₁) (f : CuspForm Γ₁ k) : CuspForm Γ₂ k where
  toFun := f
  slash_action_eq' A hA := SlashInvariantFormClass.slash_action_eq f A (h hA)
  holo' := f.holo'
  zero_at_cusps' hc := CuspFormClass.zero_at_cusps f (hc.mono h)

@[scoped simp] theorem coe_restrictCusp {Γ₁ Γ₂ : Subgroup (GL (Fin 2) ℝ)} (h : Γ₂ ≤ Γ₁) (f : CuspForm Γ₁ k) :
    ⇑(restrictCusp h f) = ⇑f := rfl

def slashCusp {Γ₁ Γ₂ : Subgroup (GL (Fin 2) ℝ)} (g : GL (Fin 2) ℝ)
    (hg : Γ₂ ≤ ConjAct.toConjAct g⁻¹ • Γ₁) (f : CuspForm Γ₁ k) : CuspForm Γ₂ k :=
  restrictCusp hg (CuspForm.translate f g)

@[scoped simp] theorem coe_slashCusp {Γ₁ Γ₂ : Subgroup (GL (Fin 2) ℝ)} (g : GL (Fin 2) ℝ)
    (hg : Γ₂ ≤ ConjAct.toConjAct g⁻¹ • Γ₁) (f : CuspForm Γ₁ k) :
    ⇑(slashCusp g hg f) = ⇑f ∣[k] g := rfl

def coef (n : ℕ) : CuspForm (Γ M H) k →ₗ[ℂ] ℂ where
  toFun f := ModularFormClass.qCoeff (⇑f) n
  map_add' f g := by
    show PowerSeries.coeff n (qExpansion 1 ⇑(f + g)) =
      PowerSeries.coeff n (qExpansion 1 ⇑f) + PowerSeries.coeff n (qExpansion 1 ⇑g)
    rw [CuspForm.coe_add, qExpansion_add
      (ModularFormClass.analyticAt_cuspFunction_zero f one_pos one_mem_strictPeriods)
      (ModularFormClass.analyticAt_cuspFunction_zero g one_pos one_mem_strictPeriods), map_add]
  map_smul' c f := by
    show PowerSeries.coeff n (qExpansion 1 ⇑(c • f)) = c • PowerSeries.coeff n (qExpansion 1 ⇑f)
    rw [CuspForm.IsGLPos.coe_smul, qExpansion_smul
      (ModularFormClass.analyticAt_cuspFunction_zero f one_pos one_mem_strictPeriods), map_smul]

theorem coef_apply (n : ℕ) (f : CuspForm (Γ M H) k) : coef n f = ModularFormClass.qCoeff (⇑f) n := rfl

theorem coef_of_coe_eq_slash_heckeDiagMatrix {Θ Φ : CuspForm (Γ M H) k} {d : ℕ} (hd : d ≠ 0)
    (h : ⇑Θ = ⇑Φ ∣[k] ModularForm.heckeDiagMatrix d) (n : ℕ) :
    coef n Θ = (d : ℂ) ^ (k - 1) * (if d ∣ n then coef (n / d) Φ else 0) := by
  have hdC : (d : ℂ) ≠ 0 := by exact_mod_cast hd
  have hpow : (d : ℂ) ^ (k - 1) ≠ 0 := zpow_ne_zero _ hdC
  have hfun : (fun τ : ℍ => Φ (ModularForm.heckeDiagMatrix d • τ)) = ⇑(((d : ℂ) ^ (k - 1))⁻¹ • Θ) := by
    funext τ
    rw [CuspForm.IsGLPos.smul_apply, h, ModularForm.slash_heckeDiagMatrix_apply k hd, smul_eq_mul,
      ← mul_assoc, inv_mul_cancel₀ hpow, one_mul]
  have key := ModularFormClass.qCoeff_comp_heckeDiagMatrix_smul Φ one_mem_strictPeriods hd n
  rw [hfun, ← coef_apply, map_smul, smul_eq_mul] at key
  have e : coef n Θ = (d : ℂ) ^ (k - 1) * (((d : ℂ) ^ (k - 1))⁻¹ * coef n Θ) := by
    rw [← mul_assoc, mul_inv_cancel₀ hpow, one_mul]
  rw [e, key]
  rfl

theorem diamondLinH_diamondLinH [NeZero M] (d e : (ZMod M)ˣ) (f : CuspForm (Γ M H) k) :
    CuspForm.diamondLinH k d (CuspForm.diamondLinH k e f) = CuspForm.diamondLinH k (d * e) f := by
  have hD := CuspForm.stableD M H k
  apply DFunLike.coe_injective
  rw [CuspForm.coe_diamondLinH_apply k hD d, CuspForm.coe_diamondLinH_apply k hD e, ← SlashAction.slash_mul,
    ← map_mul]
  have hσ : gamma0Units M (CuspForm.gammaLift M e * CuspForm.gammaLift M d) = d * e := by
    rw [map_mul, CuspForm.gamma0Units_gammaLift, CuspForm.gamma0Units_gammaLift, mul_comm]
  rw [CuspForm.coe_diamondLinH_eq_slash k hD (d * e) (CuspForm.gammaLift M e * CuspForm.gammaLift M d) hσ f]
  rfl

theorem diamondLinH_one [NeZero M] (f : CuspForm (Γ M H) k) : CuspForm.diamondLinH k 1 f = f := by
  apply DFunLike.coe_injective
  rw [CuspForm.coe_diamondLinH_eq_slash k (CuspForm.stableD M H k) 1 1 (map_one _) f]
  show ⇑f ∣[k] (Matrix.SpecialLinearGroup.mapGL ℝ (1 : SL(2, ℤ)) : GL (Fin 2) ℝ) = ⇑f
  rw [map_one, SlashAction.slash_one]

theorem diamondLinH_inv_apply [NeZero M] (d : (ZMod M)ˣ) (f : CuspForm (Γ M H) k) :
    CuspForm.diamondLinH k d⁻¹ (CuspForm.diamondLinH k d f) = f := by
  rw [diamondLinH_diamondLinH, inv_mul_cancel, diamondLinH_one]

end Forms

section AL

variable {M : ℕ} [NeZero M] {H : Subgroup (ZMod M)ˣ} {p : ℕ} (W : ModularForm.AtkinLehnerDatum M p)

omit [NeZero M] in

theorem R_dvd : W.R ∣ M := Dvd.intro_left p W.hM.symm

scoped instance instNeZeroR : NeZero W.R := ⟨W.R_pos.ne'⟩

lemma mapGL_coe_eq (s : SL(2, ℤ)) :
    ((Matrix.SpecialLinearGroup.mapGL ℝ s : GL (Fin 2) ℝ) : Matrix (Fin 2) (Fin 2) ℝ)
      = (s : Matrix (Fin 2) (Fin 2) ℤ).map (algebraMap ℤ ℝ) := rfl

theorem exists_alGL_mul_eq {γ : SL(2, ℤ)} (hγ : γ ∈ Gamma0 M) :
    ∃ δ : SL(2, ℤ), δ ∈ Gamma0 M ∧
      W.alGL * Matrix.SpecialLinearGroup.mapGL ℝ γ = Matrix.SpecialLinearGroup.mapGL ℝ δ * W.alGL ∧
      (((δ : Matrix (Fin 2) (Fin 2) ℤ) 1 1 : ℤ) : ZMod W.R)
        = (((γ : Matrix (Fin 2) (Fin 2) ℤ) 1 1 : ℤ) : ZMod W.R) := by
  obtain ⟨δ, hδ, hW⟩ := ModularForm.AtkinLehnerDatum.exists_mem_Gamma0_alGL_mul_eq W hγ
  refine ⟨δ, hδ, hW, ?_⟩
  have hp0 : (p : ℤ) ≠ 0 := by exact_mod_cast W.q_pos.ne'
  have h11 := congrArg (fun A : GL (Fin 2) ℝ => (A : Matrix (Fin 2) (Fin 2) ℝ) 1 1) hW
  simp only [Units.val_mul, Matrix.mul_apply, Fin.sum_univ_two, ModularForm.AtkinLehnerDatum.alGL_coe,
    mapGL_coe_eq, Matrix.map_apply, ModularForm.AtkinLehnerDatum.mat] at h11
  simp only [Matrix.of_apply, Matrix.cons_val', Matrix.cons_val_zero, Matrix.cons_val_one,
    Matrix.cons_val_fin_one, eq_intCast] at h11
  have hZ : (p : ℤ) * (W.R : ℤ) * (γ : Matrix (Fin 2) (Fin 2) ℤ) 0 1 + (p : ℤ) * (γ : Matrix (Fin 2) (Fin 2) ℤ) 1 1
      = (δ : Matrix (Fin 2) (Fin 2) ℤ) 1 0 * W.b + (δ : Matrix (Fin 2) (Fin 2) ℤ) 1 1 * (p : ℤ) := by
    exact_mod_cast h11
  have hMδ : (M : ℤ) ∣ (δ : Matrix (Fin 2) (Fin 2) ℤ) 1 0 := by
    have := Gamma0_mem.mp hδ
    rwa [← ZMod.intCast_zmod_eq_zero_iff_dvd]
  obtain ⟨s, hs⟩ := hMδ
  rw [hs, W.hM_int] at hZ
  have hcancel : (δ : Matrix (Fin 2) (Fin 2) ℤ) 1 1
      = (γ : Matrix (Fin 2) (Fin 2) ℤ) 1 1 + (W.R : ℤ) * ((γ : Matrix (Fin 2) (Fin 2) ℤ) 0 1 - s * W.b) := by
    have : (p : ℤ) * ((δ : Matrix (Fin 2) (Fin 2) ℤ) 1 1
        - ((γ : Matrix (Fin 2) (Fin 2) ℤ) 1 1 + (W.R : ℤ) * ((γ : Matrix (Fin 2) (Fin 2) ℤ) 0 1 - s * W.b))) = 0 := by
      linear_combination -hZ
    have h2 := (mul_eq_zero.mp this).resolve_left hp0
    linear_combination h2
  rw [hcancel]
  push_cast
  rw [ZMod.natCast_self, zero_mul, add_zero]

theorem le_conj_alGL (hHp : ∀ u : (ZMod M)ˣ, ZMod.unitsMap (R_dvd W) u = 1 → u ∈ H) :
    Γ M H ≤ ConjAct.toConjAct W.alGL⁻¹ • Γ M H := by
  rintro x ⟨γ, hγ, rfl⟩
  rw [Subgroup.mem_pointwise_smul_iff_inv_smul_mem, ← ConjAct.toConjAct_inv, inv_inv,
    ConjAct.toConjAct_smul]
  obtain ⟨hγ0, hγH⟩ := mem_GammaH_iff.mp hγ
  obtain ⟨δ, hδ, hW, hcong⟩ := exists_alGL_mul_eq W hγ0
  refine ⟨δ, ?_, ?_⟩
  · refine mem_GammaH_of_unitsMap_eq (R_dvd W) hHp hδ hγH ?_
    rw [unitsMap_gamma0Units, unitsMap_gamma0Units]
    ext
    rw [val_gamma0Units, val_gamma0Units]
    exact hcong
  · show (Matrix.SpecialLinearGroup.mapGL ℝ δ : GL (Fin 2) ℝ)
      = W.alGL * Matrix.SpecialLinearGroup.mapGL ℝ γ * W.alGL⁻¹
    rw [hW, mul_inv_cancel_right]

def alLin (hHp : ∀ u : (ZMod M)ˣ, ZMod.unitsMap (R_dvd W) u = 1 → u ∈ H) (k : ℤ) :
    CuspForm (Γ M H) k →ₗ[ℂ] CuspForm (Γ M H) k where
  toFun f := slashCusp W.alGL (le_conj_alGL W hHp) f
  map_add' f g := DFunLike.coe_injective <| by
    show ⇑(f + g) ∣[k] W.alGL = ⇑f ∣[k] W.alGL + ⇑g ∣[k] W.alGL
    rw [CuspForm.coe_add, SlashAction.add_slash]
  map_smul' c f := DFunLike.coe_injective <| by
    show ⇑(c • f) ∣[k] W.alGL = c • (⇑f ∣[k] W.alGL)
    rw [CuspForm.IsGLPos.coe_smul, ModularForm.smul_slash, ModularForm.AtkinLehnerDatum.σ_alGL_apply]

@[scoped simp] theorem coe_alLin (hHp : ∀ u : (ZMod M)ˣ, ZMod.unitsMap (R_dvd W) u = 1 → u ∈ H) (k : ℤ)
    (f : CuspForm (Γ M H) k) : ⇑(alLin W hHp k f) = ModularForm.alSlash W k ⇑f := rfl

def scalarGL (hp : 0 < p) : GL (Fin 2) ℝ :=
  Matrix.GeneralLinearGroup.mkOfDetNeZero !![(p : ℝ), 0; 0, (p : ℝ)] (by
    rw [Matrix.det_fin_two_of]
    have hp' : (p : ℝ) ≠ 0 := by exact_mod_cast hp.ne'
    simpa using mul_ne_zero hp' hp')

@[scoped simp] lemma scalarGL_coe (hp : 0 < p) :
    (scalarGL hp : Matrix (Fin 2) (Fin 2) ℝ) = !![(p : ℝ), 0; 0, (p : ℝ)] := rfl

def gammaW : SL(2, ℤ) :=
  ⟨!![W.a, W.b; (W.R : ℤ), (p : ℤ)], by rw [Matrix.det_fin_two_of]; linear_combination W.bezout⟩

omit [NeZero M] in
theorem gammaW_mem : gammaW W ∈ Gamma0 W.R := by
  rw [Gamma0_mem]
  show (((W.R : ℤ) : ℤ) : ZMod W.R) = 0
  push_cast
  exact ZMod.natCast_self _

omit [NeZero M] in
theorem gammaW_apply_11 : ((gammaW W : Matrix (Fin 2) (Fin 2) ℤ) 1 1) = (p : ℤ) := rfl

theorem alGL_eq_gammaW_mul (hp : p ≠ 0) :
    W.alGL = Matrix.SpecialLinearGroup.mapGL ℝ (gammaW W) * ModularForm.heckeDiagMatrix p := by
  apply Units.ext
  rw [Units.val_mul]
  show (W.alGL : Matrix (Fin 2) (Fin 2) ℝ) =
    ((Matrix.SpecialLinearGroup.mapGL ℝ (gammaW W) : GL (Fin 2) ℝ) : Matrix (Fin 2) (Fin 2) ℝ) *
      (ModularForm.heckeDiagMatrix p : Matrix (Fin 2) (Fin 2) ℝ)
  rw [ModularForm.AtkinLehnerDatum.alGL_coe, mapGL_coe_eq, ModularForm.val_heckeDiagMatrix hp,
    ModularForm.AtkinLehnerDatum.mat, gammaW]
  refine Matrix.ext fun i j => ?_
  fin_cases i <;> fin_cases j <;>
    simp [Matrix.mul_apply, Fin.sum_univ_two, Matrix.map_apply] <;> ring

def pUnit : (ZMod W.R)ˣ where
  val := (p : ZMod W.R)
  inv := ((W.a : ℤ) : ZMod W.R)
  val_inv := by
    have := congrArg (Int.cast : ℤ → ZMod W.R) W.bezout
    push_cast at this
    rw [ZMod.natCast_self, zero_mul, sub_zero] at this
    exact this
  inv_val := by
    have := congrArg (Int.cast : ℤ → ZMod W.R) W.bezout
    push_cast at this
    rw [ZMod.natCast_self, zero_mul, sub_zero] at this
    rw [mul_comm]; exact this

omit [NeZero M] in
@[scoped simp] theorem val_pUnit : (pUnit W : ZMod W.R) = (p : ZMod W.R) := rfl

omit [NeZero M] in
theorem gamma0Units_gammaW : gamma0Units W.R ⟨gammaW W, gammaW_mem W⟩ = pUnit W := by
  ext
  rw [val_gamma0Units, val_pUnit]
  show ((((gammaW W : SL(2, ℤ)) : Matrix (Fin 2) (Fin 2) ℤ) 1 1 : ℤ) : ZMod W.R) = _
  rw [gammaW_apply_11]
  push_cast
  rfl

end AL

section LevelPair

variable {M : ℕ} [NeZero M] {H : Subgroup (ZMod M)ˣ} {p : ℕ} (W : ModularForm.AtkinLehnerDatum M p) {k : ℤ}

def Hlow (H : Subgroup (ZMod M)ˣ) : Subgroup (ZMod W.R)ˣ := H.map (ZMod.unitsMap (R_dvd W))

theorem GammaH_le_GammaH_low : GammaH M H ≤ GammaH W.R (Hlow W H) := by
  intro A hA
  obtain ⟨hA0, hAH⟩ := mem_GammaH_iff.mp hA
  rw [mem_GammaH_iff]
  refine ⟨Gamma0_le_of_dvd (R_dvd W) hA0, ?_⟩
  have := unitsMap_gamma0Units (R_dvd W) ⟨A, hA0⟩
  rw [Hlow, Subgroup.mem_map]
  exact ⟨_, hAH, this⟩

theorem Γ_le_Γ_low : Γ M H ≤ Γ W.R (Hlow W H) := Subgroup.map_mono (GammaH_le_GammaH_low W)

private def _root_.AtkinLiRat.raise : CuspForm (Γ W.R (Hlow W H)) k →ₗ[ℂ] CuspForm (Γ M H) k where
  toFun h := restrictCusp (Γ_le_Γ_low W) h
  map_add' _ _ := DFunLike.coe_injective rfl
  map_smul' _ _ := DFunLike.coe_injective rfl

p2m_export "AtkinLiRat" "raise"
@[scoped simp] theorem coe_raise (h : CuspForm (Γ W.R (Hlow W H)) k) : ⇑(raise W h : CuspForm (Γ M H) k) = ⇑h := rfl

theorem coef_raise (n : ℕ) (h : CuspForm (Γ W.R (Hlow W H)) k) : coef n (raise W h : CuspForm (Γ M H) k) = coef n h :=
  rfl

def lower (φ : CuspForm (Γ M H) k) (hφ : ∀ γ ∈ Γ W.R (Hlow W H), ⇑φ ∣[k] γ = ⇑φ) :
    CuspForm (Γ W.R (Hlow W H)) k where
  toFun := φ
  slash_action_eq' A hA := hφ A hA
  holo' := φ.holo'
  zero_at_cusps' hc := by
    exact CuspFormClass.zero_at_cusps φ
      ((Subgroup.IsArithmetic.isCusp_iff_isCusp_SL2Z (Γ M H)).mpr
        ((Subgroup.IsArithmetic.isCusp_iff_isCusp_SL2Z (Γ W.R (Hlow W H))).mp hc))

@[scoped simp] theorem coe_lower (φ : CuspForm (Γ M H) k) (hφ : ∀ γ ∈ Γ W.R (Hlow W H), ⇑φ ∣[k] γ = ⇑φ) :
    ⇑(lower W φ hφ) = ⇑φ := rfl

theorem raise_lower (φ : CuspForm (Γ M H) k) (hφ : ∀ γ ∈ Γ W.R (Hlow W H), ⇑φ ∣[k] γ = ⇑φ) :
    raise W (lower W φ hφ) = φ :=
  DFunLike.coe_injective rfl

theorem levelLE : LevelLE W.R M (Hlow W H) H p where
  dvd := R_dvd W
  ddvd := ⟨1, by rw [Nat.div_eq_of_eq_mul_left W.R_pos W.hM, mul_one]⟩
  red u hu := Subgroup.mem_map_of_mem _ hu

theorem heckeDiagMatrix_mul_mapGL (hp : p ≠ 0) (γ : SL(2, ℤ)) (hγ : (p : ℤ) ∣ γ 1 0) :
    ModularForm.heckeDiagMatrix p * (Matrix.SpecialLinearGroup.mapGL ℝ γ : GL (Fin 2) ℝ) =
      (Matrix.SpecialLinearGroup.mapGL ℝ (conjLowerMat p γ hγ) : GL (Fin 2) ℝ) * ModularForm.heckeDiagMatrix p := by
  apply Units.ext
  rw [Units.val_mul, Units.val_mul]
  show (ModularForm.heckeDiagMatrix p : Matrix (Fin 2) (Fin 2) ℝ) *
      ((Matrix.SpecialLinearGroup.mapGL ℝ γ : GL (Fin 2) ℝ) : Matrix (Fin 2) (Fin 2) ℝ) =
    ((Matrix.SpecialLinearGroup.mapGL ℝ (conjLowerMat p γ hγ) : GL (Fin 2) ℝ) : Matrix (Fin 2) (Fin 2) ℝ) *
      (ModularForm.heckeDiagMatrix p : Matrix (Fin 2) (Fin 2) ℝ)
  rw [ModularForm.val_heckeDiagMatrix hp, mapGL_coe_eq, mapGL_coe_eq]
  have hc : ((γ 1 0 / (p : ℤ) : ℤ) : ℝ) * (p : ℝ) = ((γ 1 0 : ℤ) : ℝ) := by
    exact_mod_cast Int.ediv_mul_cancel hγ
  refine Matrix.ext fun i j => ?_
  fin_cases i <;> fin_cases j <;>
    simp [Matrix.mul_apply, Fin.sum_univ_two, Matrix.map_apply, conjLowerMat, mul_comm]
  · rw [mul_comm]; exact hc.symm

variable [Fact p.Prime]

scoped instance : NeZero p := ⟨(Fact.out : p.Prime).ne_zero⟩

theorem le_conj_heckeDiagMatrix :
    Γ M H ≤ ConjAct.toConjAct (ModularForm.heckeDiagMatrix p)⁻¹ • Γ W.R (Hlow W H) := by
  have hp : p ≠ 0 := (Fact.out : p.Prime).ne_zero
  rintro x ⟨γ, hγ, rfl⟩
  rw [Subgroup.mem_pointwise_smul_iff_inv_smul_mem, ← ConjAct.toConjAct_inv, inv_inv,
    ConjAct.toConjAct_smul]
  refine ⟨(iotaDeg W.R M (Hlow W H) H p (levelLE W) ⟨γ, hγ⟩ : SL(2, ℤ)), (iotaDeg W.R M (Hlow W H) H p (levelLE W) ⟨γ, hγ⟩).2, ?_⟩
  show (Matrix.SpecialLinearGroup.mapGL ℝ (conjLowerMat p γ ((levelLE W).dvd_entry ⟨γ, hγ⟩)) : GL (Fin 2) ℝ) =
    ModularForm.heckeDiagMatrix p * Matrix.SpecialLinearGroup.mapGL ℝ γ * (ModularForm.heckeDiagMatrix p)⁻¹
  rw [heckeDiagMatrix_mul_mapGL hp γ, mul_inv_cancel_right]

private def _root_.AtkinLiRat.stretch : CuspForm (Γ W.R (Hlow W H)) k →ₗ[ℂ] CuspForm (Γ M H) k where
  toFun h := slashCusp (ModularForm.heckeDiagMatrix p) (le_conj_heckeDiagMatrix W) h
  map_add' f g := DFunLike.coe_injective <| by
    show ⇑(f + g) ∣[k] ModularForm.heckeDiagMatrix p =
      ⇑f ∣[k] ModularForm.heckeDiagMatrix p + ⇑g ∣[k] ModularForm.heckeDiagMatrix p
    rw [CuspForm.coe_add, SlashAction.add_slash]
  map_smul' c f := DFunLike.coe_injective <| by
    show ⇑(c • f) ∣[k] ModularForm.heckeDiagMatrix p = c • (⇑f ∣[k] ModularForm.heckeDiagMatrix p)
    rw [CuspForm.IsGLPos.coe_smul, ModularForm.smul_slash, ModularForm.σ_heckeDiagMatrix]
    rfl

p2m_export "AtkinLiRat" "stretch"
@[scoped simp] theorem coe_stretch (h : CuspForm (Γ W.R (Hlow W H)) k) :
    ⇑(stretch W h : CuspForm (Γ M H) k) = ⇑h ∣[k] ModularForm.heckeDiagMatrix p := rfl

theorem coef_stretch (n : ℕ) (h : CuspForm (Γ W.R (Hlow W H)) k) :
    coef n (stretch W h : CuspForm (Γ M H) k) = (p : ℂ) ^ (k - 1) * (if p ∣ n then coef (n / p) h else 0) :=
  coef_of_coe_eq_slash_heckeDiagMatrix (Θ := stretch W h) (Φ := raise W h) (Fact.out : p.Prime).ne_zero rfl n

theorem alLin_raise (hHp : ∀ u : (ZMod M)ˣ, ZMod.unitsMap (R_dvd W) u = 1 → u ∈ H)
    (h : CuspForm (Γ W.R (Hlow W H)) k) :
    alLin W hHp k (raise W h) = stretch W (CuspForm.diamondLinH k (pUnit W) h) := by
  apply DFunLike.coe_injective
  rw [coe_alLin, coe_raise, coe_stretch, ModularForm.alSlash_def,
    alGL_eq_gammaW_mul W (Fact.out : p.Prime).ne_zero, SlashAction.slash_mul,
    CuspForm.coe_diamondLinH_eq_slash k (CuspForm.stableD W.R (Hlow W H) k) (pUnit W) ⟨gammaW W, gammaW_mem W⟩
      (gamma0Units_gammaW W) h]

omit [Fact p.Prime] in

theorem diamondLinH_raise (e : (ZMod M)ˣ) (h : CuspForm (Γ W.R (Hlow W H)) k) :
    CuspForm.diamondLinH k e (raise W h : CuspForm (Γ M H) k) =
      raise W (CuspForm.diamondLinH k (ZMod.unitsMap (R_dvd W) e) h) := by
  apply DFunLike.coe_injective
  rw [CuspForm.coe_diamondLinH_apply k (CuspForm.stableD M H k) e, coe_raise, coe_raise,
    CuspForm.coe_diamondLinH_eq_slash k (CuspForm.stableD W.R (Hlow W H) k) (ZMod.unitsMap (R_dvd W) e)
      ⟨CuspForm.gammaLift M e, Gamma0_le_of_dvd (R_dvd W) (CuspForm.gammaLift M e).2⟩
      (by rw [← unitsMap_gamma0Units (R_dvd W), CuspForm.gamma0Units_gammaLift]) h]

def traceForm (hHp : ∀ u : (ZMod M)ˣ, ZMod.unitsMap (R_dvd W) u = 1 → u ∈ H) (φ : CuspForm (Γ M H) k) :
    CuspForm (Γ M H) k :=
  alLin W hHp k φ + CuspForm.heckeULinH k p φ

theorem traceForm_slash (hpM : p ∣ M) (hHp : ∀ u : (ZMod M)ˣ, ZMod.unitsMap (R_dvd W) u = 1 → u ∈ H)
    (φ : CuspForm (Γ M H) 2) :
    ∀ γ ∈ Γ W.R (Hlow W H), ⇑(traceForm W hHp φ) ∣[(2 : ℤ)] γ = ⇑(traceForm W hHp φ) := by
  have hp : p.Prime := Fact.out
  rintro _ ⟨g, hg, rfl⟩
  obtain ⟨hg0, hgH⟩ := mem_GammaH_iff.mp hg
  obtain ⟨u, hu, hug⟩ := Subgroup.mem_map.mp hgH
  have hcoe : ⇑(traceForm W hHp φ) = ModularForm.alSlash W 2 ⇑φ + ModularForm.heckeU 2 p ⇑φ := by
    rw [traceForm, CuspForm.coe_add, coe_alLin, CuspForm.coe_heckeULinH_apply 2 (CuspForm.stableU M H 2 hp hpM)]
  rw [hcoe]
  exact ModularForm.alSlash_add_heckeU_slash_eq_self_of_mem_GammaH hp W H hHp
    (fun γ hγ => SlashInvariantFormClass.slash_action_eq φ γ hγ) g hg0 ⟨u, hu, hug⟩

def traceLow (hpM : p ∣ M) (hHp : ∀ u : (ZMod M)ˣ, ZMod.unitsMap (R_dvd W) u = 1 → u ∈ H)
    (φ : CuspForm (Γ M H) 2) : CuspForm (Γ W.R (Hlow W H)) 2 :=
  lower W (traceForm W hHp φ) (traceForm_slash W hpM hHp φ)

theorem raise_traceLow (hpM : p ∣ M) (hHp : ∀ u : (ZMod M)ˣ, ZMod.unitsMap (R_dvd W) u = 1 → u ∈ H)
    (φ : CuspForm (Γ M H) 2) : raise W (traceLow W hpM hHp φ) = traceForm W hHp φ :=
  raise_lower W _ _

end LevelPair

theorem R_eq' {M : ℕ} {p : ℕ} (hp : Nat.Prime p) (W : ModularForm.AtkinLehnerDatum M p) : M / p = W.R :=
  Nat.div_eq_of_eq_mul_right hp.pos W.hM

section D3

variable {M : ℕ} [NeZero M] {H : Subgroup (ZMod M)ˣ} {p : ℕ} [Fact p.Prime] (W : ModularForm.AtkinLehnerDatum M p)

def toZ (a : (⊥ : Subring ℂ)) : ℤ := (Subring.mem_bot.mp a.2).choose

omit [NeZero M] [Fact p.Prime] in
theorem cast_toZ (a : (⊥ : Subring ℂ)) : ((toZ a : ℤ) : ℂ) = (a : ℂ) := (Subring.mem_bot.mp a.2).choose_spec

def IsInt (f : CuspForm (Γ M H) 2) : Prop := ∀ n : ℕ, ∃ a : ℤ, coef n f = (a : ℂ)

omit [NeZero M] [Fact p.Prime] in
theorem IsInt.zero : IsInt (0 : CuspForm (Γ M H) 2) := fun n => ⟨0, by simp⟩

omit [NeZero M] [Fact p.Prime] in
theorem IsInt.add {f g : CuspForm (Γ M H) 2} (hf : IsInt f) (hg : IsInt g) : IsInt (f + g) := fun n => by
  obtain ⟨a, ha⟩ := hf n
  obtain ⟨b, hb⟩ := hg n
  exact ⟨a + b, by rw [map_add, ha, hb]; push_cast; ring⟩

omit [NeZero M] [Fact p.Prime] in
theorem IsInt.smul_bot {f : CuspForm (Γ M H) 2} (hf : IsInt f) (c : (⊥ : Subring ℂ)) : IsInt ((c : ℂ) • f) := fun n => by
  obtain ⟨a, ha⟩ := hf n
  exact ⟨toZ c * a, by rw [map_smul, ha, smul_eq_mul, ← cast_toZ]; push_cast; ring⟩

omit [NeZero M] [Fact p.Prime] in
theorem IsInt.of_mem_bot {f : CuspForm (Γ M H) 2} (hf : ∀ n, coef n f ∈ (⊥ : Subring ℂ)) : IsInt f := fun n => by
  obtain ⟨a, ha⟩ := Subring.mem_bot.mp (hf n)
  exact ⟨a, ha.symm⟩

theorem isInt_of_mem_twoCuspLattice (hHp : ∀ u : (ZMod M)ˣ, ZMod.unitsMap (R_dvd W) u = 1 → u ∈ H)
    {y : CuspForm (Γ M H) 2} (hy : y ∈ CuspForm.twoCuspLattice M H 2 p (⊥ : Subring ℂ))
    {t : CuspForm (Γ M H) 2 →ₗ[ℂ] CuspForm (Γ M H) 2} (ht : t ∈ CuspForm.heckeRingH M H 2) :
    IsInt (t y) ∧ IsInt (alLin W hHp 2 (t y)) := by
  induction hy using Submodule.span_induction with
  | mem f hfS =>
    have h := fun n => ((CuspForm.mem_twoCuspIntegralSet_iff f).mp hfS) t ht W n
    refine ⟨IsInt.of_mem_bot fun n => ?_, IsInt.of_mem_bot fun n => ?_⟩
    · rw [coef_apply]; exact (h n).1
    · rw [coef_apply, coe_alLin]; exact (h n).2
  | zero => rw [map_zero, map_zero]; exact ⟨IsInt.zero, IsInt.zero⟩
  | add f g _ _ hf hg =>
    rw [map_add, map_add]
    exact ⟨hf.1.add hg.1, hf.2.add hg.2⟩
  | smul c f _ hf =>
    rw [Subring.smul_def, map_smul, map_smul]
    exact ⟨hf.1.smul_bot c, hf.2.smul_bot c⟩

theorem exists_diamondLinH_alLin_eq (hHp : ∀ u : (ZMod M)ˣ, ZMod.unitsMap (R_dvd W) u = 1 → u ∈ H) (e : (ZMod M)ˣ) :
    ∃ e' : (ZMod M)ˣ, ∀ f : CuspForm (Γ M H) 2,
      CuspForm.diamondLinH 2 e (alLin W hHp 2 f) = alLin W hHp 2 (CuspForm.diamondLinH 2 e' f) := by
  obtain ⟨δ, hδ, hW, -⟩ := exists_alGL_mul_eq W (CuspForm.gammaLift M e).2
  refine ⟨gamma0Units M ⟨δ, hδ⟩, fun f => ?_⟩
  have hD := CuspForm.stableD M H 2
  apply DFunLike.coe_injective
  rw [CuspForm.coe_diamondLinH_eq_slash 2 hD e (CuspForm.gammaLift M e) (CuspForm.gamma0Units_gammaLift e),
    coe_alLin, coe_alLin, ModularForm.alSlash_def, ModularForm.alSlash_def, ← SlashAction.slash_mul, hW,
    SlashAction.slash_mul, CuspForm.coe_diamondLinH_eq_slash 2 hD (gamma0Units M ⟨δ, hδ⟩) ⟨δ, hδ⟩ rfl f]

theorem isInt_diamond_traceLow (hpM : p ∣ M) (hHp : ∀ u : (ZMod M)ˣ, ZMod.unitsMap (R_dvd W) u = 1 → u ∈ H)
    {y : CuspForm (Γ M H) 2} (hy : y ∈ CuspForm.twoCuspLattice M H 2 p (⊥ : Subring ℂ)) (m : ℕ) :
    ∃ a : ℤ, coef m (CuspForm.diamondLinH 2 (pUnit W) (traceLow W hpM hHp y)) = (a : ℂ) := by
  have hp : p.Prime := Fact.out
  set h := traceLow W hpM hHp y with hh

  obtain ⟨e, he⟩ := ZMod.unitsMap_surjective (R_dvd W) (pUnit W)⁻¹
  have htrans : CuspForm.diamondLinH 2 e (raise W (CuspForm.diamondLinH 2 (pUnit W) h) : CuspForm (Γ M H) 2) =
      raise W h := by
    rw [diamondLinH_raise W e, he, diamondLinH_inv_apply]
  have hraise : (raise W (CuspForm.diamondLinH 2 (pUnit W) h) : CuspForm (Γ M H) 2) =
      CuspForm.diamondLinH 2 e⁻¹ (raise W h) := by
    rw [← htrans, diamondLinH_inv_apply]

  have hG : raise W h = alLin W hHp 2 y + CuspForm.heckeULinH 2 p y := raise_traceLow W hpM hHp y
  obtain ⟨e', he'⟩ := exists_diamondLinH_alLin_eq W hHp e⁻¹
  rw [← coef_raise W m, hraise, hG, map_add, he']

  have hdia : ∀ u : (ZMod M)ˣ, (CuspForm.diamondLinH 2 u : CuspForm (Γ M H) 2 →ₗ[ℂ] _) ∈ CuspForm.heckeRingH M H 2 :=
    fun u => CuspForm.heckeGenH_mem_heckeRingH ∅ 2 (Gen.dia u)
  have hU : (CuspForm.heckeULinH 2 p : CuspForm (Γ M H) 2 →ₗ[ℂ] _) ∈ CuspForm.heckeRingH M H 2 :=
    CuspForm.heckeGenH_mem_heckeRingH ∅ 2 (Gen.U p hp hpM)
  have h1 : IsInt (alLin W hHp 2 (CuspForm.diamondLinH 2 e' y)) := (isInt_of_mem_twoCuspLattice W hHp hy (hdia e')).2
  have h2 : IsInt (CuspForm.diamondLinH 2 e⁻¹ (CuspForm.heckeULinH 2 p y)) := by
    have := (isInt_of_mem_twoCuspLattice W hHp hy (Subring.mul_mem _ (hdia e⁻¹) hU)).1
    exact this
  exact (h1.add h2) m

theorem d3 (hpM : p ∣ M)
    (hHp : ∀ u : (ZMod M)ˣ, ZMod.unitsMap (Nat.div_dvd_of_dvd hpM) u = 1 → u ∈ H)
    (d : (ZMod M)ˣ) (hd : (ZMod.unitsMap (Nat.div_dvd_of_dvd hpM) d : ZMod (M / p)) = (p : ZMod (M / p)))
    (y : ↥(CuspForm.twoCuspLattice M H 2 p (⊥ : Subring ℂ))) (n : ℕ) :
    ∃ m : ℤ, ModularFormClass.qCoeff
        (ModularForm.alSlash W 2 (⇑(CuspForm.heckeULinH 2 p (y : CuspForm (Γ M H) 2)))) n +
      ModularFormClass.qCoeff (⇑(CuspForm.diamondLinH 2 d (y : CuspForm (Γ M H) 2))) n = (p : ℂ) * m := by
  have hp : p.Prime := Fact.out
  have hHpW : ∀ u : (ZMod M)ˣ, ZMod.unitsMap (R_dvd W) u = 1 → u ∈ H :=
    hHp_transfer (Nat.div_dvd_of_dvd hpM) (R_dvd W) (R_eq' hp W) hHp
  set f : CuspForm (Γ M H) 2 := (y : CuspForm (Γ M H) 2) with hf
  set h := traceLow W hpM hHpW f with hh

  have hdu : CuspForm.diamondLinH 2 d f = alLin W hHpW 2 (alLin W hHpW 2 f) := by
    apply DFunLike.coe_injective
    rw [coe_alLin, coe_alLin, CuspForm.alSlash_alSlash_eq_pow_smul_diamondLinH M p hpM H hHp W 2 d hd f]
    simp

  have hkey : alLin W hHpW 2 (CuspForm.heckeULinH 2 p f) + CuspForm.diamondLinH 2 d f =
      stretch W (CuspForm.diamondLinH 2 (pUnit W) h) := by
    rw [← alLin_raise W hHpW h, raise_traceLow W hpM hHpW f]
    unfold traceForm
    rw [map_add, hdu, add_comm]

  have hcoef := congrArg (coef n) hkey
  rw [map_add, coef_stretch] at hcoef
  rw [← coe_alLin W hHpW, ← coef_apply, ← coef_apply, hcoef]
  split_ifs with hpn
  · obtain ⟨a, ha⟩ := isInt_diamond_traceLow W hpM hHpW y.2 (n / p)
    refine ⟨a, ?_⟩
    rw [ha]
    norm_num
  · exact ⟨0, by simp⟩

end D3

end AtkinLiRat
p2m_reactivate "P2MW.S_CuspForm_exists_qCoeff_alSlash_heckeULinH_add_qCoeff_diamondLinH_eq_mul_of_mem_twoCuspLattice.AtkinLiRat"

end
p2m_reactivate "P2MW.S_CuspForm_exists_qCoeff_alSlash_heckeULinH_add_qCoeff_diamondLinH_eq_mul_of_mem_twoCuspLattice.AtkinLiRat"

theorem solution
    (p : ℕ) [Fact p.Prime] (M : ℕ) [NeZero M] (hpM : p ∣ M) (hpM2 : ¬ p ^ 2 ∣ M)
    (H : Subgroup (ZMod M)ˣ)
    (hHp : ∀ u : (ZMod M)ˣ, ZMod.unitsMap (Nat.div_dvd_of_dvd hpM) u = 1 → u ∈ H)
    (W : ModularForm.AtkinLehnerDatum M p)
    (d : (ZMod M)ˣ) (hd : (ZMod.unitsMap (Nat.div_dvd_of_dvd hpM) d : ZMod (M / p)) = (p : ZMod (M / p)))
    (y : ↥(CuspForm.twoCuspLattice M H 2 p (⊥ : Subring ℂ))) (n : ℕ) :
    ∃ m : ℤ, ModularFormClass.qCoeff
        (ModularForm.alSlash W 2 (⇑(CuspForm.heckeULinH 2 p (y : CuspForm (CohCarrier.GammaH M H) 2)))) n +
      ModularFormClass.qCoeff (⇑(CuspForm.diamondLinH 2 d (y : CuspForm (CohCarrier.GammaH M H) 2))) n = (p : ℂ) * m :=
  AtkinLiRat.d3 W hpM hHp d hd y n
