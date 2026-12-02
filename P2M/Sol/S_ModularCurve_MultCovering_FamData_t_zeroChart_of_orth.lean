import Mathlib
import Definitions.Def_ModularCurve_MultCoveringCharts
import Definitions.Def_ModularCurve_MultCoveringFamily
import Definitions.Def_ModularCurve_MultCoveringAnnuli
import Theorems.Thm_ModularCurve_MultCovering_FamData_goodFamilyZero_mem_zeroChart_integers
import Theorems.Thm_ModularCurve_MultCovering_FamData_residue_goodFamilyZero_ord_nonneg_of_not_mem_nodes
import Theorems.Thm_ModularCurve_MultCovering_FamData_neg_one_le_ord_nodeSrc_residue_goodFamilyZero
import Theorems.Thm_ModularCurve_MultCovering_FamData_linearIndependent_zeroChart_residue_goodFamilyZero
import Theorems.Thm_ModularCurve_MultCovering_hasseExp_eq_zero_of_t_eq_one
import Theorems.Thm_ModularCurve_MultCovering_eq_mAnnuli_add_one_of_isEmbBasis
import Theorems.Thm_ModularCurve_MultCovering_FamData_hasseExp_le_one_of_orth
import Theorems.Thm_ModularCurve_MultCovering_zeroChart_residue_goodFamilyZero_smith
import Theorems.Thm_ModularCurve_exists_prod_mul_eq_aeval_of_forall_ord_nonneg_of_forall_neg_one_le_ord
import Definitions.Def_ModularCurve_SpecializeModuli
import Definitions.Def_AlgebraicCurve_PlaceEvaluationAlgebra
import Definitions.Def_AlgebraicCurve_GluedPic0
import Definitions.Def_AlgebraicCurve_RatFuncPlaceInfty
import Definitions.Def_AlgebraicCurve_SemistableCharts
import Theorems.Thm_AlgebraicCurve_RationalFunctionField_ord_placeOfPoint_algebraMap
import Theorems.Thm_AlgebraicCurve_RationalFunctionField_ord_placeInfty_algebraMap
import Theorems.Thm_ModularCurve_ord_charLGeomPlaceOfPoint_jqModC_sub_algebraMap
import Theorems.Thm_ModularCurve_eq_charLGeomPlaceOfPoint_or_eq_charLGeomPlaceEquiv_placeInfty
import Theorems.Thm_AlgebraicCurve_Place_isRational_iff_deg_eq_one
import Theorems.Thm_ValuationSubring_isAlgClosed_residueField
import Theorems.Thm_ModularCurve_pow_mem_ssJSet_iff_of_perfectField
import P2M.Util
namespace P2MW.S_ModularCurve_MultCovering_FamData_t_zeroChart_of_orth
attribute [-instance] AlgebraicCurve.RationalFunctionField.instNontrivialSubtypeUnitsWithZeroMultiplicativeIntMemSubgroupValueGroupRatFuncValuationInftyValuation_definitions AlgebraicCurve.GaussReduction.isLocalHom_constToGauss ModularCurve.PhiGen.instNeZeroPhiGenCosetA AlgebraicCurve.Place.instIsPrimeCenter AlgebraicCurve.Place.instIsFractionRingIntegralClosureAt AlgebraicCurve.Place.instIsTorsionFreeSubtypeMemValuationSubringToValuationSubringIntegralClosureAt AlgebraicCurve.Place.instIsDedekindDomainIntegralClosureAt AlgebraicCurve.Place.instFiniteSubtypeMemValuationSubringToValuationSubringIntegralClosureAt WeierstrassCurve.instIsEllipticBaseChange WeierstrassCurve.Univ.Affine.instAddGroupPointFieldBaseChangeMvPolynomialCoeffIntCurve WeierstrassCurve.Univ.instIsEllipticFieldPointedCurve WeierstrassCurve.Univ.instCommRingPoly ModularCurve.instIsElliptic_tateLaurent ModularCurve.instIsElliptic_tateBase ModularCurve.NodeLocalized.isLocalization_nodeDenominators ModularCurve.NodeLocalized.algebraEvalRange ModularCurve.NodeLocalized.isLocalRing_modularLocalizedAtPoint ModularCurve.instFiniteProjectiveLine ModularCurve.unimodularRowSetoid ModularCurve.NodeLocalized.isScalarTower_K_fieldOver_bar ModularCurve.NodeLocalized.algebraFieldOverBar ModularCurve.NodeLocalized.algebra_isIntegral_fieldOver_bar ModularCurve.NodeLocalized.isScalarTower_fieldOver_bar_laurent ModularCurve.NodeLocalized.charZero_fieldOver ModularCurve.NodeLocalized.algebraFieldOver ModularCurve.NodeLocalized.charZero_laurentSeries_algClosure AlgebraicCurve.instHasLocalResidue_of_hasCanonicalLocalResidueK AlgebraicCurve.instHasCanonicalLocalResidueK_of_hasCanonicalLocalResidueKStar AlgebraicCurve.Place.kw_ffgc_finiteDimensional_adicCompletion instAlgebraSubtypeMemValuationSubring_definitions AlgebraicCurve.Place.kw_ffgc_isScalarTower_integersIntegersCompletion ModularCurve.KwF4gRRTate.instAlgebraKAdicCompletionIntegers AlgebraicCurve.Place.kw_ffgc_continuousSMul_adicCompletionComap AlgebraicCurve.Place.kw_ffgc_isScalarTower_integersCompletionCompletion IsDedekindDomain.HeightOneSpectrum.adicCompletion.instIsDiscreteValuationRingSubtypeMemValuationSubringAdicCompletionIntegers_definitions IsDedekindDomain.HeightOneSpectrum.adicCompletion.instDimensionLEOneSubtypeMemValuationSubringAdicCompletionIntegers_definitions IsDedekindDomain.HeightOneSpectrum.instLiesOverSubtypeAdicCompletionMemValuationSubringAdicCompletionIntegersCompletionIdealAsIdeal IsDedekindDomain.HeightOneSpectrum.adicCompletion.instIsPrincipalIdealRingSubtypeMemValuationSubringAdicCompletionIntegers_definitions IsDedekindDomain.HeightOneSpectrum.adicCompletion.instIsDiscreteValuationRingSubtypeMemSubringIntegerWithZeroMultiplicativeInt_definitions IsDedekindDomain.HeightOneSpectrum.instIsRankOneDiscreteWithZeroMultiplicativeIntAdicCompletionV_definitions
attribute [-instance] AlgebraicCurve.instHasCanonicalLocalResidueK AlgebraicCurve.Place.instAlgebra_restrictResidueField AlgebraicCurve.Place.instIsScalarTower_restrictResidueField AlgebraicCurve.instHasLocalResidue AlgebraicCurve.HasSeparableResidue.of_perfectField_of_isCurveOver AlgebraicCurve.HasSeparableResidue.of_perfectField AlgebraicCurve.Place.instIsLocalHom_restrictSubringHom AlgebraicCurve.instHasCanonicalLocalResidueKStar ModularCurve.KwNo6Pin.isLocalRing_completion ModularCurve.instAlgebraJLineBar ModularCurve.instModuleJLineBar WeierstrassCurve.Affine.instIsScalarTowerPolynomialRatFuncFunctionField_definitions WeierstrassCurve.Affine.instAlgebraRatFuncFunctionField_definitions WeierstrassCurve.Affine.instIsScalarTowerRatFuncFunctionField_definitions WeierstrassCurve.Affine.CoordinateRing.moduleFinite WeierstrassCurve.Affine.instDecidableEqFunctionField WeierstrassCurve.Affine.CoordinateRing.isIntegral ModularCurve.TatePoint.instIsElliptic_nearCurve ModularCurve.B3.instIsElliptic_goodModel instFieldLaurentSeriesAlgClosureRat instAlgebraModularFunctionFieldBar ModularCurve.PlaceSpecialization.LevelOneProlongationPair.instAlgebraResidueFieldSubtypeMemValuationSubringGaussBaseResOne ModularCurve.PlaceSpecialization.LevelOneProlongationPair.algGaussBase instAlgebraModularFunctionFieldFullC ModularCurve.PlaceSpecialization.LevelOneProlongationPair.instAlgebraSubtypeMemValuationSubringGaussBaseResOne ModularCurve.PlaceSpecialization.LevelOneProlongationPair.instAlgebraSubtypeMemValuationSubringGaussBaseResTwo instFieldModularFunctionFieldC ModularCurve.PlaceSpecialization.LevelOneProlongationPair.isScalarTower_resOne instFieldLaurentSeries' ModularCurve.PlaceSpecialization.LevelOneProlongationPair.isScalarTower_resTwo instModuleModularFunctionFieldBar ModularCurve.PlaceSpecialization.LevelOneProlongationPair.isLocalHom_resBase₁ instAlgebraModularFunctionFieldC ModularCurve.PlaceSpecialization.LevelOneProlongationPair.isLocalHom_constToGaussBase ModularCurve.PlaceSpecialization.LevelOneProlongationPair.instFieldResOne instFieldModularFunctionFieldBar ModularCurve.PlaceSpecialization.LevelOneProlongationPair.instAlgebraResidueFieldSubtypeMemValuationSubringGaussBaseResTwo ModularCurve.PlaceSpecialization.LevelOneProlongationPair.instFieldResTwo instFieldModularFunctionFieldFullC ModularCurve.PlaceSpecialization.LevelOneProlongationPair.isScalarTower_gaussBase
attribute [-instance] instAlgebraLaurentSeriesAlgClosureRat ModularCurve.PlaceSpecialization.LevelOneProlongationPair.isLocalHom_resBase₂ ModularCurve.PlaceSpecialization.LevelOneProlongationPair.algResidueConst instCommRingModularFunctionFieldBar
attribute [-simp] AlgebraicCurve.RationalFunctionField.placeEquivOption_placeInfty AlgebraicCurve.RationalFunctionField.placeEquivOption_symm_some AlgebraicCurve.RationalFunctionField.placeEquivOption_placeOfPoint AlgebraicCurve.RationalFunctionField.placeEquivOption_symm_none AlgebraicCurve.GaussReduction.constToGauss_coe AlgebraicCurve.ComponentChart.ofConstantReductionNodes_dom AlgebraicCurve.ComponentChart.ofConstantReductionNodes_placeMap AlgebraicCurve.ComponentChart.ofConstantReductionNodes_nodes AlgebraicCurve.ComponentChart.ofConstantReductionNodes_residue AlgebraicCurve.ComponentChart.ofConstantReductionNodes_integers ModularCurve.evalAtJqN_X ModularCurve.qTwistFun_coeff ModularCurve.swapBivar_C_X ModularCurve.PhiGen.cosetA_succ ModularCurve.qTwist_coeff ModularCurve.PhiGen.cosetB_zero ModularCurve.PhiGen.cosetA_zero ModularCurve.qTwist_single ModularCurve.swapBivar_X ModularCurve.aeval_toRingHom_X ModularCurve.PhiGen.cosetB_succ ModularForm.val_heckeDiagMatrix ModularForm.heckeU_zero ModularForm.heckeU_zero_left ModularForm.heckeT_zero ModularForm.val_heckeMatrix ModularForm.heckeMatrix_zero ModularForm.heckeT_zero_left ModularForm.heckeDiagMatrix_zero ModularForm.val_upperTriangularGL AlgebraicCurve.Place.placeOfPrime_toValuationSubring AlgebraicCurve.Place.mem_fiberOver AlgebraicCurve.Place.fiberEquiv_symm_apply AlgebraicCurve.Place.fiberEquiv_apply AlgebraicCurve.Place.centerHeightOneSpectrum_asIdeal compl₂EDSAux_neg_two compl₂EDSAux_zero WeierstrassCurve.ωe_zero WeierstrassCurve.Univ.pointedCurve_a₁ WeierstrassCurve.Univ.polyToField_polynomial
attribute [-simp] WeierstrassCurve.Coeff.A₁.sizeOf_spec compl₂EDS_zero compl₂EDS_one WeierstrassCurve.Univ.Affine.smulY_zero Param.C.sizeOf_spec EllSequence.redInvarDenom_zero compl₂EDSAux_two compl₂EDSAux_neg_one compl₂EDSAux_one WeierstrassCurve.Coeff.A₆.sizeOf_spec WeierstrassCurve.ψc_neg WeierstrassCurve.Univ.Affine.smulY_one WeierstrassCurve.Univ.Affine.smulX_one WeierstrassCurve.Coeff.A₂.sizeOf_spec WeierstrassCurve.Univ.pointedCurve_a₄ compl₂EDS_neg WeierstrassCurve.Univ.pointedCurve_a₃ EllSequence.redInvarDenom_two WeierstrassCurve.Univ.pointedCurve_a₆ Param.D.sizeOf_spec WeierstrassCurve.ωe_one WeierstrassCurve.Univ.Affine.smulX_zero WeierstrassCurve.Coeff.A₃.sizeOf_spec EllSequence.redInvarDenom_one WeierstrassCurve.Coeff.A₄.sizeOf_spec WeierstrassCurve.Univ.pointedCurve_a₂ Param.B.sizeOf_spec compl₂EDS_two ModularCurve.eisensteinNumerator_nineteen ModularCurve.eisensteinNumerator_seventeen ModularCurve.eisensteinNumerator_eleven ModularCurve.eisensteinNumerator_five ModularCurve.eisensteinNumerator_seven ModularCurve.eisensteinNumerator_twentythree ModularCurve.eisensteinNumerator_thirteen ModularCurve.constantCoeff_dedekindEtaUnitQ ModularCurve.tateLaurent_a₆ ModularCurve.tatePowerSeries_a₄ ModularCurve.tatePowerSeries_a₆ ModularCurve.tateLaurent_a₄
attribute [-simp] ModularCurve.tatePowerSeries_a₁ ModularCurve.tatePowerSeries_a₂ ModularCurve.tatePowerSeries_a₃ ModularCurve.tateUnivCurve_a₂ ModularCurve.tateUnivCurve_a₃ ModularCurve.tateUnivCurve_a₆ ModularCurve.nonToricPoint_fst ModularCurve.toricPoint_snd ModularCurve.tateUnivCurve_a₁ ModularCurve.nonToricPoint_snd ModularCurve.tateUnivCurve_a₄ ModularCurve.toricPoint_fst TateCurve.curve_a₂ TateCurve.b_one TateCurve.curve_a₁ TateCurve.term_zero TateCurve.curve_a₆ TateCurve.curve_a₄ TateCurve.curve_a₃ TateCurve.yfun_zero TateCurve.xfun_zero TateCurve.yTerm_zero TateCurve.xTerm_zero TateCurve.xCoeffFull_succ TateCurve.a₆Coeff_zero TateCurve.a₄Coeff_succ TateCurve.a₄Coeff_zero TateCurve.cauchyMul_zero TateCurve.a₆Coeff_succ TateCurve.yCoeffFull_succ TateCurve.xCoeffFull_zero TateCurve.yCoeffFull_zero TateCurve.cauchyMulInt_zero TateCurve.cauchyMulInt3_zero TateCurve.tent_one TateCurve.Gz_zero TateCurve.cauchyMulInt_one TateCurve.tent_zero TateCurve.Fz_zero FLT.DivisorConvolution.sigma_zero_right
attribute [-simp] FLT.DivisorConvolution.sigma_one_right FLT.DivisorConvolution.sigmaConv_one FLT.DivisorConvolution.sigmaConv_zero ModularCurve.coe_towerInclBar ModularCurve.coe_towerSubstBar ModularCurve.NodeLocalized.coe_modularEvalAt ModularCurve.ProjectiveLine.map_mk ModularCurve.LambdaModularPolynomialData.mk.sizeOf_spec ModularCurve.LambdaModularPolynomialData.mk.injEq ModularCurve.reductionDivAlong_apply ModularCurve.coe_reductionDegZeroAlong AlgebraicCurve.Pic.baseChange_mk AlgebraicCurve.Place.forgetConstants_toValuationSubring AlgebraicCurve.Place.constantFieldEquiv_symm_apply AlgebraicCurve.Place.ord_forgetConstants AlgebraicCurve.Place.extendConstants_toValuationSubring AlgebraicCurve.Place.constantFieldEquiv_apply_toValuationSubring AlgebraicCurve.Place.mem_fiberConstants AlgebraicCurve.Place.restrictConstants_toValuationSubring AlgebraicCurve.Place.differentialCoeff_zero AlgebraicCurve.Place.differentialCoeff_dCoord AlgebraicCurve.mulAdele_apply AlgebraicCurve.residuePairing_apply_coe AlgebraicCurve.mem_adeleBdd AlgebraicCurve.weilSmul_one AlgebraicCurve.diagonalHom_apply AlgebraicCurve.weilSmul_apply AlgebraicCurve.adeleSpaceMul_coe AlgebraicCurve.mulAdele_one AlgebraicCurve.Place.CanonicalLocalResidueDataK.mk.sizeOf_spec AlgebraicCurve.Place.CanonicalLocalResidueDataK.mk.injEq AlgebraicCurve.adeleSingle_coe AlgebraicCurve.kaehlerResidueTermKFam_apply AlgebraicCurve.Place.LocalResidueData.mk.injEq AlgebraicCurve.Place.LocalResidueData.mk.sizeOf_spec AlgebraicCurve.Place.kw_ffgc_adicCompletionComapIntegers_coe AlgebraicCurve.Place.CanonicalLocalResidueDataS.mk.sizeOf_spec AlgebraicCurve.Place.mem_simplePoleSubmodule AlgebraicCurve.Place.coe_uniformizerSubring ModularCurve.Lg37.Lg37CompletionSection.mk.injEq
attribute [-simp] AlgebraicCurve.Place.CoefficientFieldSection.mk.injEq AlgebraicCurve.Place.CanonicalLocalResidueDataS.mk.injEq ModularCurve.Lg37.Lg37CompletionSection.mk.sizeOf_spec AlgebraicCurve.Place.CoefficientFieldSection.mk.sizeOf_spec AlgebraicCurve.Place.poleSubmodule_one AlgebraicCurve.Place.mem_poleSubmodule HahnSeries.ramScale_apply AlgebraicCurve.TranscendenceTower.mk.sizeOf_spec AlgebraicCurve.IntegralBasisInLSpace.mk.injEq AlgebraicCurve.TranscendenceTower.mk.injEq AlgebraicCurve.PoleDivisorPackage.mk.sizeOf_spec AlgebraicCurve.IntegralBasisInLSpace.mk.sizeOf_spec AlgebraicCurve.PoleDivisorPackage.mk.injEq ModularCurve.cuspCount_one WeierstrassCurve.veluWSum_empty WeierstrassCurve.veluQuotient_a₁ WeierstrassCurve.veluQuotient_a₃ WeierstrassCurve.veluQuotient_empty WeierstrassCurve.veluTSum_empty WeierstrassCurve.veluQuotient_a₂ WeierstrassCurve.Affine.Point.coordsOrZero_some WeierstrassCurve.Affine.Point.coordsOrZero_zero WeierstrassCurve.Affine.IsogenyEndDatum.mk.injEq WeierstrassCurve.Affine.IsogenyHomDatum.mk.sizeOf_spec WeierstrassCurve.Affine.IsogenyHomDatum.mk.injEq WeierstrassCurve.Affine.IsogenyEndDatum.mk.sizeOf_spec AlgebraicCurve.Pic0.coe_pushforwardAlongDegZero WeierstrassCurve.Affine.pointMapOfPushforward_apply WeierstrassCurve.Affine.pointClass_zero WeierstrassCurve.Affine.pic0ToPoint_pointClass WeierstrassCurve.Affine.deg_placeOfPoint WeierstrassCurve.Affine.coe_pointDivisor WeierstrassCurve.Affine.pointEquivPlace_symm_placeOfPoint WeierstrassCurve.Affine.pointEquivPlace_apply WeierstrassCurve.Affine.genusOnePic0Equiv_symm_apply WeierstrassCurve.Affine.pointDivisor_zero WeierstrassCurve.Affine.pic0ToPoint_mk WeierstrassCurve.Affine.divisorSum_single WeierstrassCurve.Affine.genusOnePic0Equiv_apply PeriodPair.weierstrassCurve_a₆
attribute [-simp] PeriodPair.weierstrassCurve_a₃ PeriodPair.weierstrassCurve_a₁ PeriodPair.ofTau_ω₂ PeriodPair.scale_ω₂ PeriodPair.ofTau_ω₁ PeriodPair.toPoint_zero PeriodPair.toPoint_of_mem PeriodPair.weierstrassCurve_a₂ PeriodPair.ofTau_lattice PeriodPair.scale_ω₁ PeriodPair.weierstrassCurve_a₄ WeierstrassCurve.Affine.ratFuncToFunctionField_algebraMap WeierstrassCurve.Affine.pointHom_mk_C_C WeierstrassCurve.Affine.Point.yc_some WeierstrassCurve.Affine.Point.xc_some WeierstrassCurve.Affine.pointPull_algebraMap WeierstrassCurve.Affine.pointHom_mk_C_X WeierstrassCurve.Affine.pointHom_mk_Y WeierstrassCurve.Affine.placeOf_asIdeal WeierstrassCurve.veluY_empty WeierstrassCurve.veluX_empty AddMonoid.End.DualEndData.symm_trace AddMonoid.End.dualEndData_intCast_norm AddMonoid.End.DualEndData.ofCharPoly_norm AddMonoid.End.DualEndData.mk.sizeOf_spec AddMonoid.End.DualEndData.mk.injEq AddMonoid.End.DualEndData.ofCharPoly_dual AddMonoid.End.dualEndData_intCast_dual AddMonoid.End.DualEndData.intLinComb_norm AddMonoid.End.DualEndData.ofCharPoly_trace AddMonoid.End.DualEndData.intLinComb_dual AddMonoid.End.DualEndData.symm_dual AddMonoid.End.DualEndData.intLinComb_trace AddMonoid.End.dualEndData_intCast_trace AddMonoid.End.DualEndData.symm_norm HahnSeries.coeff_hahnTwist ModularCurve.B3.cycOfCongr_apply_coe ModularCurve.B3.cycOfTorsionBy_symm_apply_coe ModularCurve.B3.redPoint_zero ModularCurve.B3.pointAddEquivOfEq_rfl
attribute [-simp] ModularCurve.B3.vcAddEquiv_apply ModularCurve.B3.scaleAddEquiv_apply ModularCurve.B3.cycOfTorsionBy_apply_coe ModularCurve.B3.val_inv_sU ModularCurve.B3.val_sU ModularCurve.B3.resO_apply ModularCurve.HahnSpecialise.coe_specialiseCycSub CycSubOf.coe_map ModularCurve.HahnSpecialise.algebraMap_Qbar_apply ModularCurve.HahnSpecialise.resH_apply ModularCurve.HahnSpecialise.liftModel_map_subtype ModularCurve.HahnSpecialise.specialise_zero ModularCurve.toRingAut_coeffSemilinearAut ModularCurve.baseAut_arithFrobC_apply ModularCurve.coe_coeffRingAut_apply ModularCurve.baseAut_coeffSemilinearAut ModularCurve.PlaceSpecialization.LevelOneProlongationPair.coe_gaussOrderToIntegers₂ ModularCurve.PlaceSpecialization.LevelOneProlongationPair.coe_gaussOrderToIntegers₁ ModularCurve.PlaceSpecialization.LevelOneProlongationPair.coe_toIntegers₁ ModularCurve.PlaceSpecialization.LevelOneProlongationPair.coe_constToGaussBase ModularCurve.PlaceSpecialization.LevelOneProlongationPair.coe_toIntegers₂
set_option autoImplicit false

