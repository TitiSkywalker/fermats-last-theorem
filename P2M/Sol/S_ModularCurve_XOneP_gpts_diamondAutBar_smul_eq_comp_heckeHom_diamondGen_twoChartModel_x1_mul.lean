module
public import Mathlib
public import Definitions.Def_ModularCurve_AtkinLehnerPartial
public import Definitions.Def_ModularCurve_X1Diamond
public import Definitions.Def_FLTPrelim_Ramification
public import Definitions.Def_ModularCurve_X1PrimitiveSpecializationAtP
public import Definitions.Def_ModularCurve_TwoChartModel
public import Definitions.Def_ModularCurve_JOnePGeom
public import Definitions.Def_AlgebraicGeometry_NeronModelPropertyBundleCarrier
public import Definitions.Def_AlgebraicGeometry_RelativePicardFunctor
public import Definitions.Def_AlgebraicGeometry_RepresentsRelSubPic
public import Definitions.Def_AlgebraicGeometry_RelPicardAlgEquivZeroCut
public import Definitions.Def_SheafOfModules_Monoidal
public import Definitions.Def_AlgebraicGeometry_SmoothProperCurveBase
public import Definitions.Def_AlgebraicGeometry_RelativePic0DesignationBaseChange
public import Definitions.Def_AlgebraicGeometry_RelSubPicBaseChange
public import Definitions.Def_AlgebraicGeometry_RelPicardPullback
public import Definitions.Def_AlgebraicGeometry_ModulesRigidify
public import Definitions.Def_AlgebraicGeometry_NeronModelEndomorphismExtension
public import Definitions.Def_ModularCurve_JOnePOpsV2
public import Definitions.Def_AlgebraicGeometry_RelSubPicGroup
public import Theorems.Thm_AlgebraicGeometry_Scheme_Modules_IsInvertible_exists_tensor_inverse
public import Definitions.Def_AlgebraicGeometry_RelPicardAlgEquivZeroGroupCut
public import Definitions.Def_AlgebraicCurve_CurveModel
public import Definitions.Def_AlgebraicCurve_IsCurveOver
public import Definitions.Def_AlgebraicGeometry_IdealSheafModule
public import Definitions.Def_AlgebraicGeometry_RelEffCartierDivOfPoint
public import Definitions.Def_ModularCurve_IgusaFunctionFieldX1
public import Definitions.Def_AlgebraicCurve_GluedPic0
public import Definitions.Def_AlgebraicCurve_TwoChartIntegralModel
public import Theorems.Thm_ModularCurve_heckeDiamondCommuteBar
public import P2M.Sol.S_ModularCurve_relrank_adjoin_qExpansion_div_le_relIndex
public import P2M.Sol.S_MulAction_ncard_orbit_inter_orbit_mul_card
public import P2M.Sol.S_Subgroup_exists_eq_mul_of_index_inf_eq
public import Theorems.Thm_AlgebraicCurve_Divisor_pullbackAlong_pullbackAlong
public import Theorems.Thm_AlgebraicCurve_Divisor_pullbackAlong_pushforwardAlong_eq_pushforwardAlong_pullbackAlong
public import Theorems.Thm_AlgebraicCurve_Divisor_pushforwardAlong_pushforwardAlong
public import Theorems.Thm_AlgebraicCurve_Pic0_correspondence_correspondence_comm
public import Theorems.Thm_AlgebraicCurve_Place_adicValuation_isRankOneDiscrete
public import Theorems.Thm_AlgebraicCurve_Place_adicValuation_isTrivialOn
public import Theorems.Thm_AlgebraicCurve_Place_adicValuation_valuationSubring
public import Theorems.Thm_AlgebraicCurve_Place_exists_ord_pos
public import Theorems.Thm_AlgebraicCurve_Place_exists_restrict_eq
public import Theorems.Thm_AlgebraicCurve_Place_isEquiv_adicValuation_of_valuationSubring_eq
public import Theorems.Thm_AlgebraicCurve_Place_mem_of_ord_nonneg
public import Theorems.Thm_AlgebraicCurve_Place_ord_algebraMap
public import Theorems.Thm_AlgebraicCurve_Place_ord_eq_zero_iff_adicValuation_eq_one
public import Theorems.Thm_AlgebraicCurve_Place_ord_ofHeightOneSpectrum_ne_zero_iff
public import Theorems.Thm_AlgebraicCurve_Place_restrict_ofAlgAut_smul
public import Theorems.Thm_AlgebraicCurve_Place_sum_ramificationIndexAlong_mul_inertiaDegAlong
public import Theorems.Thm_AlgebraicCurve_RationalFunctionField_deg_ofHeightOneSpectrum
public import Theorems.Thm_AlgebraicCurve_RationalFunctionField_degree_eq_zero_of_forall_eq_ord
public import Theorems.Thm_AlgebraicCurve_RationalFunctionField_exists_forall_ne_ofHeightOneSpectrum
public import Theorems.Thm_AlgebraicCurve_RationalFunctionField_finite_setOf_ord_ne_zero
public import Theorems.Thm_AlgebraicCurve_RationalFunctionField_ord_eq_neg_intDegree_of_forall_ne_ofHeightOneSpectrum
public import Theorems.Thm_AlgebraicCurve_RationalFunctionField_ord_ofHeightOneSpectrum_of_span
public import Theorems.Thm_AlgebraicCurve_finrankAlong_eq_relfinrank_fieldRange
public import Theorems.Thm_AlgebraicCurve_hasPrincipalDivisors_of_transcendental
public import Theorems.Thm_AlgebraicCurve_separableAlong_of_charZero
public import Theorems.Thm_CuspForm_exists_basis_gamma1_qCoeff_mem_adjoin_exp
public import Theorems.Thm_CuspForm_exists_basis_gamma1_qCoeff_mem_range_ratCast
public import Theorems.Thm_ModularCurve_JOneES_exists_transcendental_finiteDimensional_laurentBaseChange
public import Theorems.Thm_ModularCurve_diamondOneBar_comm
public import Theorems.Thm_ModularCurve_heckeOperatorOneBar_comm_diamondOneBar
public import Theorems.Thm_ModularCurve_jqModC_mem_intFormRatiosC
public import Theorems.Thm_ModularCurve_qExpand_image_intFormRatiosC_subset
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_ModularCurve_XOneP_gpts_diamondAutBar_smul_eq_comp_heckeHom_diamondGen_twoChartModel_x1_mul
attribute [-instance] CohCarrier.iotaDeg_range_finiteIndex CohCarrier.Gamma0Upper_finiteIndex ModularCurve.PhiGen.instNeZeroPhiGenCosetA ModularCurve.instIsDomainTensorProduct AlgebraicClosure.Rat.isGalois AlgebraicCurve.Place.instIsPrimeCenter AlgebraicCurve.Place.instIsFractionRingIntegralClosureAt AlgebraicCurve.Place.instIsTorsionFreeSubtypeMemValuationSubringToValuationSubringIntegralClosureAt AlgebraicCurve.Place.instIsDedekindDomainIntegralClosureAt AlgebraicCurve.Place.instFiniteSubtypeMemValuationSubringToValuationSubringIntegralClosureAt AlgebraicCurve.Place.instIsRankOneDiscreteWithZeroMultiplicativeIntAdicValuation AlgebraicCurve.Place.instIsTrivialOnWithZeroMultiplicativeIntAdicValuation
attribute [-simp] ModularCurve.JH.torsionGaloisRep_apply CohCarrier.conjUpperMat_apply_11 CohCarrier.conjUpperMat_apply_10 CohCarrier.mem_Gamma0Upper CohCarrier.val_gamma0Units ModularForm.val_heckeDiagMatrix ModularForm.heckeU_zero ModularForm.heckeU_zero_left ModularForm.heckeT_zero ModularForm.val_heckeMatrix ModularForm.heckeMatrix_zero ModularForm.heckeT_zero_left ModularForm.heckeDiagMatrix_zero ModularForm.val_upperTriangularGL ModularCurve.evalAtJqN_X ModularCurve.qTwistFun_coeff ModularCurve.swapBivar_C_X ModularCurve.PhiGen.cosetA_succ ModularCurve.qTwist_coeff ModularCurve.PhiGen.cosetB_zero ModularCurve.PhiGen.cosetA_zero ModularCurve.qTwist_single ModularCurve.swapBivar_X ModularCurve.aeval_toRingHom_X ModularCurve.PhiGen.cosetB_succ ModularCurve.coe_baseChangeEquiv_apply ModularCurve.baseChangeHom_tmul ModularCurve.qInftyPlaceBar_toValuationSubring ModularCurve.qSeriesBar_zero ModularCurve.qSeriesBar_add ModularCurve.cuspInftyFull_toValuationSubring ModularCurve.qInftyPlaceRat_toValuationSubring ModularCurve.qSeriesBar_mul ModularCurve.qSeriesBar_div ModularCurve.qSeriesBar_eq_zero_iff ModularCurve.coe_uniformizerBar ModularCurve.qSeriesBar_pow ModularCurve.cuspInfty_toValuationSubring ModularCurve.qSeriesBar_one ModularCurve.qSeriesBar_inv
attribute [-simp] ModularCurve.qSeriesBar_sub ModularCurve.qSeriesBar_neg ModularCurve.coe_cuspidalDivisor₀ AlgebraicCurve.Place.placeOfPrime_toValuationSubring AlgebraicCurve.Place.mem_fiberOver AlgebraicCurve.Place.fiberEquiv_symm_apply AlgebraicCurve.Place.fiberEquiv_apply AlgebraicCurve.Place.centerHeightOneSpectrum_asIdeal AlgebraicCurve.IsFrobeniusEndo.frobNormRingHom_apply ModularCurve.frobeniusPushforwardGeomLevelPic0_mk ModularCurve.coe_frobeniusGeomLevelEquiv_apply ModularCurve.coe_frobeniusPushforwardGeomLevelDegZero ModularCurve.heckeFibreGeomLevelPic0OfIsCurveOver_mk ModularCurve.frobeniusGeomLevel_apply_coe ModularCurve.frobeniusPullbackGeomLevelPic0OfIsCurveOver_mk ModularCurve.coe_heckeFibreGeomLevelDegZero ModularCurve.coe_frobeniusPullbackGeomLevelDegZero ModularCurve.frobeniusPullbackGeomLevelPic0_mk ModularCurve.frobeniusPullbackGeomLevel_single ModularCurve.heckeFibreGeomLevelPic0_mk ModularCurve.frobeniusPushforwardGeomLevelPic0OfIsCurveOver_mk ModularCurve.frobeniusPushforwardGeomLevel_single ModularCurve.qExpandAlgC_apply AlgebraicCurve.Place.congrEquiv_symm_apply AlgebraicCurve.RationalFunctionField.heightOneSpectrumOfIrreducible_asIdeal AlgebraicCurve.Place.congrRingEquiv_toValuationSubring AlgebraicCurve.Place.congrEquiv_apply AlgebraicCurve.Place.coe_comapSymmRingEquiv_apply AlgebraicCurve.RationalFunctionField.deg_placeOfPoint AlgebraicCurve.coe_frobeniusPushforwardDegZero AlgebraicCurve.IsFrobeniusEndo.coe_frobeniusPullbackDegZero ModularCurve.reduceModBivar_C_X ModularCurve.laurentMap_coeff ModularCurve.reduceModBivar_X ModularCurve.laurentMap_single ModularCurve.evalAtJInt_X ModularCurve.evalAtJMod_X ModularCurve.jqNMod_one ModularCurve.eisensteinNumerator_nineteen ModularCurve.eisensteinNumerator_seventeen
attribute [-simp] ModularCurve.eisensteinNumerator_eleven ModularCurve.eisensteinNumerator_five ModularCurve.eisensteinNumerator_seven ModularCurve.eisensteinNumerator_twentythree ModularCurve.eisensteinNumerator_thirteen ModularCurve.constantCoeff_dedekindEtaUnitQ ModularCurve.coe_towerInclBar ModularCurve.coe_towerSubstBar ModularCurve.coe_heckeBetaBarRingHom ModularCurve.coe_heckeBetaBar ModularCurve.coe_heckeAlphaBar

