module
public import Mathlib
public import Definitions.Def_ModularCurve_XHDRModelAtP
public import Definitions.Def_ModularCurve_ModularUnit
public import Definitions.Def_GaloisRep_RatLocalizedAtResidue
public import Theorems.Thm_ModularCurve_XHDRLevel_algEquiv_eq_refl_of_forall_coe_eq_gammaH_infSubgroup
public import Theorems.Thm_ModularCurve_algEquiv_eq_refl_of_forall_coe_eq_infSubgroup
public import Theorems.Thm_ModularCurve_exists_algEquiv_laurentBaseChange_cover
public import Theorems.Thm_AlgebraicCurve_TwoChartIntegralModel_isFractionRing_chartAlg
public import Theorems.Thm_GaloisRep_isDiscreteValuationRing_ratLocalizedAt
public import Theorems.Thm_GaloisRep_ratLocalizedAt_maximalIdeal_eq_span_natCast
public import Theorems.Thm_GaloisRep_isFractionRing_ratLocalizedAt
public import Theorems.Thm_ModularCurve_transcendental_of_coe_eq_coeffEmb_jq
public import Theorems.Thm_ModularCurve_finiteDimensional_and_finrank_adjoin_jqModC_qExpFunctionFieldC_le_index
public import Theorems.Thm_AlgebraicCurve_TwoChartIntegralModel_mem_minimalPrimes_span_iff_of_valuationSubring_pair
public import Theorems.Thm_ModularCurve_XHDRLevel_exists_valuationSubring_pair_gammaH
public import P2M.Sol.S_ModularCurve_card_quotient_gamma0_eq_index
public import P2M.Sol.S_ModularCurve_exists_ratCast_qExpansion_comp_smul_of_mem_Gamma0_of_dvd
public import P2M.Sol.S_ValuationSubring_aeval_mem_and_inv_mem_of_forall_mem_iff_of_mul_single_eq_ofPowerSeries
public import P2M.Sol.S_ValuationSubring_exists_ringHom_laurentSeries_residueField_of_forall_mem_iff_exists_powerSeries
public import Theorems.Thm_AlgebraicCurve_Place_adicValuation_isRankOneDiscrete
public import Theorems.Thm_AlgebraicCurve_Place_adicValuation_isTrivialOn
public import Theorems.Thm_AlgebraicCurve_Place_adicValuation_valuationSubring
public import Theorems.Thm_AlgebraicCurve_Place_exists_ord_pos
public import Theorems.Thm_AlgebraicCurve_Place_isEquiv_adicValuation_of_valuationSubring_eq
public import Theorems.Thm_AlgebraicCurve_Place_mem_of_ord_nonneg
public import Theorems.Thm_AlgebraicCurve_Place_ord_algebraMap
public import Theorems.Thm_AlgebraicCurve_Place_ord_eq_zero_iff_adicValuation_eq_one
public import Theorems.Thm_AlgebraicCurve_Place_ord_ofHeightOneSpectrum_ne_zero_iff
public import Theorems.Thm_AlgebraicCurve_RationalFunctionField_deg_ofHeightOneSpectrum
public import Theorems.Thm_AlgebraicCurve_RationalFunctionField_degree_eq_zero_of_forall_eq_ord
public import Theorems.Thm_AlgebraicCurve_RationalFunctionField_exists_forall_ne_ofHeightOneSpectrum
public import Theorems.Thm_AlgebraicCurve_RationalFunctionField_finite_setOf_ord_ne_zero
public import Theorems.Thm_AlgebraicCurve_RationalFunctionField_ord_eq_neg_intDegree_of_forall_ne_ofHeightOneSpectrum
public import Theorems.Thm_AlgebraicCurve_RationalFunctionField_ord_ofHeightOneSpectrum_of_span
public import Theorems.Thm_AlgebraicCurve_TwoChartIntegralModel_valuationSubring_eq_of_isPrime_span_of_forall_aeval_mem
public import Theorems.Thm_AlgebraicCurve_fundamentalIdentityAlong
public import Theorems.Thm_AlgebraicCurve_hasPrincipalDivisors_of_transcendental
public import Theorems.Thm_AlgebraicCurve_normFormulaAlong
public import Theorems.Thm_AlgebraicCurve_separableAlong_of_charZero
public import Theorems.Thm_CohCarrier_index_gammaH_eq_index_gamma0_mul_index
public import Theorems.Thm_ModularCurve_XHDRLevel_comap_atkinLehner_valuationSubring_gauss_gammaH
public import Theorems.Thm_ModularCurve_dedekindPsi_le_finrank_adjoin_qExpFunctionFieldC_gamma0
public import Theorems.Thm_ModularCurve_dedekindPsi_mul_prime
public import Theorems.Thm_ModularCurve_exists_isIntegralQExp_smul_atkinLehnerSlash_of_even
public import Theorems.Thm_ModularCurve_exists_ratAlgEquiv_atkinLehner_gammaH_qExpand_diamondAutHBar
public import Theorems.Thm_ModularCurve_finiteType_chartAlgFin_and_chartAlgInf_twoChartIntegralModel_qExpFunctionFieldC
public import Theorems.Thm_ModularCurve_isIntegral_pullback_toBase_twoChartIntegralModel_qExpFunctionFieldC_of_charP
public import Theorems.Thm_ModularCurve_le_dedekindPsi
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_ModularCurve_XHDRLevel_coe_theta_eq_of_forall_coe_iota0_of_qExpand
attribute [-instance] ModularCurve.PhiGen.instNeZeroPhiGenCosetA ModularCurve.instIsDomainTensorProduct AlgebraicClosure.Rat.isGalois AlgebraicCurve.Place.instIsPrimeCenter AlgebraicCurve.Place.instIsFractionRingIntegralClosureAt AlgebraicCurve.Place.instIsTorsionFreeSubtypeMemValuationSubringToValuationSubringIntegralClosureAt AlgebraicCurve.Place.instIsDedekindDomainIntegralClosureAt AlgebraicCurve.Place.instFiniteSubtypeMemValuationSubringToValuationSubringIntegralClosureAt AlgebraicCurve.IsCurveOver.instNontrivialKaehler AlgebraicCurve.IsCurveOver.instFreeKaehler AlgebraicCurve.IsCurveOver.toHasPrincipalDivisors AlgebraicCurve.IsCurveOver.instFiniteResidue AlgebraicCurve.Place.instIsRankOneDiscreteWithZeroMultiplicativeIntAdicValuation AlgebraicCurve.Place.instIsTrivialOnWithZeroMultiplicativeIntAdicValuation AlgebraicCurve.CurveModel.algebraAdjoin AlgebraicCurve.CurveModel.isDedekindDomain_chartRing AlgebraicCurve.CurveModel.isIntegralClosure AlgebraicCurve.CurveModel.finite_chartRing AlgebraicCurve.CurveModel.centre_isPrime AlgebraicCurve.CurveModel.isFractionRing_chartRing AlgebraicCurve.CurveModel.finiteType_chartRing AlgebraicCurve.CurveModel.isNoetherianRing_chartRing AlgebraicCurve.CurveModel.isScalarTower_base_adjoin AlgebraicCurve.CurveModel.isScalarTower_adjoin ModularCurve.instFiniteProjectiveLine ModularCurve.unimodularRowSetoid
attribute [-simp] ModularCurve.coe_jqNGen ModularCurve.evalAtJqN_X ModularCurve.qTwistFun_coeff ModularCurve.swapBivar_C_X ModularCurve.PhiGen.cosetA_succ ModularCurve.qTwist_coeff ModularCurve.PhiGen.cosetB_zero ModularCurve.PhiGen.cosetA_zero ModularCurve.qTwist_single ModularCurve.swapBivar_X ModularCurve.aeval_toRingHom_X ModularCurve.PhiGen.cosetB_succ ModularCurve.coe_uniformizerMod ModularCurve.qSeriesBar_jModElt ModularCurve.qInftyPlaceMod_toValuationSubring ModularCurve.qInftyPlaceBar_toValuationSubring ModularCurve.qSeriesBar_zero ModularCurve.qSeriesBar_add ModularCurve.cuspInftyFull_toValuationSubring ModularCurve.qInftyPlaceRat_toValuationSubring ModularCurve.qSeriesBar_mul ModularCurve.qSeriesBar_div ModularCurve.qSeriesBar_eq_zero_iff ModularCurve.coe_uniformizerBar ModularCurve.qSeriesBar_pow ModularCurve.cuspInfty_toValuationSubring ModularCurve.qSeriesBar_one ModularCurve.qSeriesBar_inv ModularCurve.qSeriesBar_sub ModularCurve.qSeriesBar_neg ModularCurve.coe_baseChangeEquiv_apply ModularCurve.baseChangeHom_tmul ModularCurve.coe_cuspidalDivisor₀ AlgebraicCurve.Place.placeOfPrime_toValuationSubring AlgebraicCurve.Place.mem_fiberOver AlgebraicCurve.Place.fiberEquiv_symm_apply AlgebraicCurve.Place.fiberEquiv_apply AlgebraicCurve.Place.centerHeightOneSpectrum_asIdeal AlgebraicCurve.IsFrobeniusEndo.frobNormRingHom_apply ModularCurve.frobeniusPushforwardGeomLevelPic0_mk
attribute [-simp] ModularCurve.coe_frobeniusGeomLevelEquiv_apply ModularCurve.coe_frobeniusPushforwardGeomLevelDegZero ModularCurve.heckeFibreGeomLevelPic0OfIsCurveOver_mk ModularCurve.frobeniusGeomLevel_apply_coe ModularCurve.frobeniusPullbackGeomLevelPic0OfIsCurveOver_mk ModularCurve.coe_heckeFibreGeomLevelDegZero ModularCurve.coe_frobeniusPullbackGeomLevelDegZero ModularCurve.frobeniusPullbackGeomLevelPic0_mk ModularCurve.frobeniusPullbackGeomLevel_single ModularCurve.heckeFibreGeomLevelPic0_mk ModularCurve.frobeniusPushforwardGeomLevelPic0OfIsCurveOver_mk ModularCurve.frobeniusPushforwardGeomLevel_single ModularCurve.qExpandAlgC_apply AlgebraicCurve.Place.congrEquiv_symm_apply AlgebraicCurve.RationalFunctionField.heightOneSpectrumOfIrreducible_asIdeal AlgebraicCurve.Place.congrRingEquiv_toValuationSubring AlgebraicCurve.Place.congrEquiv_apply AlgebraicCurve.Place.coe_comapSymmRingEquiv_apply AlgebraicCurve.RationalFunctionField.deg_placeOfPoint AlgebraicCurve.coe_frobeniusPushforwardDegZero AlgebraicCurve.IsFrobeniusEndo.coe_frobeniusPullbackDegZero ModularCurve.reduceModBivar_C_X ModularCurve.laurentMap_coeff ModularCurve.reduceModBivar_X ModularCurve.laurentMap_single ModularCurve.evalAtJInt_X ModularCurve.evalAtJMod_X ModularCurve.jqNMod_one ModularCurve.aeval_heckeGen ModularCurve.coe_mTorsionGaloisRep_apply ModularCurve.eisensteinSystem_of_dvd ModularCurve.eisensteinSystem_of_not_dvd WeierstrassCurve.reducePoint_zero WeierstrassCurve.Affine.Point.galoisRep_apply AlgebraicCurve.CurveModel.coe_primeEquivChartPlaces AlgebraicCurve.ConstantReduction.toRegularProlongation_residue AlgebraicCurve.RegularProlongation.mk.sizeOf_spec AlgebraicCurve.ConstantReduction.toRegularProlongation_integers AlgebraicCurve.RegularProlongation.mk.injEq AlgebraicCurve.ConstantReduction.mk.injEq
attribute [-simp] AlgebraicCurve.ConstantReduction.mk.sizeOf_spec AlgebraicCurve.ConstantReduction.divMap_apply AlgebraicCurve.ConstantReduction.coe_degZeroMap CohCarrier.frickeH1L_apply CohCarrier.frickeMat_apply_10 CohCarrier.frickeEquiv_symm_apply CohCarrier.frickeMat_apply_01 CohCarrier.coe_frickeHom CohCarrier.frickeMat_apply_00 CohCarrier.frickeMat_apply_11 CohCarrier.frickeEquiv_apply CohCarrier.frickeH1_apply ModularCurve.ProjectiveLine.map_mk

