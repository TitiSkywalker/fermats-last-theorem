module
public import Mathlib
public import Definitions.Def_ModularCurve_XHDifferentialsModL
public import Definitions.Def_AlgebraicCurve_IsCurveOver
public import Definitions.Def_AlgebraicCurve_CanonicalDivisor
public import Theorems.Thm_AlgebraicCurve_existsUnique_hasSimpleResidue_of_hasSimplePoleAt
public import Theorems.Thm_AlgebraicCurve_sum_eq_zero_of_forall_hasSimpleResidue_of_mem_polarDifferentials
public import Definitions.Def_AlgebraicCurve_CanonicalLocalResidueInstance
public import Definitions.Def_AlgebraicCurve_WeilOfKaehler
public import Theorems.Thm_AlgebraicCurve_isCurveOver_ratFunc
public import Theorems.Thm_AlgebraicCurve_tateChainRule
public import Theorems.Thm_AlgebraicCurve_tateCommFinite
public import Theorems.Thm_AlgebraicCurve_tateTraceCompat_of_isSeparable
public import Theorems.Thm_AlgebraicCurve_exists_mem_polarDifferentials_forall_hasSimpleResidue_of_sum_eq_zero
public import P2M.Sol.S_AlgebraicCurve_essFiniteType_of_transcendental_of_finiteDimensional
public import Theorems.Thm_AlgebraicCurve_Divisor_evalFun_mul
public import Theorems.Thm_AlgebraicCurve_Divisor_evalFun_ne_zero
public import Theorems.Thm_AlgebraicCurve_Divisor_evalFun_single_sub_single
public import Theorems.Thm_AlgebraicCurve_Divisor_evalFun_zsmul
public import Theorems.Thm_AlgebraicCurve_Place_isRational_iff_deg_eq_one
public import Theorems.Thm_AlgebraicCurve_Place_isRational_of_isAlgClosed
public import Theorems.Thm_AlgebraicCurve_RationalFunctionField_nonempty_place_of_ratFunc_tower
public import Theorems.Thm_AlgebraicCurve_constantsAreBase_of_isAlgClosed
public import Theorems.Thm_AlgebraicCurve_finiteDimensional_lSpace
public import Theorems.Thm_AlgebraicCurve_finite_and_finrank_regularDifferentials_eq_genus
public import Theorems.Thm_ModularCurve_exists_transcendental_finiteDimensional_qExpFunctionFieldC_of_isAlgClosed
public import Theorems.Thm_AlgebraicCurve_isCurveOver_of_transcendental_of_perfectField
public import Theorems.Thm_AlgebraicCurve_hasCanonicalDivisor_of_isCurveOver
public import Theorems.Thm_ModularCurve_image_qExpFrobeniusPlaceModL_ssPlacesQExp_eq
public import Theorems.Thm_ModularCurve_qExpFrobeniusPlaceModL_bijective
public import Theorems.Thm_ModularCurve_finite_ssPlacesQExp
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_ModularCurve_exists_mem_twoCompRegularDifferentials_of_mem_ssPolarDifferentials
attribute [-instance] AlgebraicCurve.instHasLocalResidue_of_hasCanonicalLocalResidueK AlgebraicCurve.instHasCanonicalLocalResidueK_of_hasCanonicalLocalResidueKStar AlgebraicCurve.Place.kw_ffgc_finiteDimensional_adicCompletion instAlgebraSubtypeMemValuationSubring_definitions AlgebraicCurve.Place.kw_ffgc_isScalarTower_integersIntegersCompletion ModularCurve.KwF4gRRTate.instAlgebraKAdicCompletionIntegers AlgebraicCurve.Place.kw_ffgc_continuousSMul_adicCompletionComap AlgebraicCurve.Place.kw_ffgc_isScalarTower_integersCompletionCompletion IsDedekindDomain.HeightOneSpectrum.adicCompletion.instIsDiscreteValuationRingSubtypeMemValuationSubringAdicCompletionIntegers_definitions IsDedekindDomain.HeightOneSpectrum.adicCompletion.instDimensionLEOneSubtypeMemValuationSubringAdicCompletionIntegers_definitions IsDedekindDomain.HeightOneSpectrum.instLiesOverSubtypeAdicCompletionMemValuationSubringAdicCompletionIntegersCompletionIdealAsIdeal IsDedekindDomain.HeightOneSpectrum.adicCompletion.instIsPrincipalIdealRingSubtypeMemValuationSubringAdicCompletionIntegers_definitions IsDedekindDomain.HeightOneSpectrum.adicCompletion.instIsDiscreteValuationRingSubtypeMemSubringIntegerWithZeroMultiplicativeInt_definitions IsDedekindDomain.HeightOneSpectrum.instIsRankOneDiscreteWithZeroMultiplicativeIntAdicCompletionV_definitions AlgebraicCurve.instHasCanonicalLocalResidueK AlgebraicCurve.Place.instAlgebra_restrictResidueField AlgebraicCurve.Place.instIsScalarTower_restrictResidueField AlgebraicCurve.instHasLocalResidue AlgebraicCurve.HasSeparableResidue.of_perfectField_of_isCurveOver AlgebraicCurve.HasSeparableResidue.of_perfectField AlgebraicCurve.Place.instIsLocalHom_restrictSubringHom AlgebraicCurve.instHasCanonicalLocalResidueKStar ModularCurve.KwNo6Pin.isLocalRing_completion AlgebraicCurve.Place.instIsRankOneDiscreteWithZeroMultiplicativeIntAdicValuation AlgebraicCurve.Place.instIsTrivialOnWithZeroMultiplicativeIntAdicValuation AlgebraicCurve.Place.instIsPrimeCenter AlgebraicCurve.Place.instIsFractionRingIntegralClosureAt AlgebraicCurve.Place.instIsTorsionFreeSubtypeMemValuationSubringToValuationSubringIntegralClosureAt AlgebraicCurve.Place.instIsDedekindDomainIntegralClosureAt AlgebraicCurve.Place.instFiniteSubtypeMemValuationSubringToValuationSubringIntegralClosureAt AlgebraicCurve.RationalFunctionField.instNontrivialSubtypeUnitsWithZeroMultiplicativeIntMemSubgroupValueGroupRatFuncValuationInftyValuation_definitions TwoChartCech.Sections.M0_moduleA TwoChartCech.Sections.M1_module TwoChartCech.Cover.A01_algebra TwoChartCech.Cover.A0_algebra TwoChartCech.Cover.A1_commRing TwoChartCech.Cover.A1_algebra TwoChartCech.Sections.M01_module TwoChartCech.Sections.M0_addCommGroup TwoChartCech.Sections.M0_tower
attribute [-instance] TwoChartCech.Sections.M01_addCommGroup TwoChartCech.Cover.A0_commRing TwoChartCech.Sections.M1_tower TwoChartCech.Sections.M01_moduleA TwoChartCech.Sections.M0_module TwoChartCech.Sections.M1_moduleA TwoChartCech.Sections.M1_addCommGroup TwoChartCech.Cover.A01_commRing TwoChartCech.Sections.M01_tower CoherentBaseChange.TwoTermComplex.C0_module CoherentBaseChange.TwoTermComplex.C0_addCommGroup CoherentBaseChange.TwoTermComplex.C1_module CoherentBaseChange.TwoTermComplex.C1_addCommGroup CoherentBaseChange.TwoTermComplex.C0_free CoherentBaseChange.TwoTermComplex.C1_finite CoherentBaseChange.TwoTermComplex.C0_finite CoherentBaseChange.TwoTermComplex.C1_free WeierstrassCurve.instIsEllipticBaseChange WeierstrassCurve.Univ.Affine.instAddGroupPointFieldBaseChangeMvPolynomialCoeffIntCurve WeierstrassCurve.Univ.instIsEllipticFieldPointedCurve WeierstrassCurve.Univ.instCommRingPoly
attribute [-simp] AlgebraicCurve.Place.CanonicalLocalResidueDataK.mk.sizeOf_spec AlgebraicCurve.Place.CanonicalLocalResidueDataK.mk.injEq AlgebraicCurve.adeleSingle_coe AlgebraicCurve.kaehlerResidueTermKFam_apply AlgebraicCurve.Place.LocalResidueData.mk.injEq AlgebraicCurve.Place.LocalResidueData.mk.sizeOf_spec AlgebraicCurve.mulAdele_apply AlgebraicCurve.residuePairing_apply_coe AlgebraicCurve.mem_adeleBdd AlgebraicCurve.weilSmul_one AlgebraicCurve.diagonalHom_apply AlgebraicCurve.weilSmul_apply AlgebraicCurve.adeleSpaceMul_coe AlgebraicCurve.mulAdele_one AlgebraicCurve.Place.kw_ffgc_adicCompletionComapIntegers_coe AlgebraicCurve.Place.CanonicalLocalResidueDataS.mk.sizeOf_spec AlgebraicCurve.Place.mem_simplePoleSubmodule AlgebraicCurve.Place.coe_uniformizerSubring ModularCurve.Lg37.Lg37CompletionSection.mk.injEq AlgebraicCurve.Place.CoefficientFieldSection.mk.injEq AlgebraicCurve.Place.CanonicalLocalResidueDataS.mk.injEq ModularCurve.Lg37.Lg37CompletionSection.mk.sizeOf_spec AlgebraicCurve.Place.CoefficientFieldSection.mk.sizeOf_spec AlgebraicCurve.Place.poleSubmodule_one AlgebraicCurve.Place.mem_poleSubmodule AlgebraicCurve.Place.congrEquiv_symm_apply AlgebraicCurve.RationalFunctionField.heightOneSpectrumOfIrreducible_asIdeal AlgebraicCurve.Place.congrRingEquiv_toValuationSubring AlgebraicCurve.Place.congrEquiv_apply AlgebraicCurve.Place.coe_comapSymmRingEquiv_apply AlgebraicCurve.RationalFunctionField.deg_placeOfPoint AlgebraicCurve.Place.placeOfPrime_toValuationSubring AlgebraicCurve.Place.mem_fiberOver AlgebraicCurve.Place.fiberEquiv_symm_apply AlgebraicCurve.Place.fiberEquiv_apply AlgebraicCurve.Place.centerHeightOneSpectrum_asIdeal AlgebraicCurve.RationalFunctionField.placeEquivOption_placeInfty AlgebraicCurve.RationalFunctionField.placeEquivOption_symm_some AlgebraicCurve.RationalFunctionField.placeEquivOption_placeOfPoint AlgebraicCurve.RationalFunctionField.placeEquivOption_symm_none
attribute [-simp] AlgebraicCurve.RationalFunctionField.placeInfty_toValuationSubring AlgebraicCurve.Divisor.evalFun_zero AlgebraicCurve.Place.evalAt_one AlgebraicCurve.IsFrobeniusEndo.frobNormRingHom_apply ModularCurve.frobeniusPushforwardGeomLevelPic0_mk ModularCurve.coe_frobeniusGeomLevelEquiv_apply ModularCurve.coe_frobeniusPushforwardGeomLevelDegZero ModularCurve.heckeFibreGeomLevelPic0OfIsCurveOver_mk ModularCurve.frobeniusGeomLevel_apply_coe ModularCurve.frobeniusPullbackGeomLevelPic0OfIsCurveOver_mk ModularCurve.coe_heckeFibreGeomLevelDegZero ModularCurve.coe_frobeniusPullbackGeomLevelDegZero ModularCurve.frobeniusPullbackGeomLevelPic0_mk ModularCurve.frobeniusPullbackGeomLevel_single ModularCurve.heckeFibreGeomLevelPic0_mk ModularCurve.frobeniusPushforwardGeomLevelPic0OfIsCurveOver_mk ModularCurve.frobeniusPushforwardGeomLevel_single ModularCurve.qExpandAlgC_apply AlgebraicCurve.coe_frobeniusPushforwardDegZero AlgebraicCurve.IsFrobeniusEndo.coe_frobeniusPullbackDegZero ModularCurve.reduceModBivar_C_X ModularCurve.laurentMap_coeff ModularCurve.reduceModBivar_X ModularCurve.laurentMap_single ModularCurve.evalAtJInt_X ModularCurve.evalAtJMod_X ModularCurve.jqNMod_one ModularCurve.aeval_heckeGen ModularCurve.coe_mTorsionGaloisRep_apply ModularCurve.eisensteinSystem_of_dvd ModularCurve.eisensteinSystem_of_not_dvd WeierstrassCurve.reducePoint_zero WeierstrassCurve.Affine.Point.galoisRep_apply ModularCurve.baseAut_x1ArithFrobC_apply ModularCurve.coe_qExpCoeffRingAut_apply ModularCurve.qExpCoeffSemilinearAutHom_apply ModularCurve.baseAut_x1x0ArithFrobC_apply ModularCurve.baseAut_qExpArithFrobC_apply ModularCurve.baseAut_qExpCoeffSemilinearAut ModularCurve.toRingAut_qExpCoeffSemilinearAut
attribute [-simp] ModularCurve.coe_nodeEquivOfPlaces_apply ModularCurve.widthOfPlaces_mk ModularCurve.smulNodePairEmb_apply ModularCurve.card_nodePairsOfPlaces ModularCurve.smulNodePair_snd ModularCurve.smulNodePair_fst ModularCurve.coe_nodeEquivOfPlaces_symm_apply ModularCurve.coe_jGeomGen ModularCurve.coe_jNGeomGen ModularCurve.coe_uniformizerMod ModularCurve.qSeriesBar_jModElt ModularCurve.qInftyPlaceMod_toValuationSubring ModularCurve.qInftyPlaceBar_toValuationSubring ModularCurve.qSeriesBar_zero ModularCurve.qSeriesBar_add ModularCurve.cuspInftyFull_toValuationSubring ModularCurve.qInftyPlaceRat_toValuationSubring ModularCurve.qSeriesBar_mul ModularCurve.qSeriesBar_div ModularCurve.qSeriesBar_eq_zero_iff ModularCurve.coe_uniformizerBar ModularCurve.qSeriesBar_pow ModularCurve.cuspInfty_toValuationSubring ModularCurve.qSeriesBar_one ModularCurve.qSeriesBar_inv ModularCurve.qSeriesBar_sub ModularCurve.qSeriesBar_neg ModularCurve.charLGeomModuliDictionary_single ModularCurve.specializeModuli_single ModularCurve.specializePlace_def AlgebraicCurve.cechH1.traceAlong_mk AlgebraicCurve.lSpaceOnZero.coe_pullbackAlong_apply AlgebraicCurve.lSpaceOnZero.coe_traceAlong_apply AlgebraicCurve.cechH1.pullbackAlong_mk AlgebraicCurve.coe_cechH0Equiv_apply AlgebraicCurve.cechH1ToH1_mk AlgebraicCurve.lSpaceOn_univ AlgebraicCurve.lSpaceOn_empty TwoChartCech.Sections.mk.injEq TwoChartCech.Cover.mk.injEq
attribute [-simp] TwoChartCech.GrothendieckComplex.mk.injEq TwoChartCech.Sections.mk.sizeOf_spec TwoChartCech.Cover.mk.sizeOf_spec TwoChartCech.Cover.lineBundle_r0_apply TwoChartCech.GrothendieckComplex.mk.sizeOf_spec TwoChartCech.Cover.lineBundle_r1_apply CoherentBaseChange.TwoTermComplex.mk.sizeOf_spec CoherentBaseChange.TwoTermComplex.mk.injEq compl₂EDSAux_neg_two compl₂EDSAux_zero WeierstrassCurve.ωe_zero WeierstrassCurve.Univ.pointedCurve_a₁ WeierstrassCurve.Univ.polyToField_polynomial WeierstrassCurve.Coeff.A₁.sizeOf_spec compl₂EDS_zero compl₂EDS_one WeierstrassCurve.Univ.Affine.smulY_zero Param.C.sizeOf_spec EllSequence.redInvarDenom_zero compl₂EDSAux_two compl₂EDSAux_neg_one compl₂EDSAux_one WeierstrassCurve.Coeff.A₆.sizeOf_spec WeierstrassCurve.ψc_neg WeierstrassCurve.Univ.Affine.smulY_one WeierstrassCurve.Univ.Affine.smulX_one WeierstrassCurve.Coeff.A₂.sizeOf_spec WeierstrassCurve.Univ.pointedCurve_a₄ compl₂EDS_neg WeierstrassCurve.Univ.pointedCurve_a₃ EllSequence.redInvarDenom_two WeierstrassCurve.Univ.pointedCurve_a₆ Param.D.sizeOf_spec WeierstrassCurve.ωe_one WeierstrassCurve.Univ.Affine.smulX_zero WeierstrassCurve.Coeff.A₃.sizeOf_spec EllSequence.redInvarDenom_one WeierstrassCurve.Coeff.A₄.sizeOf_spec WeierstrassCurve.Univ.pointedCurve_a₂ Param.B.sizeOf_spec
attribute [-simp] compl₂EDS_two