set_option autoImplicit false

p2m_open "CategoryTheory CategoryTheory.Limits CategoryTheory.MonoidalCategory AlgebraicGeometry AlgebraicGeometry.RelPicard NeronModelInfra GoodReductionJacobian AlgebraicGeometry.SmoothProperCurve AlgebraicCurve"

theorem solution
    (p : ℕ) [Fact p.Prime] (M : ℕ) [NeZero M] (hM : 5 ≤ M) (hpM : ¬ p ∣ M)
    (L : Type) [Field L] [CharZero L] [IsCyclotomicExtension {p} ℚ L]
    (ζ : L) (hζ : IsPrimitiveRoot ζ p)
    (K : IntermediateField L (LaurentSeries L))
    (hK : K = ModularCurve.laurentBaseChange L (ModularCurve.x1FunctionField (M * p)))
    (A : Type) [CommRing A] [IsDomain A] [IsDiscreteValuationRing A] [Algebra A L] [IsFractionRing A L]
    (hAp : (p : A) ∈ IsLocalRing.maximalIdeal A) (hζA : ∃ z : A, algebraMap A L z = ζ)
    [Algebra A ↥K] [IsScalarTower A L ↥K]
    (j : ↥K) (hj : ((j : LaurentSeries L)) = ModularCurve.coeffEmb L ModularCurve.jq) [Fact (j ≠ 0)]

    (D : RelativePic0Designation A (ModularCurve.TwoChart.modelTo A (↥K) j))

    [Algebra A (AlgebraicClosure ℚ)] [Algebra L (AlgebraicClosure ℚ)] [IsScalarTower A L (AlgebraicClosure ℚ)]

    (gpts : ModularCurve.JOne (M * p) ≃ SchemeHomOver (specMap A (AlgebraicClosure ℚ)) D.toBase)
    (φ : ModularCurve.HeckeAlgOne → SchemeHomOver D.toBase D.toBase)
    (hφpts : letI := ModularCurve.heckeModuleOneBar (M * p)
      ∀ (t : ModularCurve.HeckeAlgOne) (x : ModularCurve.JOne (M * p)), (gpts (t • x)).1 = (gpts x).1 ≫ (φ t).1) :
    (∀ (d : ℕ) (y : ModularCurve.JOne (M * p)),
      (gpts ((SemilinearAut.ofAlgAut (ModularCurve.diamondAutBar (M * p) d)) • y)).1 = (gpts y).1 ≫ (φ (ModularCurve.diamondGen d)).1) ∧
    (∀ (d : ℕ) (P Q : AlgebraicCurve.Place (AlgebraicClosure ℚ) ↥(ModularCurve.x1FunctionFieldBar (M * p)))
      (Dv Dv' : Divisor.degZero (K := AlgebraicClosure ℚ) (F := ModularCurve.x1FunctionFieldBar (M * p))),
      (Dv : Divisor (AlgebraicClosure ℚ) (ModularCurve.x1FunctionFieldBar (M * p))) = Finsupp.single P 1 - Finsupp.single Q 1 →
      (Dv' : Divisor (AlgebraicClosure ℚ) (ModularCurve.x1FunctionFieldBar (M * p))) =
        Finsupp.single ((SemilinearAut.ofAlgAut (ModularCurve.diamondAutBar (M * p) d)) • P) 1 - Finsupp.single ((SemilinearAut.ofAlgAut (ModularCurve.diamondAutBar (M * p) d)) • Q) 1 →
      (gpts (Pic0.mk Dv')).1 = (gpts (Pic0.mk Dv)).1 ≫ (φ (ModularCurve.diamondGen d)).1) := by
  classical
  have hcomm : ModularCurve.HeckeDiamondCommuteBar (M * p) := ModularCurve.heckeDiamondCommuteBar (M * p)
  have key : ∀ (d : ℕ) (y : ModularCurve.JOne (M * p)),
      (gpts ((SemilinearAut.ofAlgAut (ModularCurve.diamondAutBar (M * p) d)) • y)).1 = (gpts y).1 ≫ (φ (ModularCurve.diamondGen d)).1 := by
    intro d y
    have h := hφpts (ModularCurve.diamondGen d) y
    rw [ModularCurve.heckeModuleOneBar_diamondGen_smul hcomm d y, ModularCurve.diamondOneBar_apply] at h
    exact h
  refine ⟨key, ?_⟩
  intro d P Q Dv Dv' hDv hDv'

  set g : SemilinearAut (AlgebraicClosure ℚ) ↥(ModularCurve.x1FunctionFieldBar (M * p)) :=
    SemilinearAut.ofAlgAut (ModularCurve.diamondAutBar (M * p) d) with hg
  have hD : SemilinearAut.degZeroSMulHom g Dv = Dv' := by
    apply Subtype.ext
    have h1 : ((SemilinearAut.degZeroSMulHom g Dv : ↥(Divisor.degZero (K := AlgebraicClosure ℚ) (F := ↥(ModularCurve.x1FunctionFieldBar (M * p))))) :
        Divisor (AlgebraicClosure ℚ) ↥(ModularCurve.x1FunctionFieldBar (M * p))) =
        g • (Dv : Divisor (AlgebraicClosure ℚ) ↥(ModularCurve.x1FunctionFieldBar (M * p))) := SemilinearAut.coe_degZeroSMulHom g Dv
    rw [h1, hDv, hDv', smul_sub]
    congr 1 <;> exact SemilinearAut.smul_single g _ 1
  have hmk : Pic0.mk Dv' = g • Pic0.mk Dv := by
    rw [SemilinearAut.pic0_smul_mk, hD]
  rw [hmk]
  exact key d (Pic0.mk Dv)