namespace P2MZX5

p2m_open "AlgebraicCurve ModularCurve~jBar Polynomial IsLocalRing"

section PlaceFacts

variable {K F : Type*} [Field K] [Field F] [Algebra K F]

end PlaceFacts

section JLine

variable (k : Type*) [Field k] [DecidableEq k]

noncomputable abbrev jB : ↥(modularFunctionFieldC k 1) := ⟨jqModC k, jqModC_mem k 1⟩

theorem ratFuncEquiv_algebraMap (Q : k[X]) :
    (ratFuncEquivCharLOneC k).toRingEquiv (algebraMap k[X] (RatFunc k) Q) = aeval (jB k) Q := by
  apply Subtype.ext
  change ((IntermediateField.equivOfEq (modularFunctionFieldC_one k).symm
      (RatFunc.algEquivOfTranscendental (jqModC k) _
        (algebraMap (Polynomial k) (RatFunc k) Q)) :
          ↥(modularFunctionFieldC k 1)) : LaurentSeries k) = _
  have hcoe : ∀ (h : IntermediateField.adjoin k {jqModC k} = modularFunctionFieldC k 1)
      (x : ↥(IntermediateField.adjoin k {jqModC k})),
      ((IntermediateField.equivOfEq h x : ↥(modularFunctionFieldC k 1)) : LaurentSeries k)
        = (x : LaurentSeries k) := fun _ _ => rfl
  rw [hcoe, RatFunc.algEquivOfTranscendental_algebraMap]
  have e1 : (((aeval (IntermediateField.AdjoinSimple.gen k (jqModC k)) Q :
      ↥(IntermediateField.adjoin k {jqModC k})) : LaurentSeries k)) = aeval (jqModC k) Q := by
    rw [show (((aeval (IntermediateField.AdjoinSimple.gen k (jqModC k)) Q :
        ↥(IntermediateField.adjoin k {jqModC k})) : LaurentSeries k))
        = (IntermediateField.val _) (aeval (IntermediateField.AdjoinSimple.gen k (jqModC k)) Q) from rfl,
      ← Polynomial.aeval_algHom_apply]
    rfl
  have e2 : (((aeval (jB k) Q : ↥(modularFunctionFieldC k 1)) : LaurentSeries k)) = aeval (jqModC k) Q := by
    rw [show (((aeval (jB k) Q : ↥(modularFunctionFieldC k 1)) : LaurentSeries k))
        = (IntermediateField.val _) (aeval (jB k) Q) from rfl, ← Polynomial.aeval_algHom_apply]
    rfl
  exact e1.trans e2.symm