set_option autoImplicit false

p2m_open "CategoryTheory CategoryTheory.Limits AlgebraicGeometry AlgebraicCurve ModularCurve P2MW.S_ModularCurve_XHDRLevel_coe_theta_eq_of_forall_coe_iota0_of_qExpand.ModularCurve ModularCurve.XHDRLevel P2MW.S_ModularCurve_XHDRLevel_coe_theta_eq_of_forall_coe_iota0_of_qExpand.ModularCurve.XHDRLevel"
open scoped MatrixGroups TensorProduct

set_option maxHeartbeats 6400000
set_option synthInstance.maxHeartbeats 1600000

noncomputable section

namespace ModularCurve
p2m_export "ModularCurve" "infSubgroup qExpFunctionFieldC qExpand jq coeffEmb coeffEmb_coeff jqModC XHDRLevel.algEquiv_eq_refl_of_forall_coe_eq_gammaH_infSubgroup transcendental_of_coe_eq_coeffEmb_jq finiteDimensional_and_finrank_adjoin_jqModC_qExpFunctionFieldC_le_index XHDRLevel.exists_valuationSubring_pair_gammaH"
namespace XHDRLevel
p2m_export "ModularCurve.XHDRLevel" "R jAt coe_jAt chartAlgFin ΓN ΓM algEquiv_eq_refl_of_forall_coe_eq_gammaH_infSubgroup exists_valuationSubring_pair_gammaH"
namespace KerMinH
p2m_open "ModularCurve.XHDRLevel ModularCurve"