set_option autoImplicit false

noncomputable section

p2m_open "KaehlerDifferential AlgebraicCurve P2MW.S_ModularCurve_exists_mem_twoCompRegularDifferentials_of_mem_ssPolarDifferentials.AlgebraicCurve ModularCurve"

namespace AlgebraicCurve
p2m_export "AlgebraicCurve" "Place regularDifferentials mem_regularDifferentials_iff polarDifferentials hasSimplePoleAt_of_mem_polarDifferentials regularDifferentials_le_polarDifferentials IsGluedPolarPair gluedPolarDifferentials mem_gluedPolarDifferentials_of_isGluedPolarPair gluedPolarDifferentials_eq_span gluedPolarDifferentials.fst IsCurveOver HasCanonicalDivisor existsUnique_hasSimpleResidue_of_hasSimplePoleAt sum_eq_zero_of_forall_hasSimpleResidue_of_mem_polarDifferentials exists_mem_polarDifferentials_forall_hasSimpleResidue_of_sum_eq_zero isCurveOver_of_transcendental_of_perfectField essFiniteType_of_transcendental_of_finiteDimensional hasCanonicalDivisor_of_isCurveOver"
p2m_open "AlgebraicCurve"

namespace FstSurj

variable {K F : Type*} [Field K] [Field F] [Algebra K F] [IsAlgClosed K] [Algebra.EssFiniteType K F]
  [IsCurveOver K F] [HasCanonicalDivisor (K := K) (F := F)]