theorem ord_charLGeomPlaceOfPoint_aeval (a : k) (Q : k[X]) (hQ : Q ≠ 0) :
    (charLGeomPlaceOfPoint k a).ord (aeval (jB k) Q) = Q.rootMultiplicity a := by
  have hplace : charLGeomPlaceOfPoint k a
      = Place.congrRingEquiv (ratFuncEquivCharLOneC k).toRingEquiv
          (fun x => (ratFuncEquivCharLOneC k).commutes x) (RationalFunctionField.placeOfPoint k a) := rfl
  rw [hplace, ← ratFuncEquiv_algebraMap, Place.ord_congrRingEquiv,
    RationalFunctionField.ord_placeOfPoint_algebraMap a hQ]

theorem aeval_jB_ne_zero (Q : k[X]) (hQ : Q ≠ 0) : aeval (jB k) Q ≠ 0 := by
  intro h
  apply hQ
  have h' : aeval (jqModC k) Q = 0 := by
    have := congrArg (IntermediateField.val (modularFunctionFieldC k 1)) h
    rw [← Polynomial.aeval_algHom_apply, map_zero] at this
    exact this
  exact (transcendental_iff.mp (transcendental_jqModC k)) Q h'

end JLine

end P2MZX5

namespace P2MZX5

open Finset Polynomial