variable (p : ℕ) [Fact p.Prime]

scoped instance instDVR_R : IsDiscreteValuationRing ↥(GaloisRep.ratLocalizedAt p) := GaloisRep.isDiscreteValuationRing_ratLocalizedAt p Fact.out

scoped instance instIsFractionRing_R : IsFractionRing ↥(GaloisRep.ratLocalizedAt p) ℚ := GaloisRep.isFractionRing_ratLocalizedAt p

theorem ringHom_ext_R {S : Type*} [Semiring S] (f g : ↥(GaloisRep.ratLocalizedAt p) →+* S) : f = g := by
  haveI := GaloisRep.isLocalization_ratLocalizedAt (p := p) Fact.out
  exact IsLocalization.ringHom_ext (Ideal.span {(p : ℤ)}).primeCompl (RingHom.ext_int _ _)

theorem isScalarTower_R (Γ : Subgroup SL(2, ℤ)) (inst : Algebra ℚ ↥(qExpFunctionFieldC ℚ Γ)) :
    @IsScalarTower ↥(GaloisRep.ratLocalizedAt p) ℚ ↥(qExpFunctionFieldC ℚ Γ) _ (@Algebra.toSMul _ _ _ _ inst) _ :=
  @IsScalarTower.of_algebraMap_eq ↥(GaloisRep.ratLocalizedAt p) ℚ ↥(qExpFunctionFieldC ℚ Γ) _ _ _ _ inst _ fun a =>
    RingHom.congr_fun (ringHom_ext_R p (algebraMap ↥(GaloisRep.ratLocalizedAt p) ↥(qExpFunctionFieldC ℚ Γ))
      ((@algebraMap ℚ ↥(qExpFunctionFieldC ℚ Γ) _ _ inst).comp (algebraMap ↥(GaloisRep.ratLocalizedAt p) ℚ))) a