def res (v : Place K F) (ω : Ω[F⁄K]) (h : v.HasSimplePoleAt ω) : K :=
  (existsUnique_hasSimpleResidue_of_hasSimplePoleAt v ω h).choose

theorem res_spec (v : Place K F) (ω : Ω[F⁄K]) (h : v.HasSimplePoleAt ω) :
    v.HasSimpleResidue ω (res v ω h) :=
  (existsUnique_hasSimpleResidue_of_hasSimplePoleAt v ω h).choose_spec.1

theorem eq_res {v : Place K F} {ω : Ω[F⁄K]} (h : v.HasSimplePoleAt ω) {a : K}
    (ha : v.HasSimpleResidue ω a) : a = res v ω h :=
  (existsUnique_hasSimpleResidue_of_hasSimplePoleAt v ω h).unique ha (res_spec v ω h)

theorem exists_isGluedPolarPair (S : Finset (Place K F × Place K F))
    (h₁ : Set.InjOn Prod.fst (S : Set (Place K F × Place K F)))
    (h₂ : Set.InjOn Prod.snd (S : Set (Place K F × Place K F)))
    (ω₁ : Ω[F⁄K]) (hω₁ : ω₁ ∈ polarDifferentials K F (Prod.fst '' (S : Set (Place K F × Place K F)))) :
    ∃ ω₂ : Ω[F⁄K], IsGluedPolarPair K F (S : Set (Place K F × Place K F)) (ω₁, ω₂) := by
  classical

  have hpole : ∀ v : Place K F, v.HasSimplePoleAt ω₁ := hasSimplePoleAt_of_mem_polarDifferentials hω₁
  set r₁ : Place K F → K := fun v => res v ω₁ (hpole v) with hr₁def
  have hr₁ : ∀ v : Place K F, v.HasSimpleResidue ω₁ (r₁ v) := fun v => res_spec v ω₁ (hpole v)

  set T₁ : Finset (Place K F) := S.image Prod.fst with hT₁def
  set T₂ : Finset (Place K F) := S.image Prod.snd with hT₂def
  have hT₁ : (T₁ : Set (Place K F)) = Prod.fst '' (S : Set (Place K F × Place K F)) := Finset.coe_image
  have hT₂ : (T₂ : Set (Place K F)) = Prod.snd '' (S : Set (Place K F × Place K F)) := Finset.coe_image
  have hω₁' : ω₁ ∈ polarDifferentials K F (T₁ : Set (Place K F)) := by rw [hT₁]; exact hω₁

  have hsum₁ : ∑ v ∈ T₁, r₁ v = 0 :=
    sum_eq_zero_of_forall_hasSimpleResidue_of_mem_polarDifferentials T₁ ω₁ hω₁' r₁ fun v _ => hr₁ v

  set r₂ : Place K F → K := fun w => if h : ∃ s ∈ S, s.2 = w then -r₁ h.choose.1 else 0 with hr₂def
  have hr₂ : ∀ s ∈ S, r₂ s.2 = -r₁ s.1 := by
    intro s hs
    have hex : ∃ s' ∈ S, s'.2 = s.2 := ⟨s, hs, rfl⟩
    have hs' := hex.choose_spec
    have heq : hex.choose = s := h₂ hs'.1 hs hs'.2
    show (if h : ∃ s' ∈ S, s'.2 = s.2 then -r₁ h.choose.1 else 0) = -r₁ s.1
    rw [dif_pos hex, heq]
  have hsum₂ : ∑ w ∈ T₂, r₂ w = 0 := by
    rw [Finset.sum_image fun x hx y hy h => h₂ hx hy h]
    rw [Finset.sum_congr rfl fun s hs => hr₂ s hs, Finset.sum_neg_distrib,
      ← Finset.sum_image (f := fun v => r₁ v) fun x hx y hy h => h₁ hx hy h, hsum₁, neg_zero]
  obtain ⟨ω₂, hω₂, hres₂⟩ :=
    exists_mem_polarDifferentials_forall_hasSimpleResidue_of_sum_eq_zero T₂ r₂ hsum₂
  refine ⟨ω₂, hω₁, ?_, ?_⟩
  · show ω₂ ∈ polarDifferentials K F (Prod.snd '' (S : Set (Place K F × Place K F)))
    rw [← hT₂]
    exact hω₂
  · intro s hs a b ha hb
    have hsT : s.2 ∈ T₂ := Finset.mem_image_of_mem _ hs
    have ha' : a = r₁ s.1 := eq_res (hpole s.1) ha
    have hb' : b = r₂ s.2 :=
      (eq_res hb.hasSimplePoleAt hb).trans (eq_res hb.hasSimplePoleAt (hres₂ s.2 hsT)).symm
    rw [ha', hb', hr₂ s hs, add_neg_cancel]