variable {K : Type*} [CommRing K] {ι : Type*} [Fintype ι]

section Rows

variable (P : ι → K[X]) (c d : ι → K)
  (hc : ∑ i, c i • P i = 1) (hd : ∑ i, d i • P i = X)

end Rows

end P2MZX5

namespace P2MZX5H

p2m_open "AlgebraicCurve ModularCurve~jBar Polynomial IsLocalRing P2MW.S_ModularCurve_MultCovering_FamData_t_zeroChart_of_orth.P2MZX5"

variable (k : Type*) [Field k] [DecidableEq k]

variable {k}
variable {ι' : Type*} (res : ι' → ↥(modularFunctionFieldC k 1)) (P : ι' → k[X]) (S : k[X]) (hS : S ≠ 0)
  (hres : ∀ i, res i * aeval (jB k) S = aeval (jB k) (P i))

end P2MZX5H

namespace P2MZX5H

p2m_open "AlgebraicCurve ModularCurve~jBar Polynomial IsLocalRing P2MW.S_ModularCurve_MultCovering_FamData_t_zeroChart_of_orth.P2MZX5"

variable {k : Type*} [Field k] [DecidableEq k]
variable {ι' : Type*} (res : ι' → ↥(modularFunctionFieldC k 1)) (P : ι' → k[X]) (S : k[X]) (hS : S ≠ 0)
  (hres : ∀ i, res i * aeval (jB k) S = aeval (jB k) (P i))

end P2MZX5H

namespace P2MZX5

p2m_open "AlgebraicCurve ModularCurve~jBar Polynomial IsLocalRing"

section Infty

variable (k : Type*) [Field k] [DecidableEq k] [DecidableEq (RatFunc k)]

noncomputable abbrev vInf : Place k ↥(modularFunctionFieldC k 1) :=
  charLGeomPlaceEquiv k (RationalFunctionField.placeInfty k)

theorem ord_vInf_aeval (Q : k[X]) (hQ : Q ≠ 0) :
    (vInf k).ord (aeval (jB k) Q) = -(Q.natDegree : ℤ) := by
  have hplace : vInf k
      = Place.congrRingEquiv (ratFuncEquivCharLOneC k).toRingEquiv
          (fun x => (ratFuncEquivCharLOneC k).commutes x) (RationalFunctionField.placeInfty k) := rfl
  rw [hplace, ← ratFuncEquiv_algebraMap, Place.ord_congrRingEquiv,
    RationalFunctionField.ord_placeInfty_algebraMap hQ]

end Infty

end P2MZX5

namespace P2MZX5

p2m_open "AlgebraicCurve ModularCurve~jBar Polynomial IsLocalRing Finset"

section ImmInfty

variable {K : Type*} [CommRing K] {ι : Type*} [Fintype ι]

end ImmInfty

section ImmInfty2

variable (k : Type*) [Field k] [DecidableEq k] [DecidableEq (RatFunc k)]
variable {ι' : Type*} [Fintype ι']

end ImmInfty2

end P2MZX5

namespace P2MZX5G

open AlgebraicCurve IsLocalRing

variable {L F Fbar : Type*} [Field L] [Field F] [Algebra L F] [Field Fbar]
  {A : ValuationSubring L} [Algebra (ResidueField A) Fbar]

end P2MZX5G

namespace P2MZX5C

p2m_open "AlgebraicCurve ModularCurve~jBar Polynomial IsLocalRing P2MW.S_ModularCurve_MultCovering_FamData_t_zeroChart_of_orth.P2MZX5 P2MW.S_ModularCurve_MultCovering_FamData_t_zeroChart_of_orth.P2MZX5H P2MW.S_ModularCurve_MultCovering_FamData_t_zeroChart_of_orth.P2MZX5G"

set_option synthInstance.maxHeartbeats 1600000 in

noncomputable scoped instance instAlgebraFbar37 (A : ValuationSubring (AlgebraicClosure ℚ)) :
    Algebra (ResidueField ↥A) ↥(modularFunctionFieldC (ResidueField ↥A) 1) := inferInstance

set_option synthInstance.maxHeartbeats 1600000

variable {A : ValuationSubring (AlgebraicClosure ℚ)}
  [DecidableEq (ResidueField ↥A)] [DecidableEq (RatFunc (ResidueField ↥A))]
  {F : Type*} [Field F] [Algebra (AlgebraicClosure ℚ) F]

variable (C : ComponentChart A F ↥(modularFunctionFieldC (ResidueField ↥A) 1)) {r : ℕ} (t' : Fin r → F) (hint : ∀ i, t' i ∈ C.integers)
  (P : Fin r → (ResidueField ↥A)[X]) (S : (ResidueField ↥A)[X]) (hS : S ≠ 0)
  (hres : ∀ i, C.residue ⟨t' i, hint i⟩ * aeval (jB (ResidueField ↥A)) S = aeval (jB (ResidueField ↥A)) (P i))

end P2MZX5C
p2m_reactivate "P2MW.S_ModularCurve_MultCovering_FamData_t_zeroChart_of_orth.P2MZX5C"

namespace P2MZX5MC

p2m_open "AlgebraicCurve ModularCurve~jBar ModularCurve.MultCovering Polynomial IsLocalRing P2MW.S_ModularCurve_MultCovering_FamData_t_zeroChart_of_orth.P2MZX5 P2MW.S_ModularCurve_MultCovering_FamData_t_zeroChart_of_orth.P2MZX5H P2MW.S_ModularCurve_MultCovering_FamData_t_zeroChart_of_orth.P2MZX5G P2MW.S_ModularCurve_MultCovering_FamData_t_zeroChart_of_orth.P2MZX5C"

variable {p : ℕ} [Fact p.Prime] {A : ValuationSubring (AlgebraicClosure ℚ)}
  [DecidableEq (ResidueField ↥A)] [DecidableEq (RatFunc (ResidueField ↥A))] [CharP (ResidueField ↥A) p]
  (Γ : ChartCtx p A)

noncomputable def ssSharp : (ResidueField ↥A)[X] := ∏ e : Fin (mAnnuli p), (X - C (ssValue Γ e ^ p))

theorem mem_zeroChart_nodes_iff' (x : Place (ResidueField ↥A) ↥(modularFunctionFieldC (ResidueField ↥A) 1)) :
    x ∈ (zeroChart Γ).nodes ↔ ∃ a ∈ ssJSet p (ResidueField ↥A), charLGeomPlaceOfPoint (ResidueField ↥A) a = x := by
  show x ∈ (infChart Γ).nodes ↔ _
  exact (Γ.hWn x).trans (Γ.supply.mem_ssPlaces_iff x)

theorem ssValue_pow_injective : Function.Injective fun e : Fin (mAnnuli p) => ssValue Γ e ^ p := by
  intro e e' h
  apply ssValue_injective Γ
  exact frobenius_inj (ResidueField ↥A) p h

section Xi

variable {r : ℕ} (t' : Fin r → ↥(modularFunctionFieldBar (1 * p))) (hint : ∀ i, t' i ∈ (zeroChart Γ).integers)
  (P : Fin r → (ResidueField ↥A)[X])
  (hres : ∀ i, (zeroChart Γ).residue ⟨t' i, hint i⟩ * aeval (jB (ResidueField ↥A)) (ssSharp Γ)
    = aeval (jB (ResidueField ↥A)) (P i))

end Xi
p2m_reactivate "P2MW.S_ModularCurve_MultCovering_FamData_t_zeroChart_of_orth.P2MZX5C"

end P2MZX5MC
p2m_reactivate "P2MW.S_ModularCurve_MultCovering_FamData_t_zeroChart_of_orth.P2MZX5C"

namespace P2MZX5MC

p2m_open "AlgebraicCurve ModularCurve~jBar ModularCurve.MultCovering Polynomial IsLocalRing P2MW.S_ModularCurve_MultCovering_FamData_t_zeroChart_of_orth.P2MZX5 P2MW.S_ModularCurve_MultCovering_FamData_t_zeroChart_of_orth.P2MZX5H P2MW.S_ModularCurve_MultCovering_FamData_t_zeroChart_of_orth.P2MZX5G P2MW.S_ModularCurve_MultCovering_FamData_t_zeroChart_of_orth.P2MZX5C"

section Bridge
variable {p : ℕ} [Fact p.Prime] {A : ValuationSubring (AlgebraicClosure ℚ)}
  [DecidableEq (ResidueField ↥A)] [CharP (ResidueField ↥A) p] (Γ : ChartCtx p A)

theorem ssPolyBarZero_eq_aeval : ssPolyBarZero Γ = aeval (jB (ResidueField ↥A)) (ssSharp Γ) := by
  unfold ssPolyBarZero ssSharp
  rw [_root_.map_prod]
  refine Finset.prod_congr rfl fun e _ => ?_
  rw [Polynomial.aeval_sub, Polynomial.aeval_X, Polynomial.aeval_C]

end Bridge
p2m_reactivate "P2MW.S_ModularCurve_MultCovering_FamData_t_zeroChart_of_orth.P2MZX5C"

section D3
variable (p : ℕ) [Fact p.Prime] (hp5 : 5 ≤ p) (A : ValuationSubring (AlgebraicClosure ℚ)) (hA : A.LiesOverPrime p)
  [DecidableEq (ResidueField ↥A)] [DecidableEq (RatFunc (ResidueField ↥A))] [CharP (ResidueField ↥A) p]
  (Γ : ChartCtx p A) {r : ℕ} (Φ : FamCtx p r) (hw : ∀ e, ssValue Γ e ≠ 0 ∧ ssValue Γ e ≠ 1728)

end D3
p2m_reactivate "P2MW.S_ModularCurve_MultCovering_FamData_t_zeroChart_of_orth.P2MZX5C"

end P2MZX5MC
p2m_reactivate "P2MW.S_ModularCurve_MultCovering_FamData_t_zeroChart_of_orth.P2MZX5C"

namespace P2MZX5A

p2m_open "AlgebraicCurve ModularCurve~jBar Polynomial IsLocalRing P2MW.S_ModularCurve_MultCovering_FamData_t_zeroChart_of_orth.P2MZX5 P2MW.S_ModularCurve_MultCovering_FamData_t_zeroChart_of_orth.P2MZX5H"

variable {k : Type*} [Field k] [IsAlgClosed k] [DecidableEq k] [DecidableEq (RatFunc k)]

noncomputable def nodePoly {m : ℕ} (a : Fin m → k) : k[X] := ∏ e : Fin m, (X - C (a e))

theorem nodePoly_ne_zero {m : ℕ} (a : Fin m → k) : nodePoly a ≠ 0 :=
  Finset.prod_ne_zero_iff.mpr fun e _ => X_sub_C_ne_zero _

theorem prod_image_eq_aeval_nodePoly {m : ℕ} (a : Fin m → k) (ha : Function.Injective a) :
    (∏ b ∈ Finset.image a Finset.univ, (jB k - algebraMap k ↥(modularFunctionFieldC k 1) b))
      = aeval (jB k) (nodePoly a) := by
  rw [Finset.prod_image (fun x _ y _ h => ha h), nodePoly, _root_.map_prod]
  refine Finset.prod_congr rfl fun e _ => ?_
  rw [Polynomial.aeval_sub, Polynomial.aeval_X, Polynomial.aeval_C]

theorem aeval_jB_injective : Function.Injective (aeval (jB k) : k[X] → ↥(modularFunctionFieldC k 1)) := by
  intro Q Q' h
  have : aeval (jB k) (Q - Q') = 0 := by rw [Polynomial.aeval_sub, h, sub_self]
  by_contra hne
  exact aeval_jB_ne_zero k _ (sub_ne_zero.mpr hne) this

theorem exists_poly_of_orders {m : ℕ} (a : Fin m → k) (ha : Function.Injective a) (φ : ↥(modularFunctionFieldC k 1))
    (hnode : ∀ e, -1 ≤ (charLGeomPlaceOfPoint k (a e)).ord φ)
    (hreg : ∀ b : k, (∀ e, b ≠ a e) → 0 ≤ (charLGeomPlaceOfPoint k b).ord φ)
    (hinf : 0 ≤ (vInf k).ord φ) :
    ∃ Q : k[X], Q.natDegree ≤ m ∧ φ * aeval (jB k) (nodePoly a) = aeval (jB k) Q := by
  obtain ⟨Q, hQdeg, hQ⟩ := ModularCurve.exists_prod_mul_eq_aeval_of_forall_ord_nonneg_of_forall_neg_one_le_ord
    (Finset.image a Finset.univ) 0 φ
    (fun b hb => hreg b (fun e he => hb (Finset.mem_image.mpr ⟨e, Finset.mem_univ _, he.symm⟩)))
    (fun b hb => by
      obtain ⟨e, -, rfl⟩ := Finset.mem_image.mp hb
      exact hnode e)
    (by simpa using hinf)
  refine ⟨Q, ?_, ?_⟩
  · by_cases hQ0 : Q = 0
    · rw [hQ0, natDegree_zero]; exact Nat.zero_le _
    · have := hQdeg hQ0
      rw [Finset.card_image_of_injective _ ha, Finset.card_univ, Fintype.card_fin, zero_add] at this
      exact this
  · rw [mul_comm, ← prod_image_eq_aeval_nodePoly a ha]
    exact hQ

theorem mem_degreeLT_succ_of_natDegree_le {Q : k[X]} {m : ℕ} (h : Q.natDegree ≤ m) :
    Q ∈ Polynomial.degreeLT k (m + 1) :=
  Polynomial.mem_degreeLT.mpr ((Polynomial.degree_le_of_natDegree_le h).trans_lt
    (WithBot.coe_lt_coe.mpr (Nat.lt_succ_self m)))

set_option maxHeartbeats 3200000 in
set_option synthInstance.maxHeartbeats 800000 in

theorem exists_smith_block {m : ℕ} (a : Fin m → k) (ha : Function.Injective a)
    {r : ℕ} (hr : r = m + 1) (f : Fin r → ↥(modularFunctionFieldC k 1))
    (hnode : ∀ e l, -1 ≤ (charLGeomPlaceOfPoint k (a e)).ord (f l))
    (hreg : ∀ (b : k) l, (∀ e, b ≠ a e) → 0 ≤ (charLGeomPlaceOfPoint k b).ord (f l))
    (hinf : ∀ l, 0 ≤ (vInf k).ord (f l))
    (hLI : LinearIndependent k f)
    (hf0 : ∀ l : Fin r, (l : ℕ) = 0 → f l = 1) :
    ∃ P : Fin r → k[X],
      (∀ l, (P l).natDegree ≤ m) ∧
      LinearIndependent k P ∧
      (∀ Q : k[X], Q.natDegree ≤ m → Q ∈ Submodule.span k (Set.range P)) ∧
      (∀ l : Fin r, (l : ℕ) = 0 → P l = nodePoly a) ∧
      ∀ l, f l * aeval (jB k) (nodePoly a) = aeval (jB k) (P l) := by
  classical
  choose P hPdeg hP using fun l => exists_poly_of_orders a ha (f l) (fun e => hnode e l) (fun b hb => hreg b l hb) (hinf l)
  have hS := aeval_jB_ne_zero k _ (nodePoly_ne_zero a)

  have hLIP : LinearIndependent k P := by
    rw [linearIndependent_iff'] at hLI ⊢
    intro s g hsum i hi
    have h1 : aeval (jB k) (∑ j ∈ s, g j • P j) = 0 := by rw [hsum, map_zero]
    have h2 : (∑ j ∈ s, g j • f j) * aeval (jB k) (nodePoly a) = 0 := by
      rw [Finset.sum_mul]
      have : ∑ j ∈ s, g j • f j * aeval (jB k) (nodePoly a) = aeval (jB k) (∑ j ∈ s, g j • P j) := by
        rw [_root_.map_sum]
        refine Finset.sum_congr rfl fun j _ => ?_
        rw [smul_mul_assoc, hP j]
        exact (map_smul (aeval (jB k)) (g j) (P j)).symm
      rw [this, h1]
    have h3 : ∑ j ∈ s, g j • f j = 0 := by
      rcases mul_eq_zero.mp h2 with h | h
      · exact h
      · exact absurd h hS
    exact hLI s g h3 i hi
  refine ⟨P, hPdeg, hLIP, ?_, ?_, hP⟩
  ·
    intro Q hQ
    have hmem : ∀ l, P l ∈ Polynomial.degreeLT k (m + 1) := fun l => mem_degreeLT_succ_of_natDegree_le (hPdeg l)
    let P' : Fin r → ↥(Polynomial.degreeLT k (m + 1)) := fun l => ⟨P l, hmem l⟩
    have hLI' : LinearIndependent k P' := by
      apply LinearIndependent.of_comp (Polynomial.degreeLT k (m + 1)).subtype
      exact hLIP
    have hcard : Fintype.card (Fin r) = Module.finrank k ↥(Polynomial.degreeLT k (m + 1)) := by
      rw [Fintype.card_fin, (Polynomial.degreeLTEquiv k (m + 1)).finrank_eq, Module.finrank_fin_fun, hr]
    haveI : Nonempty (Fin r) := ⟨⟨0, by omega⟩⟩
    have htop : Submodule.span k (Set.range P') = ⊤ := hLI'.span_eq_top_of_card_eq_finrank hcard
    have hQmem : (⟨Q, mem_degreeLT_succ_of_natDegree_le hQ⟩ : ↥(Polynomial.degreeLT k (m + 1)))
        ∈ Submodule.span k (Set.range P') := by
      rw [htop]; exact Submodule.mem_top
    obtain ⟨c, hc⟩ := (Submodule.mem_span_range_iff_exists_fun k).mp hQmem
    have hc' : ∑ i, c i • P i = Q := by
      have h := congrArg Subtype.val hc
      rw [Submodule.coe_sum] at h
      simpa only [Submodule.coe_smul] using h
    exact (Submodule.mem_span_range_iff_exists_fun k).mpr ⟨c, hc'⟩
  ·
    intro l hl
    apply aeval_jB_injective
    rw [← hP l, hf0 l hl, one_mul]

end P2MZX5A
p2m_reactivate "P2MW.S_ModularCurve_MultCovering_FamData_t_zeroChart_of_orth.P2MZX5C"

namespace P2MZX5MC

p2m_open "AlgebraicCurve ModularCurve~jBar ModularCurve.MultCovering Polynomial IsLocalRing P2MW.S_ModularCurve_MultCovering_FamData_t_zeroChart_of_orth.P2MZX5 P2MW.S_ModularCurve_MultCovering_FamData_t_zeroChart_of_orth.P2MZX5H P2MW.S_ModularCurve_MultCovering_FamData_t_zeroChart_of_orth.P2MZX5A"

section Dock
variable (p : ℕ) [Fact p.Prime] (A : ValuationSubring (AlgebraicClosure ℚ))
  [DecidableEq (ResidueField ↥A)] [DecidableEq (RatFunc (ResidueField ↥A))] [CharP (ResidueField ↥A) p]
  (Γ : ChartCtx p A)

theorem vInf_not_mem_zeroChart_nodes : vInf (ResidueField ↥A) ∉ (zeroChart Γ).nodes := by
  intro hmem
  obtain ⟨a, -, hax⟩ := (mem_zeroChart_nodes_iff' Γ _).mp hmem
  have h1 : (charLGeomPlaceOfPoint (ResidueField ↥A) a).ord (aeval (jB (ResidueField ↥A)) (X - C a)) = 1 := by
    rw [ord_charLGeomPlaceOfPoint_aeval _ a _ (X_sub_C_ne_zero a), rootMultiplicity_X_sub_C_self]
    rfl
  have h2 : (vInf (ResidueField ↥A)).ord (aeval (jB (ResidueField ↥A)) (X - C a)) = -1 := by
    rw [ord_vInf_aeval _ _ (X_sub_C_ne_zero a), natDegree_X_sub_C]
    rfl
  rw [hax] at h1
  rw [h1] at h2
  exact absurd h2 (by norm_num)

theorem not_mem_nodes_of_forall_ne {b : ResidueField ↥A} (hb : ∀ e : Fin (mAnnuli p), b ≠ ssValue Γ e ^ p) :
    charLGeomPlaceOfPoint (ResidueField ↥A) b ∉ (zeroChart Γ).nodes := by
  intro hmem
  obtain ⟨a, ha, hax⟩ := (mem_zeroChart_nodes_iff' Γ _).mp hmem
  have hab : a = b := charLGeomPlaceOfPoint_injective (ResidueField ↥A) hax
  haveI : IsAlgClosed (ResidueField ↥A) := ValuationSubring.isAlgClosed_residueField A

  have hap : a ^ p ∈ ssJSet p (ResidueField ↥A) := (ModularCurve.pow_mem_ssJSet_iff_of_perfectField p a).mpr ha
  obtain ⟨e, he⟩ := exists_ssValue_eq Γ (a ^ p) hap
  apply hb e
  rw [he, ← pow_mul, ← sq, Γ.supply.pow_sq_eq_self_of_mem a ha, hab]

theorem zeroChart_smith_of_orders {r : ℕ} (D : FamData p r) (hr : r = mAnnuli p + 1)
    (hint : ∀ l, goodFamilyZero D l ∈ (zeroChart Γ).integers)
    (hZ2 : ∀ (e : Fin (mAnnuli p)) (l : Fin r),
      -1 ≤ (nodeSrc Γ e).ord ((zeroChart Γ).residue ⟨goodFamilyZero D l, hint l⟩))
    (hZ3 : ∀ (l : Fin r) (v : Place (ResidueField ↥A) ↥(modularFunctionFieldC (ResidueField ↥A) 1)),
      v ∉ (zeroChart Γ).nodes → 0 ≤ v.ord ((zeroChart Γ).residue ⟨goodFamilyZero D l, hint l⟩))
    (hZ5 : LinearIndependent (ResidueField ↥A) (fun l => (zeroChart Γ).residue ⟨goodFamilyZero D l, hint l⟩))
    (h0 : ∀ l : Fin r, (l : ℕ) = 0 → (zeroChart Γ).residue ⟨goodFamilyZero D l, hint l⟩ = 1) :
    ∃ P : Fin r → Polynomial (ResidueField ↥A),
      (∀ l, (P l).natDegree ≤ mAnnuli p) ∧
      LinearIndependent (ResidueField ↥A) P ∧
      (∀ Q : Polynomial (ResidueField ↥A), Q.natDegree ≤ mAnnuli p →
        Q ∈ Submodule.span (ResidueField ↥A) (Set.range P)) ∧
      (∀ l : Fin r, (l : ℕ) = 0 →
        P l = ∏ e : Fin (mAnnuli p), (Polynomial.X - Polynomial.C (ssValue Γ e ^ p))) ∧
      ∀ l, (zeroChart Γ).residue ⟨goodFamilyZero D l, hint l⟩ * ssPolyBarZero Γ
        = Polynomial.aeval (jBar (ResidueField ↥A)) (P l) := by
  haveI : IsAlgClosed (ResidueField ↥A) := ValuationSubring.isAlgClosed_residueField A
  obtain ⟨P, h1, h2, h3, h4, h5⟩ := exists_smith_block (fun e => ssValue Γ e ^ p) (ssValue_pow_injective Γ) hr
    (fun l => (zeroChart Γ).residue ⟨goodFamilyZero D l, hint l⟩)
    (fun e l => hZ2 e l)
    (fun b l hb => hZ3 l _ (not_mem_nodes_of_forall_ne p A Γ hb))
    (fun l => hZ3 l _ (vInf_not_mem_zeroChart_nodes p A Γ))
    hZ5 h0
  refine ⟨P, h1, h2, h3, h4, fun l => ?_⟩
  rw [ssPolyBarZero_eq_aeval]
  exact h5 l

end Dock
p2m_reactivate "P2MW.S_ModularCurve_MultCovering_FamData_t_zeroChart_of_orth.P2MZX5C"

end P2MZX5MC
p2m_reactivate "P2MW.S_ModularCurve_MultCovering_FamData_t_zeroChart_of_orth.P2MZX5C"

namespace P2MZX5MC

p2m_open "AlgebraicCurve ModularCurve~jBar ModularCurve.MultCovering Polynomial IsLocalRing"

theorem residue_goodFamilyZero_eq_one {p : ℕ} [Fact p.Prime] {A : ValuationSubring (AlgebraicClosure ℚ)}
    [DecidableEq (ResidueField ↥A)] [CharP (ResidueField ↥A) p] (Γ : ChartCtx p A)
    {r : ℕ} (D : FamData p r) (hzero : ∀ l : Fin r, (l : ℕ) = 0 → D.t l = 1)
    (hexp0 : ∀ l : Fin r, (l : ℕ) = 0 → hasseExp D l = 0)
    (hint : ∀ l, goodFamilyZero D l ∈ (zeroChart Γ).integers) :
    ∀ l : Fin r, (l : ℕ) = 0 → (zeroChart Γ).residue ⟨goodFamilyZero D l, hint l⟩ = 1 := by
  intro l hl
  have h1 : goodFamilyZero D l = 1 := by
    unfold goodFamilyZero
    rw [hexp0 l hl, hzero l hl, pow_zero, map_one, inv_one]
    exact one_mul _
  have h2 : (⟨goodFamilyZero D l, hint l⟩ : (zeroChart Γ).integers) = 1 := Subtype.ext h1
  rw [h2, map_one]

end P2MZX5MC
p2m_reactivate "P2MW.S_ModularCurve_MultCovering_FamData_t_zeroChart_of_orth.P2MZX5C"

p2m_open "ModularCurve~jBar" in open AlgebraicCurve IsLocalRing ModularCurve.MultCovering in
theorem solution
    (p : ℕ) [Fact p.Prime] (hp5 : 5 ≤ p) {r : ℕ} (D : FamData p r)
    (hzero  : ∀ l : Fin r, (l : ℕ) = 0 → D.t l = 1)
    (hbasis : IsEmbBasis (1 * p) D.t)
    (horthInf : ∀ c : Fin r → ℚ,
      (∀ m : ℤ, 0 ≤ padicValRat p (((∑ i, c i • D.tRat i : ↥(modularFunctionFieldFull (1 * p))) : LaurentSeries ℚ).coeff m))
        ↔ ∀ i, 0 ≤ padicValRat p (c i))
    (horthZero : ∀ c : Fin r → ℚ,
      (∀ m : ℤ, 0 ≤ padicValRat p (((∑ i, c i • frickeInvolutionFull (1 * p) (D.tRat i) : ↥(modularFunctionFieldFull (1 * p))) : LaurentSeries ℚ).coeff m))
        ↔ ∀ i, -((hasseExp D i : ℕ) : ℤ) ≤ padicValRat p (c i))
    (hexp0 : ∀ l : Fin r, (l : ℕ) = 0 → hasseExp D l = 0)
    (A : ValuationSubring (AlgebraicClosure ℚ)) (hA : A.LiesOverPrime p)
    [DecidableEq (IsLocalRing.ResidueField ↥A)] [CharP (IsLocalRing.ResidueField ↥A) p] (Γ : ChartCtx p A)
    (Δ : AnnCtx Γ)
    (hw1 : ∀ e, ssValue Γ e ≠ 0 ∧ ssValue Γ e ≠ 1728) :
    ∃ (hint : ∀ l, goodFamilyZero D l ∈ (zeroChart Γ).integers)
      (P : Fin r → Polynomial (IsLocalRing.ResidueField ↥A)),
      (∀ l, (P l).natDegree ≤ mAnnuli p) ∧
      LinearIndependent (IsLocalRing.ResidueField ↥A) P ∧
      (∀ Q : Polynomial (IsLocalRing.ResidueField ↥A), Q.natDegree ≤ mAnnuli p →
        Q ∈ Submodule.span (IsLocalRing.ResidueField ↥A) (Set.range P)) ∧
      (∀ l : Fin r, (l : ℕ) = 0 →
        P l = ∏ e : Fin (mAnnuli p), (Polynomial.X - Polynomial.C (ssValue Γ e ^ p))) ∧
      ∀ l, (zeroChart Γ).residue ⟨goodFamilyZero D l, hint l⟩ * ssPolyBarZero Γ
        = Polynomial.aeval (jBar (IsLocalRing.ResidueField ↥A)) (P l) := by
  classical
  have hint := FamData.goodFamilyZero_mem_zeroChart_integers p D hbasis horthZero A hA Γ
  have hr : r = mAnnuli p + 1 := eq_mAnnuli_add_one_of_isEmbBasis p hp5 D.t hbasis
  have hle1 := FamData.hasseExp_le_one_of_orth p hp5 D hzero hbasis horthInf horthZero A hA Γ Δ hw1
  exact ⟨hint, P2MZX5MC.zeroChart_smith_of_orders p A Γ D hr hint
    (FamData.neg_one_le_ord_nodeSrc_residue_goodFamilyZero p D hbasis horthInf horthZero hle1 A hA Γ Δ hint)
    (FamData.residue_goodFamilyZero_ord_nonneg_of_not_mem_nodes p D hbasis horthZero A hA Γ hint)
    (FamData.linearIndependent_zeroChart_residue_goodFamilyZero p D horthZero A hA Γ hint)
    (P2MZX5MC.residue_goodFamilyZero_eq_one Γ D hzero hexp0 hint)⟩