scoped instance instIsScalarTower (Γ : Subgroup SL(2, ℤ)) : IsScalarTower ↥(GaloisRep.ratLocalizedAt p) ℚ ↥(qExpFunctionFieldC ℚ Γ) :=
  isScalarTower_R p Γ inferInstance

theorem finiteDimensional_adjoin_jAt (Γ : Subgroup SL(2, ℤ)) [Γ.FiniteIndex] (hT : ModularGroup.T ∈ Γ)
    (hj : jqModC ℚ ∈ qExpFunctionFieldC ℚ (⊤ : Subgroup SL(2, ℤ))) :
    FiniteDimensional ↥(IntermediateField.adjoin ℚ ({jAt Γ hj} : Set ↥(qExpFunctionFieldC ℚ Γ))) ↥(qExpFunctionFieldC ℚ Γ) := by

  have h := (ModularCurve.finiteDimensional_and_finrank_adjoin_jqModC_qExpFunctionFieldC_le_index ℚ Γ hT Γ le_rfl
    (fun γ hγ => Or.inl hγ) (jAt Γ hj) (coe_jAt Γ hj)).1
  convert h <;> exact Subsingleton.elim _ _

end ModularCurve.XHDRLevel.KerMinH
p2m_reactivate "P2MW.S_ModularCurve_XHDRLevel_coe_theta_eq_of_forall_coe_iota0_of_qExpand.ModularCurve P2MW.S_ModularCurve_XHDRLevel_coe_theta_eq_of_forall_coe_iota0_of_qExpand.ModularCurve.XHDRLevel P2MW.S_ModularCurve_XHDRLevel_coe_theta_eq_of_forall_coe_iota0_of_qExpand.ModularCurve.XHDRLevel.KerMinH"
p2m_reactivate "P2MW.S_ModularCurve_XHDRLevel_coe_theta_eq_of_forall_coe_iota0_of_qExpand.ModularCurve P2MW.S_ModularCurve_XHDRLevel_coe_theta_eq_of_forall_coe_iota0_of_qExpand.ModularCurve.XHDRLevel"
p2m_reactivate "P2MW.S_ModularCurve_XHDRLevel_coe_theta_eq_of_forall_coe_iota0_of_qExpand.ModularCurve"