section Admissible

variable (S : Set (Place K F × Place K F))

variable {S}

end Admissible

end FstSurj

end AlgebraicCurve

end

open KaehlerDifferential _root_.AlgebraicCurve _root_.P2MW.S_ModularCurve_exists_mem_twoCompRegularDifferentials_of_mem_ssPolarDifferentials.AlgebraicCurve ModularCurve in

theorem solution
    (K : Type*) [Field K] [IsAlgClosed K] (p : ℕ) [Fact p.Prime] [CharP K p]
    (Γ : Subgroup (Matrix.SpecialLinearGroup (Fin 2) ℤ)) [Γ.FiniteIndex] (hT : ModularGroup.T ∈ Γ)
    (ω₁ : Ω[ModularCurve.qExpFunctionFieldC K Γ⁄K])
    (hω₁ : ω₁ ∈ ModularCurve.ssPolarDifferentials K Γ p) :
    ∃ ω₂ : Ω[ModularCurve.qExpFunctionFieldC K Γ⁄K],
      (ω₁, ω₂) ∈ ModularCurve.twoCompRegularDifferentials K Γ p := by
  classical
  obtain ⟨x, -, hxt, hfd⟩ :=
    ModularCurve.exists_transcendental_finiteDimensional_qExpFunctionFieldC_of_isAlgClosed K Γ hT
  haveI : PerfectField K := IsAlgClosed.perfectField K
  haveI : IsCurveOver K (ModularCurve.qExpFunctionFieldC K Γ) :=
    AlgebraicCurve.isCurveOver_of_transcendental_of_perfectField hxt hfd
  haveI : Algebra.EssFiniteType K (ModularCurve.qExpFunctionFieldC K Γ) :=
    AlgebraicCurve.essFiniteType_of_transcendental_of_finiteDimensional hxt hfd
  haveI : HasCanonicalDivisor (K := K) (F := ModularCurve.qExpFunctionFieldC K Γ) :=
    AlgebraicCurve.hasCanonicalDivisor_of_isCurveOver

  have hfin : (ModularCurve.ssPlacesQExp K Γ p).Finite := ModularCurve.finite_ssPlacesQExp K p Γ hT
  let S : Finset (Place K (ModularCurve.qExpFunctionFieldC K Γ) × Place K (ModularCurve.qExpFunctionFieldC K Γ)) :=
    hfin.toFinset.image fun y => (ModularCurve.qExpFrobeniusPlaceModL K Γ p y, y)
  have hS : (S : Set (Place K (ModularCurve.qExpFunctionFieldC K Γ) × Place K (ModularCurve.qExpFunctionFieldC K Γ))) =
      ModularCurve.ssNodePairsQExp K Γ p := by
    ext s
    simp only [S, Finset.coe_image, Set.Finite.coe_toFinset, Set.mem_image]
    constructor
    · rintro ⟨y, hy, rfl⟩
      exact ⟨hy, rfl⟩
    · rintro ⟨h2, h1⟩
      exact ⟨s.2, h2, Prod.ext h1.symm rfl⟩
  have h₁ : Set.InjOn Prod.fst (S : Set (Place K (ModularCurve.qExpFunctionFieldC K Γ) × Place K (ModularCurve.qExpFunctionFieldC K Γ))) := by
    intro s hs s' hs' h
    rw [hS] at hs hs'
    obtain ⟨-, e⟩ := hs
    obtain ⟨-, e'⟩ := hs'
    have h22 : s.2 = s'.2 :=
      (ModularCurve.qExpFrobeniusPlaceModL_bijective K p Γ).1 (by rw [← e, ← e']; exact h)
    exact Prod.ext h h22
  have h₂ : Set.InjOn Prod.snd (S : Set (Place K (ModularCurve.qExpFunctionFieldC K Γ) × Place K (ModularCurve.qExpFunctionFieldC K Γ))) := by
    intro s hs s' hs' h
    rw [hS] at hs hs'
    obtain ⟨-, e⟩ := hs
    obtain ⟨-, e'⟩ := hs'
    refine Prod.ext ?_ h
    rw [e, e']
    exact congrArg _ h
  have hfst : Prod.fst '' (S : Set (Place K (ModularCurve.qExpFunctionFieldC K Γ) × Place K (ModularCurve.qExpFunctionFieldC K Γ))) = ModularCurve.ssPlacesQExp K Γ p := by
    rw [hS]
    ext w
    simp only [Set.mem_image]
    constructor
    · rintro ⟨s, ⟨h2, h1⟩, rfl⟩
      rw [h1, ← ModularCurve.image_qExpFrobeniusPlaceModL_ssPlacesQExp_eq K p Γ]
      exact ⟨s.2, h2, rfl⟩
    · intro hw
      rw [← ModularCurve.image_qExpFrobeniusPlaceModL_ssPlacesQExp_eq K p Γ] at hw
      obtain ⟨y, hy, rfl⟩ := hw
      exact ⟨(ModularCurve.qExpFrobeniusPlaceModL K Γ p y, y), ⟨hy, rfl⟩, rfl⟩
  have hω₁' : ω₁ ∈ polarDifferentials K (ModularCurve.qExpFunctionFieldC K Γ) (Prod.fst '' (S : Set (Place K (ModularCurve.qExpFunctionFieldC K Γ) × Place K (ModularCurve.qExpFunctionFieldC K Γ)))) := by
    rw [hfst]
    exact hω₁
  obtain ⟨ω₂, hpair⟩ := AlgebraicCurve.FstSurj.exists_isGluedPolarPair S h₁ h₂ ω₁ hω₁'
  refine ⟨ω₂, ?_⟩
  show (ω₁, ω₂) ∈ gluedPolarDifferentials K (ModularCurve.qExpFunctionFieldC K Γ) (ModularCurve.ssNodePairsQExp K Γ p)
  rw [← hS]
  exact mem_gluedPolarDifferentials_of_isGluedPolarPair hpair