namespace HDictS1

p2m_open "ModularCurve P2MW.S_ModularCurve_XHDRLevel_coe_theta_eq_of_forall_coe_iota0_of_qExpand.ModularCurve ModularCurve.XHDRLevel P2MW.S_ModularCurve_XHDRLevel_coe_theta_eq_of_forall_coe_iota0_of_qExpand.ModularCurve.XHDRLevel"

variable (p M : ℕ) [Fact p.Prime] [NeZero M] (H : Subgroup (ZMod M)ˣ)

theorem gamma1_le_gammaH : CongruenceSubgroup.Gamma1 M ≤ CohCarrier.GammaH M H := by
  intro A hA
  rw [CongruenceSubgroup.Gamma1_mem] at hA
  obtain ⟨h00, h11, h10⟩ := hA
  have hA0 : A ∈ CongruenceSubgroup.Gamma0 M := CongruenceSubgroup.Gamma0_mem.mpr h10
  refine CohCarrier.mem_GammaH_iff.mpr ⟨hA0, ?_⟩
  have : CohCarrier.gamma0Units M ⟨A, hA0⟩ = 1 := by
    apply Units.ext
    rw [CohCarrier.val_gamma0Units, Units.val_one]
    exact h11
  rw [this]; exact one_mem _

scoped instance finiteIndex_gammaH : (CohCarrier.GammaH M H).FiniteIndex :=
  Subgroup.finiteIndex_of_le (gamma1_le_gammaH M H)

theorem T_mem_gammaH : ModularGroup.T ∈ CohCarrier.GammaH M H := by
  apply gamma1_le_gammaH
  rw [CongruenceSubgroup.Gamma1_mem]
  simp

end HDictS1
p2m_reactivate "P2MW.S_ModularCurve_XHDRLevel_coe_theta_eq_of_forall_coe_iota0_of_qExpand.ModularCurve P2MW.S_ModularCurve_XHDRLevel_coe_theta_eq_of_forall_coe_iota0_of_qExpand.ModularCurve.XHDRLevel P2MW.S_ModularCurve_XHDRLevel_coe_theta_eq_of_forall_coe_iota0_of_qExpand.ModularCurve.XHDRLevel.KerMinH P2MW.S_ModularCurve_XHDRLevel_coe_theta_eq_of_forall_coe_iota0_of_qExpand.HDictS1"

namespace RigTheta

p2m_open "ModularCurve P2MW.S_ModularCurve_XHDRLevel_coe_theta_eq_of_forall_coe_iota0_of_qExpand.ModularCurve ModularCurve.XHDRLevel P2MW.S_ModularCurve_XHDRLevel_coe_theta_eq_of_forall_coe_iota0_of_qExpand.ModularCurve.XHDRLevel"

theorem commutes_rat {F : Type*} [Field F] [CharZero F] [Algebra ℚ F] (g : F →+* F) (r : ℚ) :
    g (algebraMap ℚ F r) = algebraMap ℚ F r := by
  rw [show algebraMap ℚ F = (Rat.castHom F : ℚ →+* F) from Subsingleton.elim _ _]
  exact map_ratCast g r

end RigTheta
p2m_reactivate "P2MW.S_ModularCurve_XHDRLevel_coe_theta_eq_of_forall_coe_iota0_of_qExpand.ModularCurve P2MW.S_ModularCurve_XHDRLevel_coe_theta_eq_of_forall_coe_iota0_of_qExpand.ModularCurve.XHDRLevel P2MW.S_ModularCurve_XHDRLevel_coe_theta_eq_of_forall_coe_iota0_of_qExpand.ModularCurve.XHDRLevel.KerMinH P2MW.S_ModularCurve_XHDRLevel_coe_theta_eq_of_forall_coe_iota0_of_qExpand.HDictS1"

open _root_.ModularCurve.XHDRLevel _root_.P2MW.S_ModularCurve_XHDRLevel_coe_theta_eq_of_forall_coe_iota0_of_qExpand.ModularCurve.XHDRLevel in
theorem solution
    (p M : ℕ) [Fact p.Prime] [NeZero M] (H : Subgroup (ZMod M)ˣ) (hpM : p ∣ M) (hpM2 : ¬ p ^ 2 ∣ M)
    (hHp : ∀ u : (ZMod M)ˣ, ZMod.unitsMap (Nat.div_dvd_of_dvd hpM) u = 1 → u ∈ H)
    (hj : jqModC ℚ ∈ qExpFunctionFieldC ℚ (⊤ : Subgroup SL(2, ℤ)))
    (iota0 : ↥(chartAlgFin p (ΓN p M H hpM) hj) →ₐ[R p] ↥(chartAlgFin p (ΓM M H) hj))
    (iota0_spec : ∀ b, (((iota0 b : ↥(chartAlgFin p (ΓM M H) hj)) : ↥(qExpFunctionFieldC ℚ (ΓM M H))) : LaurentSeries ℚ) = ((b : ↥(qExpFunctionFieldC ℚ (ΓN p M H hpM))) : LaurentSeries ℚ))
    (theta : ↥(chartAlgFin p (ΓM M H) hj) ≃ₐ[R p] ↥(chartAlgFin p (ΓM M H) hj))
    (htheta : ∀ b : ↥(chartAlgFin p (ΓN p M H hpM) hj),
      (((theta (iota0 b) : ↥(chartAlgFin p (ΓM M H) hj)) : ↥(qExpFunctionFieldC ℚ (ΓM M H))) : LaurentSeries ℚ) = qExpand ℚ p ((b : ↥(qExpFunctionFieldC ℚ (ΓN p M H hpM))) : LaurentSeries ℚ))
    (σ : ↥(qExpFunctionFieldC ℚ (ΓM M H)) ≃ₐ[ℚ] ↥(qExpFunctionFieldC ℚ (ΓM M H)))
    (hσ : haveI : NeZero p := ⟨(Fact.out : p.Prime).ne_zero⟩
      ∀ (f : ↥(qExpFunctionFieldC ℚ (ΓM M H))) (u : ↥(qExpFunctionFieldC ℚ (ΓN p M H hpM))), (f : LaurentSeries ℚ) = (u : LaurentSeries ℚ) →
        ((σ f : ↥(qExpFunctionFieldC ℚ (ΓM M H))) : LaurentSeries ℚ) = qExpand ℚ p (u : LaurentSeries ℚ)) :
    ∀ b : ↥(chartAlgFin p (ΓM M H) hj), ((theta b : ↥(chartAlgFin p (ΓM M H) hj)) : ↥(qExpFunctionFieldC ℚ (ΓM M H))) = σ ((b : ↥(chartAlgFin p (ΓM M H) hj)) : ↥(qExpFunctionFieldC ℚ (ΓM M H))) := by
  classical
  haveI : NeZero p := ⟨(Fact.out : p.Prime).ne_zero⟩
  haveI : NeZero (M / p) := ⟨(Nat.div_pos (Nat.le_of_dvd (Nat.pos_of_ne_zero (NeZero.ne M)) hpM) (Fact.out : p.Prime).pos).ne'⟩
  let F : Type := ↥(qExpFunctionFieldC ℚ (ΓM M H))
  let FN : Type := ↥(qExpFunctionFieldC ℚ (ΓN p M H hpM))
  let O : Type := ↥(chartAlgFin p (ΓM M H) hj)
  let ON : Type := ↥(chartAlgFin p (ΓN p M H hpM) hj)

  haveI : (CohCarrier.GammaH M H).FiniteIndex := HDictS1.finiteIndex_gammaH M H
  haveI : (CohCarrier.GammaH (M / p) (infSubgroup p M H hpM)).FiniteIndex := HDictS1.finiteIndex_gammaH (M / p) _
  haveI := ModularCurve.XHDRLevel.KerMinH.instIsScalarTower p (ΓM M H)
  haveI := ModularCurve.XHDRLevel.KerMinH.instIsScalarTower p (ΓN p M H hpM)
  haveI hFDM := ModularCurve.XHDRLevel.KerMinH.finiteDimensional_adjoin_jAt (ΓM M H) (HDictS1.T_mem_gammaH M H) hj
  haveI hFDN := ModularCurve.XHDRLevel.KerMinH.finiteDimensional_adjoin_jAt (ΓN p M H hpM) (HDictS1.T_mem_gammaH (M / p) _) hj
  haveI : Algebra.IsAlgebraic ↥(IntermediateField.adjoin ℚ ({jAt (ΓM M H) hj} : Set F)) F := Algebra.IsAlgebraic.of_finite _ _
  haveI : Algebra.IsAlgebraic ↥(IntermediateField.adjoin ℚ ({jAt (ΓN p M H hpM) hj} : Set FN)) FN := Algebra.IsAlgebraic.of_finite _ _
  haveI hfracM : IsFractionRing O F := AlgebraicCurve.TwoChartIntegralModel.isFractionRing_chartAlg (R p) ℚ F ({jAt (ΓM M H) hj} : Set F)
  haveI hfracN : IsFractionRing ON FN := AlgebraicCurve.TwoChartIntegralModel.isFractionRing_chartAlg (R p) ℚ FN ({jAt (ΓN p M H hpM) hj} : Set FN)

  let g : O →+* F := (algebraMap O F).comp theta.toRingEquiv.toRingHom
  let g' : O →+* F := (algebraMap O F).comp theta.symm.toRingEquiv.toRingHom
  have hg : Function.Injective g := (IsFractionRing.injective O F).comp theta.injective
  have hg' : Function.Injective g' := (IsFractionRing.injective O F).comp theta.symm.injective
  let θF : F →+* F := IsFractionRing.lift hg
  let θF' : F →+* F := IsFractionRing.lift hg'
  have hθF : ∀ b : O, θF (b : F) = ((theta b : O) : F) := fun b => IsFractionRing.lift_algebraMap hg b
  have hθF' : ∀ b : O, θF' (b : F) = ((theta.symm b : O) : F) := fun b => IsFractionRing.lift_algebraMap hg' b
  have h1 : θF.comp θF' = RingHom.id F := by
    apply IsLocalization.ringHom_ext (nonZeroDivisors O)
    refine RingHom.ext fun b => ?_
    show θF (θF' (b : F)) = (b : F)
    rw [hθF', hθF, AlgEquiv.apply_symm_apply]
  have h2 : θF'.comp θF = RingHom.id F := by
    apply IsLocalization.ringHom_ext (nonZeroDivisors O)
    refine RingHom.ext fun b => ?_
    show θF' (θF (b : F)) = (b : F)
    rw [hθF, hθF', AlgEquiv.symm_apply_apply]
  let θE : F ≃ₐ[ℚ] F :=
    { (RingEquiv.ofRingHom θF θF' h1 h2 : F ≃+* F) with
      commutes' := fun r => RigTheta.commutes_rat θF r }
  have hθE : ∀ f : F, θE f = θF f := fun f => rfl

  let τ : F ≃ₐ[ℚ] F := θE.trans σ.symm
  have hτ : ∀ (f : F) (u : FN), (f : LaurentSeries ℚ) = (u : LaurentSeries ℚ) → τ f = f := by
    intro f u hfu

    obtain ⟨a, d, hd, hu⟩ := IsFractionRing.div_surjective (A := ON) u
    have hd0 : ((d : ON) : FN) ≠ 0 := IsFractionRing.to_map_ne_zero_of_mem_nonZeroDivisors hd

    have hιa : (((iota0 a : O) : F) : LaurentSeries ℚ) = ((a : ON) : FN) := iota0_spec a
    have hιd : (((iota0 d : O) : F) : LaurentSeries ℚ) = ((d : ON) : FN) := iota0_spec d
    have hιd0 : ((iota0 d : O) : F) ≠ 0 := by
      intro h0
      apply hd0
      apply Subtype.ext
      have := congrArg (fun x : F => (x : LaurentSeries ℚ)) h0
      simp only [ZeroMemClass.coe_zero] at this
      rw [hιd] at this
      exact this
    have hf : f = ((iota0 a : O) : F) / ((iota0 d : O) : F) := by
      apply Subtype.ext
      rw [IntermediateField.coe_div, hιa, hιd, hfu, ← hu, IntermediateField.coe_div]
      rfl

    have hagree : ∀ b : ON, θF ((iota0 b : O) : F) = σ ((iota0 b : O) : F) := by
      intro b
      rw [hθF]
      apply Subtype.ext
      rw [htheta b, hσ ((iota0 b : O) : F) (b : FN) (iota0_spec b)]
    show σ.symm (θE f) = f
    rw [AlgEquiv.symm_apply_eq, hθE, hf, map_div₀, map_div₀, hagree, hagree]

  have key := ModularCurve.XHDRLevel.algEquiv_eq_refl_of_forall_coe_eq_gammaH_infSubgroup p M H hpM hpM2 hHp τ hτ
  intro b
  have hb : τ (b : F) = (b : F) := by rw [key]; rfl
  change σ.symm (θE (b : F)) = (b : F) at hb
  rw [AlgEquiv.symm_apply_eq, hθE, hθF] at hb
  exact hb

end
p2m_reactivate "P2MW.S_ModularCurve_XHDRLevel_coe_theta_eq_of_forall_coe_iota0_of_qExpand.ModularCurve P2MW.S_ModularCurve_XHDRLevel_coe_theta_eq_of_forall_coe_iota0_of_qExpand.ModularCurve.XHDRLevel P2MW.S_ModularCurve_XHDRLevel_coe_theta_eq_of_forall_coe_iota0_of_qExpand.ModularCurve.XHDRLevel.KerMinH P2MW.S_ModularCurve_XHDRLevel_coe_theta_eq_of_forall_coe_iota0_of_qExpand.HDictS1"
