import Mathlib
import Definitions.Def_ModularCurve_MultCoveringFamily
import Definitions.Def_ModularCurve_MultCoveringAnnuli
import Definitions.Def_AlgebraicCurve_SemistableCharts
import Definitions.Def_AlgebraicCurve_SemistableChartsComap
import Definitions.Def_ModularCurve_NodeLocalized
import Definitions.Def_ModularCurve_SupersingularNodes
import Definitions.Def_ModularCurve_SupersingularModuli
import Definitions.Def_ModularCurve_ArithmeticGalois
import Definitions.Def_AlgebraicCurve_GluedPic0
import Definitions.Def_ModularCurve_JqCoeff
import Definitions.Def_AlgebraicCurve_DivisorClassGroup
import Definitions.Def_ModularCurve_MultCoveringCharts
import Definitions.Def_ModularCurve_SpecializeModuli
import Definitions.Def_AlgebraicCurve_PlaceEvaluationAlgebra
import Definitions.Def_AlgebraicCurve_RatFuncPlaceInfty
import Theorems.Thm_AlgebraicCurve_Annulus_abv_mul_abv_modulus_zpow_ord_residue_le_one_of_isAttached_both_ends
import Theorems.Thm_ModularCurve_MultCovering_cuspZeroBar_not_mem_infChart_dom
import Theorems.Thm_ModularCurve_hasPrincipalDivisors_modularFunctionFieldBar_unconditional
import Theorems.Thm_AlgebraicCurve_ComponentChart_ord_residue_nonneg_of_not_mem_nodes_of_forall_mem_dom_ord_nonneg
import Theorems.Thm_AlgebraicCurve_Annulus_sum_ord_mul_log_abv_param_eq_of_isAttached_both_ends
import Theorems.Thm_AlgebraicCurve_Annulus_abv_modulus_zpow_ord_residue_le_abv_of_isAttached_both_ends
import Theorems.Thm_ValuationSubring_exists_absoluteValue_isNonarchimedean_mem_iff_le_one_of_liesOverPrime
import Theorems.Thm_ModularCurve_MultCovering_infChart_nodeData_exists_node_of_member
import Theorems.Thm_ModularCurve_MultCovering_infChart_goodFamily_residue_ne_zero
import Theorems.Thm_ModularCurve_coeffEmb_smul_coeff_mem_and_not_mem_nonunits_of_le_padicValRat
import Theorems.Thm_ModularCurve_exists_isLeast_padicValRat_coeff_of_mul_coeffEmb_coeff_mem
import Theorems.Thm_AlgebraicCurve_Place_ord_algebraMap
import Theorems.Thm_AlgebraicCurve_Place_hasValue_iff_mem_and_eq_or_ord_sub_pos
import Theorems.Thm_ModularCurve_ssJSet_nonempty
import Theorems.Thm_ModularCurve_ComponentChart_residue_frickeInvolutionBar_eq_zero_of_hasValue_zero_of_forall_pole_eq_cuspInftyBar
import Theorems.Thm_ModularCurve_exists_mul_coeff_frickeInvolutionBar_mem_of_mem_riemannRochSpace_cuspInftyBar
import Theorems.Thm_ModularCurve_PlaceSpecialization_LevelOneProlongationPair_mem_integersFst_iff_coe_mem_modularLocalized
import Theorems.Thm_ModularCurve_PlaceSpecialization_LevelOneProlongationPair_chartFst_mem_integers_residue_ne_zero_of_qCoeff
import Theorems.Thm_ValuationSubring_isAlgClosed_residueField_algebraicClosure_rat
import Theorems.Thm_ValuationSubring_exists_liesOverPrime_algebraicClosure_rat
import Theorems.Thm_ModularCurve_ComponentChart_exists_residue_frickeInvolutionBar_eq_algebraMap_of_forall_pole_eq_cuspInftyBar
import Theorems.Thm_ModularCurve_CharPReduction_modularRedLocHom_eq_coeffRed
import Theorems.Thm_ValuationSubring_ratCast_mem_iff_padicValRat_nonneg
import Theorems.Thm_ValuationSubring_valuation_ratCast_eq_one_iff_padicValRat_eq_zero
import Theorems.Thm_ModularCurve_ord_charLGeomPlaceOfPoint_jqModC_sub_algebraMap
import Theorems.Thm_ModularCurve_isRational_place_modularFunctionFieldC_one
import Theorems.Thm_AlgebraicCurve_RationalFunctionField_ord_placeOfPoint_algebraMap
import Theorems.Thm_AlgebraicCurve_RationalFunctionField_ord_placeInfty_algebraMap
import Theorems.Thm_ModularCurve_eq_charLGeomPlaceOfPoint_or_eq_charLGeomPlaceEquiv_placeInfty
import Theorems.Thm_AlgebraicCurve_Place_isRational_iff_deg_eq_one
import Theorems.Thm_ValuationSubring_isAlgClosed_residueField
import Theorems.Thm_ModularCurve_pow_mem_ssJSet_iff_of_perfectField
import Theorems.Thm_ModularCurve_zero_mem_ssJSet_iff
import Theorems.Thm_ModularCurve_exists_prod_mul_eq_aeval_of_forall_ord_nonneg_of_forall_neg_one_le_ord
import Theorems.Thm_ModularCurve_MultCovering_eq_mAnnuli_add_one_of_isEmbBasis
import Theorems.Thm_ModularCurve_ord_charLGeomPlaceEquiv_placeInfty_jqModC
import Theorems.Thm_ModularCurve_MultCovering_mem_zeroChart_nodes_iff
import Theorems.Thm_ModularCurve_ofNat1728_mem_ssJSet_iff
import Theorems.Thm_ModularCurve_MultCovering_exists_combination_hasseExp_two_eq_prod_widthOne
import Theorems.Thm_ModularCurve_MultCovering_ord_nodeSrc_zeroChart_residue_eq_neg_ord_nodeTgt_of_hasseExp_eq_jWidth_mul
import Theorems.Thm_ModularCurve_MultCovering_ord_nodeTgt_infChart_residue_of_digits
import Theorems.Thm_ModularCurve_MultCovering_ord_nodeSrc_zeroChart_residue_of_digits
import Theorems.Thm_ModularCurve_MultCovering_ord_nodeSrc_zeroChart_residue_sub_algebraMap_eq_one_of_digits
import Theorems.Thm_ModularCurve_MultCovering_exists_hasseExp_eq_one_unramified_and_separates
import Theorems.Thm_ModularCurve_MultCovering_exists_rootMultiplicity_ssValue_minimal
import Theorems.Thm_Matrix_exists_bifiltered_unimodular_of_forall_block_avoidance
import Theorems.Thm_ModularCurve_MultCovering_exists_famData_of_bifiltered_digits
import P2M.Util
namespace P2MW.S_ModularCurve_MultCovering_exists_unimodular_famData_wideCertificates
attribute [-instance] AlgebraicCurve.RationalFunctionField.instNontrivialSubtypeUnitsWithZeroMultiplicativeIntMemSubgroupValueGroupRatFuncValuationInftyValuation_definitions AlgebraicCurve.GaussReduction.isLocalHom_constToGauss ModularCurve.PhiGen.instNeZeroPhiGenCosetA AlgebraicCurve.Place.instIsPrimeCenter AlgebraicCurve.Place.instIsFractionRingIntegralClosureAt AlgebraicCurve.Place.instIsTorsionFreeSubtypeMemValuationSubringToValuationSubringIntegralClosureAt AlgebraicCurve.Place.instIsDedekindDomainIntegralClosureAt AlgebraicCurve.Place.instFiniteSubtypeMemValuationSubringToValuationSubringIntegralClosureAt WeierstrassCurve.instIsEllipticBaseChange WeierstrassCurve.Univ.Affine.instAddGroupPointFieldBaseChangeMvPolynomialCoeffIntCurve WeierstrassCurve.Univ.instIsEllipticFieldPointedCurve WeierstrassCurve.Univ.instCommRingPoly ModularCurve.instIsElliptic_tateLaurent ModularCurve.instIsElliptic_tateBase ModularCurve.NodeLocalized.isLocalization_nodeDenominators ModularCurve.NodeLocalized.algebraEvalRange ModularCurve.NodeLocalized.isLocalRing_modularLocalizedAtPoint ModularCurve.instFiniteProjectiveLine ModularCurve.unimodularRowSetoid ModularCurve.NodeLocalized.isScalarTower_K_fieldOver_bar ModularCurve.NodeLocalized.algebraFieldOverBar ModularCurve.NodeLocalized.algebra_isIntegral_fieldOver_bar ModularCurve.NodeLocalized.isScalarTower_fieldOver_bar_laurent ModularCurve.NodeLocalized.charZero_fieldOver ModularCurve.NodeLocalized.algebraFieldOver ModularCurve.NodeLocalized.charZero_laurentSeries_algClosure AlgebraicCurve.instHasLocalResidue_of_hasCanonicalLocalResidueK AlgebraicCurve.instHasCanonicalLocalResidueK_of_hasCanonicalLocalResidueKStar AlgebraicCurve.Place.kw_ffgc_finiteDimensional_adicCompletion instAlgebraSubtypeMemValuationSubring_definitions AlgebraicCurve.Place.kw_ffgc_isScalarTower_integersIntegersCompletion ModularCurve.KwF4gRRTate.instAlgebraKAdicCompletionIntegers AlgebraicCurve.Place.kw_ffgc_continuousSMul_adicCompletionComap AlgebraicCurve.Place.kw_ffgc_isScalarTower_integersCompletionCompletion IsDedekindDomain.HeightOneSpectrum.adicCompletion.instIsDiscreteValuationRingSubtypeMemValuationSubringAdicCompletionIntegers_definitions IsDedekindDomain.HeightOneSpectrum.adicCompletion.instDimensionLEOneSubtypeMemValuationSubringAdicCompletionIntegers_definitions IsDedekindDomain.HeightOneSpectrum.instLiesOverSubtypeAdicCompletionMemValuationSubringAdicCompletionIntegersCompletionIdealAsIdeal IsDedekindDomain.HeightOneSpectrum.adicCompletion.instIsPrincipalIdealRingSubtypeMemValuationSubringAdicCompletionIntegers_definitions IsDedekindDomain.HeightOneSpectrum.adicCompletion.instIsDiscreteValuationRingSubtypeMemSubringIntegerWithZeroMultiplicativeInt_definitions IsDedekindDomain.HeightOneSpectrum.instIsRankOneDiscreteWithZeroMultiplicativeIntAdicCompletionV_definitions
attribute [-instance] AlgebraicCurve.instHasCanonicalLocalResidueK AlgebraicCurve.Place.instAlgebra_restrictResidueField AlgebraicCurve.Place.instIsScalarTower_restrictResidueField AlgebraicCurve.instHasLocalResidue AlgebraicCurve.HasSeparableResidue.of_perfectField_of_isCurveOver AlgebraicCurve.HasSeparableResidue.of_perfectField AlgebraicCurve.Place.instIsLocalHom_restrictSubringHom AlgebraicCurve.instHasCanonicalLocalResidueKStar ModularCurve.KwNo6Pin.isLocalRing_completion ModularCurve.instAlgebraJLineBar ModularCurve.instModuleJLineBar WeierstrassCurve.Affine.instIsScalarTowerPolynomialRatFuncFunctionField_definitions WeierstrassCurve.Affine.instAlgebraRatFuncFunctionField_definitions WeierstrassCurve.Affine.instIsScalarTowerRatFuncFunctionField_definitions WeierstrassCurve.Affine.CoordinateRing.moduleFinite WeierstrassCurve.Affine.instDecidableEqFunctionField WeierstrassCurve.Affine.CoordinateRing.isIntegral ModularCurve.TatePoint.instIsElliptic_nearCurve ModularCurve.B3.instIsElliptic_goodModel instFieldLaurentSeriesAlgClosureRat instAlgebraModularFunctionFieldBar ModularCurve.PlaceSpecialization.LevelOneProlongationPair.instAlgebraResidueFieldSubtypeMemValuationSubringGaussBaseResOne ModularCurve.PlaceSpecialization.LevelOneProlongationPair.algGaussBase instAlgebraModularFunctionFieldFullC ModularCurve.PlaceSpecialization.LevelOneProlongationPair.instAlgebraSubtypeMemValuationSubringGaussBaseResOne ModularCurve.PlaceSpecialization.LevelOneProlongationPair.instAlgebraSubtypeMemValuationSubringGaussBaseResTwo instFieldModularFunctionFieldC ModularCurve.PlaceSpecialization.LevelOneProlongationPair.isScalarTower_resOne instFieldLaurentSeries' ModularCurve.PlaceSpecialization.LevelOneProlongationPair.isScalarTower_resTwo instModuleModularFunctionFieldBar ModularCurve.PlaceSpecialization.LevelOneProlongationPair.isLocalHom_resBase₁ instAlgebraModularFunctionFieldC ModularCurve.PlaceSpecialization.LevelOneProlongationPair.isLocalHom_constToGaussBase ModularCurve.PlaceSpecialization.LevelOneProlongationPair.instFieldResOne instFieldModularFunctionFieldBar ModularCurve.PlaceSpecialization.LevelOneProlongationPair.instAlgebraResidueFieldSubtypeMemValuationSubringGaussBaseResTwo ModularCurve.PlaceSpecialization.LevelOneProlongationPair.instFieldResTwo instFieldModularFunctionFieldFullC ModularCurve.PlaceSpecialization.LevelOneProlongationPair.isScalarTower_gaussBase
attribute [-instance] instAlgebraLaurentSeriesAlgClosureRat ModularCurve.PlaceSpecialization.LevelOneProlongationPair.isLocalHom_resBase₂ ModularCurve.PlaceSpecialization.LevelOneProlongationPair.algResidueConst instCommRingModularFunctionFieldBar
attribute [-simp] AlgebraicCurve.RationalFunctionField.placeEquivOption_placeInfty AlgebraicCurve.RationalFunctionField.placeEquivOption_symm_some AlgebraicCurve.RationalFunctionField.placeEquivOption_placeOfPoint AlgebraicCurve.RationalFunctionField.placeEquivOption_symm_none AlgebraicCurve.GaussReduction.constToGauss_coe AlgebraicCurve.ComponentChart.ofConstantReductionNodes_dom AlgebraicCurve.ComponentChart.ofConstantReductionNodes_placeMap AlgebraicCurve.ComponentChart.ofConstantReductionNodes_nodes AlgebraicCurve.ComponentChart.ofConstantReductionNodes_residue AlgebraicCurve.ComponentChart.ofConstantReductionNodes_integers ModularCurve.evalAtJqN_X ModularCurve.qTwistFun_coeff ModularCurve.swapBivar_C_X ModularCurve.PhiGen.cosetA_succ ModularCurve.qTwist_coeff ModularCurve.PhiGen.cosetB_zero ModularCurve.PhiGen.cosetA_zero ModularCurve.qTwist_single ModularCurve.swapBivar_X ModularCurve.aeval_toRingHom_X ModularCurve.PhiGen.cosetB_succ ModularForm.val_heckeDiagMatrix ModularForm.heckeU_zero ModularForm.heckeU_zero_left ModularForm.heckeT_zero ModularForm.val_heckeMatrix ModularForm.heckeMatrix_zero ModularForm.heckeT_zero_left ModularForm.heckeDiagMatrix_zero ModularForm.val_upperTriangularGL AlgebraicCurve.Place.placeOfPrime_toValuationSubring AlgebraicCurve.Place.mem_fiberOver AlgebraicCurve.Place.fiberEquiv_symm_apply AlgebraicCurve.Place.fiberEquiv_apply AlgebraicCurve.Place.centerHeightOneSpectrum_asIdeal compl₂EDSAux_neg_two compl₂EDSAux_zero WeierstrassCurve.ωe_zero WeierstrassCurve.Univ.pointedCurve_a₁ WeierstrassCurve.Univ.polyToField_polynomial
attribute [-simp] WeierstrassCurve.Coeff.A₁.sizeOf_spec compl₂EDS_zero compl₂EDS_one WeierstrassCurve.Univ.Affine.smulY_zero Param.C.sizeOf_spec EllSequence.redInvarDenom_zero compl₂EDSAux_two compl₂EDSAux_neg_one compl₂EDSAux_one WeierstrassCurve.Coeff.A₆.sizeOf_spec WeierstrassCurve.ψc_neg WeierstrassCurve.Univ.Affine.smulY_one WeierstrassCurve.Univ.Affine.smulX_one WeierstrassCurve.Coeff.A₂.sizeOf_spec WeierstrassCurve.Univ.pointedCurve_a₄ compl₂EDS_neg WeierstrassCurve.Univ.pointedCurve_a₃ EllSequence.redInvarDenom_two WeierstrassCurve.Univ.pointedCurve_a₆ Param.D.sizeOf_spec WeierstrassCurve.ωe_one WeierstrassCurve.Univ.Affine.smulX_zero WeierstrassCurve.Coeff.A₃.sizeOf_spec EllSequence.redInvarDenom_one WeierstrassCurve.Coeff.A₄.sizeOf_spec WeierstrassCurve.Univ.pointedCurve_a₂ Param.B.sizeOf_spec compl₂EDS_two ModularCurve.tateLaurent_a₆ ModularCurve.tatePowerSeries_a₄ ModularCurve.tatePowerSeries_a₆ ModularCurve.tateLaurent_a₄ ModularCurve.tatePowerSeries_a₁ ModularCurve.tatePowerSeries_a₂ ModularCurve.tatePowerSeries_a₃ ModularCurve.tateUnivCurve_a₂ ModularCurve.tateUnivCurve_a₃ ModularCurve.tateUnivCurve_a₆ ModularCurve.nonToricPoint_fst ModularCurve.toricPoint_snd
attribute [-simp] ModularCurve.tateUnivCurve_a₁ ModularCurve.nonToricPoint_snd ModularCurve.tateUnivCurve_a₄ ModularCurve.toricPoint_fst TateCurve.curve_a₂ TateCurve.b_one TateCurve.curve_a₁ TateCurve.term_zero TateCurve.curve_a₆ TateCurve.curve_a₄ TateCurve.curve_a₃ TateCurve.yfun_zero TateCurve.xfun_zero TateCurve.yTerm_zero TateCurve.xTerm_zero TateCurve.xCoeffFull_succ TateCurve.a₆Coeff_zero TateCurve.a₄Coeff_succ TateCurve.a₄Coeff_zero TateCurve.cauchyMul_zero TateCurve.a₆Coeff_succ TateCurve.yCoeffFull_succ TateCurve.xCoeffFull_zero TateCurve.yCoeffFull_zero TateCurve.cauchyMulInt_zero TateCurve.cauchyMulInt3_zero TateCurve.tent_one TateCurve.Gz_zero TateCurve.cauchyMulInt_one TateCurve.tent_zero TateCurve.Fz_zero FLT.DivisorConvolution.sigma_zero_right FLT.DivisorConvolution.sigma_one_right FLT.DivisorConvolution.sigmaConv_one FLT.DivisorConvolution.sigmaConv_zero ModularCurve.coe_towerInclBar ModularCurve.coe_towerSubstBar ModularCurve.NodeLocalized.coe_modularEvalAt ModularCurve.ProjectiveLine.map_mk ModularCurve.LambdaModularPolynomialData.mk.sizeOf_spec
attribute [-simp] ModularCurve.LambdaModularPolynomialData.mk.injEq ModularCurve.reductionDivAlong_apply ModularCurve.coe_reductionDegZeroAlong AlgebraicCurve.Pic.baseChange_mk AlgebraicCurve.Place.forgetConstants_toValuationSubring AlgebraicCurve.Place.constantFieldEquiv_symm_apply AlgebraicCurve.Place.ord_forgetConstants AlgebraicCurve.Place.extendConstants_toValuationSubring AlgebraicCurve.Place.constantFieldEquiv_apply_toValuationSubring AlgebraicCurve.Place.mem_fiberConstants AlgebraicCurve.Place.restrictConstants_toValuationSubring AlgebraicCurve.mulAdele_apply AlgebraicCurve.residuePairing_apply_coe AlgebraicCurve.mem_adeleBdd AlgebraicCurve.weilSmul_one AlgebraicCurve.diagonalHom_apply AlgebraicCurve.weilSmul_apply AlgebraicCurve.adeleSpaceMul_coe AlgebraicCurve.mulAdele_one AlgebraicCurve.TranscendenceTower.mk.sizeOf_spec AlgebraicCurve.IntegralBasisInLSpace.mk.injEq AlgebraicCurve.TranscendenceTower.mk.injEq AlgebraicCurve.PoleDivisorPackage.mk.sizeOf_spec AlgebraicCurve.IntegralBasisInLSpace.mk.sizeOf_spec AlgebraicCurve.PoleDivisorPackage.mk.injEq AlgebraicCurve.Place.differentialCoeff_zero AlgebraicCurve.Place.differentialCoeff_dCoord AlgebraicCurve.Place.CanonicalLocalResidueDataK.mk.sizeOf_spec AlgebraicCurve.Place.CanonicalLocalResidueDataK.mk.injEq AlgebraicCurve.adeleSingle_coe AlgebraicCurve.kaehlerResidueTermKFam_apply AlgebraicCurve.Place.LocalResidueData.mk.injEq AlgebraicCurve.Place.LocalResidueData.mk.sizeOf_spec AlgebraicCurve.Place.kw_ffgc_adicCompletionComapIntegers_coe AlgebraicCurve.Place.CanonicalLocalResidueDataS.mk.sizeOf_spec AlgebraicCurve.Place.mem_simplePoleSubmodule AlgebraicCurve.Place.coe_uniformizerSubring ModularCurve.Lg37.Lg37CompletionSection.mk.injEq AlgebraicCurve.Place.CoefficientFieldSection.mk.injEq AlgebraicCurve.Place.CanonicalLocalResidueDataS.mk.injEq
attribute [-simp] ModularCurve.Lg37.Lg37CompletionSection.mk.sizeOf_spec AlgebraicCurve.Place.CoefficientFieldSection.mk.sizeOf_spec AlgebraicCurve.Place.poleSubmodule_one AlgebraicCurve.Place.mem_poleSubmodule HahnSeries.ramScale_apply ModularCurve.cuspCount_one WeierstrassCurve.veluWSum_empty WeierstrassCurve.veluQuotient_a₁ WeierstrassCurve.veluQuotient_a₃ WeierstrassCurve.veluQuotient_empty WeierstrassCurve.veluTSum_empty WeierstrassCurve.veluQuotient_a₂ WeierstrassCurve.Affine.Point.coordsOrZero_some WeierstrassCurve.Affine.Point.coordsOrZero_zero WeierstrassCurve.Affine.IsogenyEndDatum.mk.injEq WeierstrassCurve.Affine.IsogenyHomDatum.mk.sizeOf_spec WeierstrassCurve.Affine.IsogenyHomDatum.mk.injEq WeierstrassCurve.Affine.IsogenyEndDatum.mk.sizeOf_spec AlgebraicCurve.Pic0.coe_pushforwardAlongDegZero WeierstrassCurve.Affine.pointMapOfPushforward_apply WeierstrassCurve.Affine.pointClass_zero WeierstrassCurve.Affine.pic0ToPoint_pointClass WeierstrassCurve.Affine.deg_placeOfPoint WeierstrassCurve.Affine.coe_pointDivisor WeierstrassCurve.Affine.pointEquivPlace_symm_placeOfPoint WeierstrassCurve.Affine.pointEquivPlace_apply WeierstrassCurve.Affine.genusOnePic0Equiv_symm_apply WeierstrassCurve.Affine.pointDivisor_zero WeierstrassCurve.Affine.pic0ToPoint_mk WeierstrassCurve.Affine.divisorSum_single WeierstrassCurve.Affine.genusOnePic0Equiv_apply PeriodPair.weierstrassCurve_a₆ PeriodPair.weierstrassCurve_a₃ PeriodPair.weierstrassCurve_a₁ PeriodPair.ofTau_ω₂ PeriodPair.scale_ω₂ PeriodPair.ofTau_ω₁ PeriodPair.toPoint_zero PeriodPair.toPoint_of_mem PeriodPair.weierstrassCurve_a₂
attribute [-simp] PeriodPair.ofTau_lattice PeriodPair.scale_ω₁ PeriodPair.weierstrassCurve_a₄ WeierstrassCurve.Affine.ratFuncToFunctionField_algebraMap WeierstrassCurve.Affine.pointHom_mk_C_C WeierstrassCurve.Affine.Point.yc_some WeierstrassCurve.Affine.Point.xc_some WeierstrassCurve.Affine.pointPull_algebraMap WeierstrassCurve.Affine.pointHom_mk_C_X WeierstrassCurve.Affine.pointHom_mk_Y WeierstrassCurve.Affine.placeOf_asIdeal WeierstrassCurve.veluY_empty WeierstrassCurve.veluX_empty AddMonoid.End.DualEndData.symm_trace AddMonoid.End.dualEndData_intCast_norm AddMonoid.End.DualEndData.ofCharPoly_norm AddMonoid.End.DualEndData.mk.sizeOf_spec AddMonoid.End.DualEndData.mk.injEq AddMonoid.End.DualEndData.ofCharPoly_dual AddMonoid.End.dualEndData_intCast_dual AddMonoid.End.DualEndData.intLinComb_norm AddMonoid.End.DualEndData.ofCharPoly_trace AddMonoid.End.DualEndData.intLinComb_dual AddMonoid.End.DualEndData.symm_dual AddMonoid.End.DualEndData.intLinComb_trace AddMonoid.End.dualEndData_intCast_trace AddMonoid.End.DualEndData.symm_norm HahnSeries.coeff_hahnTwist ModularCurve.B3.cycOfCongr_apply_coe ModularCurve.B3.cycOfTorsionBy_symm_apply_coe ModularCurve.B3.redPoint_zero ModularCurve.B3.pointAddEquivOfEq_rfl ModularCurve.B3.vcAddEquiv_apply ModularCurve.B3.scaleAddEquiv_apply ModularCurve.B3.cycOfTorsionBy_apply_coe ModularCurve.B3.val_inv_sU ModularCurve.B3.val_sU ModularCurve.B3.resO_apply ModularCurve.HahnSpecialise.coe_specialiseCycSub CycSubOf.coe_map
attribute [-simp] ModularCurve.HahnSpecialise.algebraMap_Qbar_apply ModularCurve.HahnSpecialise.resH_apply ModularCurve.HahnSpecialise.liftModel_map_subtype ModularCurve.HahnSpecialise.specialise_zero ModularCurve.toRingAut_coeffSemilinearAut ModularCurve.baseAut_arithFrobC_apply ModularCurve.coe_coeffRingAut_apply ModularCurve.baseAut_coeffSemilinearAut ModularCurve.PlaceSpecialization.LevelOneProlongationPair.coe_gaussOrderToIntegers₂ ModularCurve.PlaceSpecialization.LevelOneProlongationPair.coe_gaussOrderToIntegers₁ ModularCurve.PlaceSpecialization.LevelOneProlongationPair.coe_toIntegers₁ ModularCurve.PlaceSpecialization.LevelOneProlongationPair.coe_constToGaussBase ModularCurve.PlaceSpecialization.LevelOneProlongationPair.coe_toIntegers₂

set_option autoImplicit false
set_option maxHeartbeats 3200000
set_option synthInstance.maxHeartbeats 1600000

set_option autoImplicit false
set_option maxHeartbeats 3200000
set_option synthInstance.maxHeartbeats 3200000

namespace P2MF2J

p2m_open "AlgebraicCurve ModularCurve~jBar P2MW.S_ModularCurve_MultCovering_exists_unimodular_famData_wideCertificates.ModularCurve Polynomial IsLocalRing"

section PlaceFacts

variable {K F : Type*} [Field K] [Field F] [Algebra K F]

private theorem _root_.P2MF2J.ord_nonneg_of_mem (v : Place K F) {f : F} (hf : f ∈ v.toValuationSubring) : 0 ≤ v.ord f := by
  rcases eq_or_ne f 0 with rfl | hf0
  · simp
  obtain ⟨π, hπ⟩ := IsDiscreteValuationRing.exists_irreducible v.toValuationSubring
  obtain ⟨n, u, hu⟩ :=
    IsDiscreteValuationRing.eq_unit_mul_pow_irreducible
      (x := (⟨f, hf⟩ : v.toValuationSubring)) (by simpa [Subtype.ext_iff] using hf0) hπ
  have hcoe : f = ((u : v.toValuationSubring) : F) * ((π : F) ^ (n : ℤ)) := by
    have h := congrArg (Subtype.val) hu
    push_cast at h
    rw [zpow_natCast]
    exact h
  rw [hcoe, v.ord_unit_smul_zpow u hπ (n : ℤ)]
  exact Int.natCast_nonneg n

p2m_export "P2MF2J" "ord_nonneg_of_mem"
namespace HasValue

private theorem _root_.P2MF2J.HasValue.add {v : Place K F} {g g' : F} {a a' : K} (h : v.HasValue g a) (h' : v.HasValue g' a') :
    v.HasValue (g + g') (a + a') := by
  obtain ⟨hg, hr⟩ := h
  obtain ⟨hg', hr'⟩ := h'
  refine ⟨add_mem hg hg', ?_⟩
  have hx : (⟨g + g', add_mem hg hg'⟩ : v.toValuationSubring) = ⟨g, hg⟩ + ⟨g', hg'⟩ := rfl
  rw [hx, map_add, hr, hr', map_add]

end HasValue
p2m_export "P2MF2J" "HasValue.add"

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

end JLine

end P2MF2J

set_option Elab.async false

p2m_open "AlgebraicCurve ModularCurve~jBar P2MW.S_ModularCurve_MultCovering_exists_unimodular_famData_wideCertificates.ModularCurve IsLocalRing"

namespace ModularCurve
p2m_export "ModularCurve" "embDegree embDivisor IsEmbBasis frickeInvolutionFull cuspInftyBar modularFunctionFieldFull modularFunctionFieldBar algebraMap_laurentSeries_eq_single coeffEmb coeffEmb_coeff coeffEmb_mem_laurentBaseChange ssJSet PlaceSpecialization.LevelOneProlongationPair jqModC modularFunctionFieldC jqModC_mem modularFunctionFieldC_one PlaceSpecialization ratFuncEquivCharLOneC charLGeomPlaceEquiv charLGeomPlaceOfPoint charLGeomPlaceOfPoint_injective transcendental_jqModC CharPReduction.integralCoeffs CharPReduction.coeffRed_coeff CharPReduction.modularLocalized CharPReduction.modularRedLocHom frickeInvolutionBar cuspZeroBar cuspZeroBar_def jWidth jWidth_of_ne jWidth_eq_ite jWidth_pos jWidth_eq_one_or hasPrincipalDivisors_modularFunctionFieldBar_unconditional coeffEmb_smul_coeff_mem_and_not_mem_nonunits_of_le_padicValRat exists_isLeast_padicValRat_coeff_of_mul_coeffEmb_coeff_mem ssJSet_nonempty ComponentChart.residue_frickeInvolutionBar_eq_zero_of_hasValue_zero_of_forall_pole_eq_cuspInftyBar exists_mul_coeff_frickeInvolutionBar_mem_of_mem_riemannRochSpace_cuspInftyBar ComponentChart.exists_residue_frickeInvolutionBar_eq_algebraMap_of_forall_pole_eq_cuspInftyBar CharPReduction.modularRedLocHom_eq_coeffRed ord_charLGeomPlaceOfPoint_jqModC_sub_algebraMap isRational_place_modularFunctionFieldC_one zero_mem_ssJSet_iff exists_prod_mul_eq_aeval_of_forall_ord_nonneg_of_forall_neg_one_le_ord ord_charLGeomPlaceEquiv_placeInfty_jqModC MultCovering.mem_zeroChart_nodes_iff ofNat1728_mem_ssJSet_iff MultCovering.exists_combination_hasseExp_two_eq_prod_widthOne MultCovering.ord_nodeSrc_zeroChart_residue_of_digits MultCovering.ord_nodeSrc_zeroChart_residue_sub_algebraMap_eq_one_of_digits MultCovering.exists_hasseExp_eq_one_unramified_and_separates MultCovering.exists_rootMultiplicity_ssValue_minimal MultCovering.exists_famData_of_bifiltered_digits"
namespace MultCovering
p2m_export "ModularCurve.MultCovering" "FamData zeroSeries coe_frickeInvolutionBar_t hasseContent hasseExp goodFamilyZero ssPolyBar FamCtx goodFamily jBar mAnnuli modulusExp Fbar ChartCtx infChart zeroChart chart ssValue ssValue_mem_ssJSet ssValue_injective exists_ssValue_eq nodeSrc nodeTgt AnnCtx cuspZeroBar_not_mem_infChart_dom infChart_nodeData_exists_node_of_member infChart_goodFamily_residue_ne_zero eq_mAnnuli_add_one_of_isEmbBasis mem_zeroChart_nodes_iff exists_combination_hasseExp_two_eq_prod_widthOne ord_nodeSrc_zeroChart_residue_eq_neg_ord_nodeTgt_of_hasseExp_eq_jWidth_mul ord_nodeTgt_infChart_residue_of_digits ord_nodeSrc_zeroChart_residue_of_digits ord_nodeSrc_zeroChart_residue_sub_algebraMap_eq_one_of_digits exists_hasseExp_eq_one_unramified_and_separates exists_rootMultiplicity_ssValue_minimal exists_famData_of_bifiltered_digits"
p2m_open "ModularCurve.MultCovering ModularCurve~jBar"

variable {p : ℕ} [Fact p.Prime] {r : ℕ}

def IsContent (Φ : FamData p r) (l : Fin r) (n : ℤ) : Prop :=
  (∀ k : ℤ, (zeroSeries Φ l).coeff k ≠ 0 → n ≤ padicValRat p ((zeroSeries Φ l).coeff k)) ∧
    (∃ k : ℤ, (zeroSeries Φ l).coeff k ≠ 0 ∧ padicValRat p ((zeroSeries Φ l).coeff k) = n)

theorem isContent_hasseContent (Φ : FamData p r) (l : Fin r) (hex : ∃ n : ℤ, IsContent Φ l n) :
    IsContent Φ l (hasseContent Φ l) := by
  have hex' : ∃ n : ℤ, (∀ k : ℤ, (zeroSeries Φ l).coeff k ≠ 0 → n ≤ padicValRat p ((zeroSeries Φ l).coeff k)) ∧
      (∃ k : ℤ, (zeroSeries Φ l).coeff k ≠ 0 ∧ padicValRat p ((zeroSeries Φ l).coeff k) = n) := hex
  rw [hasseContent, dif_pos hex']
  exact hex'.choose_spec

theorem IsContent.eq {Φ : FamData p r} {l : Fin r} {m n : ℤ} (hm : IsContent Φ l m) (hn : IsContent Φ l n) :
    m = n := by
  obtain ⟨k, hk, hkm⟩ := hm.2
  obtain ⟨k', hk', hkn⟩ := hn.2
  have h1 := hn.1 k hk
  have h2 := hm.1 k' hk'
  rw [hkm] at h1; rw [hkn] at h2
  exact le_antisymm h2 h1

theorem hasseContent_eq_of_isContent {Φ : FamData p r} {l : Fin r} {n : ℤ} (hn : IsContent Φ l n) :
    hasseContent Φ l = n :=
  (isContent_hasseContent Φ l ⟨n, hn⟩).eq hn

theorem zeroSeries_ne_zero (Φ : FamData p r) (l : Fin r) (ht0 : Φ.t l ≠ 0) : zeroSeries Φ l ≠ 0 := by
  intro h
  apply ht0
  have h1 : ((frickeInvolutionBar (1 * p) (Φ.t l) : modularFunctionFieldBar (1 * p)) :
      LaurentSeries (AlgebraicClosure ℚ)) = 0 := by
    rw [coe_frickeInvolutionBar_t, h, map_zero]
  have h2 : frickeInvolutionBar (1 * p) (Φ.t l) = 0 := Subtype.ext h1
  exact (EmbeddingLike.map_eq_zero_iff (f := frickeInvolutionBar (1 * p))).mp h2

theorem exists_isContent (Φ : FamData p r) (l : Fin r) (ht0 : Φ.t l ≠ 0)
    (A : ValuationSubring (AlgebraicClosure ℚ)) (hA : A.LiesOverPrime p) (c : AlgebraicClosure ℚ) (hc : c ≠ 0)
    (hcA : ∀ k : ℤ, c * ((frickeInvolutionBar (1 * p) (Φ.t l) : modularFunctionFieldBar (1 * p)) :
        LaurentSeries (AlgebraicClosure ℚ)).coeff k ∈ A) :
    ∃ n : ℤ, IsContent Φ l n := by
  have hcA' : ∀ k : ℤ, c * (coeffEmb (AlgebraicClosure ℚ) (zeroSeries Φ l)).coeff k ∈ A := by
    intro k; rw [← coe_frickeInvolutionBar_t]; exact hcA k
  obtain ⟨n, h1, k₀, hk₀, hk₀n⟩ := exists_isLeast_padicValRat_coeff_of_mul_coeffEmb_coeff_mem
    (Fact.out : p.Prime) A hA (zeroSeries Φ l) (zeroSeries_ne_zero Φ l ht0) c hc hcA'
  exact ⟨n, h1, k₀, hk₀, hk₀n⟩

theorem zeroSeries_rescaled_gaussUnit (Φ : FamData p r) (l : Fin r) {n : ℤ} (hn : IsContent Φ l n)
    {K : Type*} [Field K] [CharZero K] (A : ValuationSubring K) (hA : A.LiesOverPrime p) :
    (∀ k : ℤ, (coeffEmb K (((p : ℚ) ^ n)⁻¹ • zeroSeries Φ l)).coeff k ∈ A) ∧
      ∃ k : ℤ, (coeffEmb K (((p : ℚ) ^ n)⁻¹ • zeroSeries Φ l)).coeff k ∉ A.nonunits := by
  obtain ⟨k₀, hk₀, hk₀n⟩ := hn.2
  obtain ⟨h1, h2⟩ := coeffEmb_smul_coeff_mem_and_not_mem_nonunits_of_le_padicValRat A (Fact.out : p.Prime)
    hA (zeroSeries Φ l) n hn.1 k₀ hk₀ hk₀n
  exact ⟨h1, k₀, h2⟩

theorem hasseExp_cast (Φ : FamData p r) (l : Fin r) (h0 : 0 ≤ hasseContent Φ l) :
    (hasseExp Φ l : ℤ) = hasseContent Φ l := by
  rw [hasseExp, Int.toNat_of_nonneg h0]

theorem coe_frickeInvolutionBar_goodFamilyZero (Φ : FamData p r) (l : Fin r) :
    ((frickeInvolutionBar (1 * p) (goodFamilyZero Φ l) : modularFunctionFieldBar (1 * p)) :
        LaurentSeries (AlgebraicClosure ℚ))
      = coeffEmb (AlgebraicClosure ℚ) (((p : ℚ) ^ (hasseExp Φ l : ℤ))⁻¹ • zeroSeries Φ l) := by
  rw [goodFamilyZero, map_mul, map_inv₀, AlgEquiv.commutes]

  have hcoe : (((algebraMap (AlgebraicClosure ℚ) (modularFunctionFieldBar (1 * p))
        ((p : AlgebraicClosure ℚ) ^ hasseExp Φ l))⁻¹ * frickeInvolutionBar (1 * p) (Φ.t l) :
          modularFunctionFieldBar (1 * p)) : LaurentSeries (AlgebraicClosure ℚ))
      = (algebraMap (AlgebraicClosure ℚ) (LaurentSeries (AlgebraicClosure ℚ))
          ((p : AlgebraicClosure ℚ) ^ hasseExp Φ l))⁻¹ *
        ((frickeInvolutionBar (1 * p) (Φ.t l) : modularFunctionFieldBar (1 * p)) :
          LaurentSeries (AlgebraicClosure ℚ)) := by
    push_cast
    rfl
  rw [hcoe, coe_frickeInvolutionBar_t]
  ext k
  rw [coeffEmb_coeff, ← map_inv₀, algebraMap_laurentSeries_eq_single, HahnSeries.single_zero_mul_eq_smul,
    HahnSeries.coeff_smul, coeffEmb_coeff, smul_eq_mul]
  show ((p : AlgebraicClosure ℚ) ^ hasseExp Φ l)⁻¹ * algebraMap ℚ (AlgebraicClosure ℚ) ((zeroSeries Φ l).coeff k)
    = algebraMap ℚ (AlgebraicClosure ℚ) ((((p : ℚ) ^ (hasseExp Φ l : ℤ))⁻¹ • zeroSeries Φ l).coeff k)
  rw [show ((((p : ℚ) ^ (hasseExp Φ l : ℤ))⁻¹ • zeroSeries Φ l).coeff k)
      = ((p : ℚ) ^ (hasseExp Φ l : ℤ))⁻¹ * (zeroSeries Φ l).coeff k from rfl,
    map_mul, map_inv₀, zpow_natCast, map_pow, map_natCast]

theorem frickeInvolutionBar_goodFamilyZero_qCoeff (Φ : FamData p r) (l : Fin r)
    (hex : ∃ n : ℤ, IsContent Φ l n) (h0 : 0 ≤ hasseContent Φ l)
    (A : ValuationSubring (AlgebraicClosure ℚ)) (hA : A.LiesOverPrime p) :
    ∃ hf : ∀ k : ℤ, ((frickeInvolutionBar (1 * p) (goodFamilyZero Φ l) : modularFunctionFieldBar (1 * p)) :
        LaurentSeries (AlgebraicClosure ℚ)).coeff k ∈ A,
      ∃ k : ℤ, IsUnit (⟨_, hf k⟩ : ↥A) := by
  have hn := isContent_hasseContent Φ l hex
  obtain ⟨h1, k₀, h2⟩ := zeroSeries_rescaled_gaussUnit Φ l hn A hA
  rw [← hasseExp_cast Φ l h0] at h1 h2
  refine ⟨fun k => ?_, k₀, ?_⟩
  · rw [coe_frickeInvolutionBar_goodFamilyZero]; exact h1 k
  · rw [ValuationSubring.valuation_eq_one_iff]
    have hx : ((frickeInvolutionBar (1 * p) (goodFamilyZero Φ l) : modularFunctionFieldBar (1 * p)) :
        LaurentSeries (AlgebraicClosure ℚ)).coeff k₀
        = (coeffEmb (AlgebraicClosure ℚ) (((p : ℚ) ^ (hasseExp Φ l : ℤ))⁻¹ • zeroSeries Φ l)).coeff k₀ := by
      rw [coe_frickeInvolutionBar_goodFamilyZero]
    have h3 : ¬ A.valuation ((coeffEmb (AlgebraicClosure ℚ)
        (((p : ℚ) ^ (hasseExp Φ l : ℤ))⁻¹ • zeroSeries Φ l)).coeff k₀) < 1 :=
      fun h => h2 ((ValuationSubring.mem_nonunits_iff A).mpr h)
    refine le_antisymm (A.valuation_le_one _) ?_
    rw [not_lt, ← hx] at h3
    exact h3

section Sign

variable (A : ValuationSubring (AlgebraicClosure ℚ)) (hA : A.LiesOverPrime p)
  [DecidableEq (ResidueField ↥A)] [CharP (ResidueField ↥A) p] [IsAlgClosed (ResidueField ↥A)]
  (C : ComponentChart A (modularFunctionFieldBar (1 * p)) ↥(modularFunctionFieldC (ResidueField ↥A) 1))
  (hint_iff : ∀ g : modularFunctionFieldBar (1 * p), g ∈ C.integers ↔
    (g : LaurentSeries (AlgebraicClosure ℚ)) ∈
      CharPReduction.modularLocalized (1 * p) A.toSubring (IsLocalRing.residue ↥A))
  (hres : ∀ (g : modularFunctionFieldBar (1 * p))
    (hg : (g : LaurentSeries (AlgebraicClosure ℚ)) ∈
      CharPReduction.modularLocalized (1 * p) A.toSubring (IsLocalRing.residue ↥A)),
    ∃ h : g ∈ C.integers,
      ((C.residue ⟨g, h⟩ : ↥(modularFunctionFieldC (ResidueField ↥A) 1)) : LaurentSeries (ResidueField ↥A))
        = CharPReduction.modularRedLocHom (1 * p) A.toSubring (IsLocalRing.residue ↥A) ⟨_, hg⟩)
  (hnodes : ∀ x, x ∈ C.nodes ↔ ∃ a ∈ ssJSet p (ResidueField ↥A), charLGeomPlaceOfPoint (ResidueField ↥A) a = x)
  (hzero_not : cuspZeroBar (1 * p) ∉ C.dom)

  (hcrit : ∀ (g : modularFunctionFieldBar (1 * p))
    (hf : ∀ k : ℤ, (g : LaurentSeries (AlgebraicClosure ℚ)).coeff k ∈ A)
    (hu : ∃ k : ℤ, IsUnit (⟨(g : LaurentSeries (AlgebraicClosure ℚ)).coeff k, hf k⟩ : ↥A)),
      ∃ h : g ∈ C.integers, C.residue ⟨g, h⟩ ≠ 0)

theorem coe_frickeInvolutionBar_algebraMap_mul (Φ : FamData p r) (l : Fin r) (y : ℚ) :
    ((frickeInvolutionBar (1 * p)
        (algebraMap (AlgebraicClosure ℚ) (modularFunctionFieldBar (1 * p)) (algebraMap ℚ (AlgebraicClosure ℚ) y) * Φ.t l) :
          modularFunctionFieldBar (1 * p)) : LaurentSeries (AlgebraicClosure ℚ))
      = coeffEmb (AlgebraicClosure ℚ) (y • zeroSeries Φ l) := by
  rw [map_mul, AlgEquiv.commutes]
  push_cast
  rw [coe_frickeInvolutionBar_t]
  ext k
  rw [coeffEmb_coeff]
  first
  | rw [IntermediateField.algebraMap_apply]
  | skip
  rw [algebraMap_laurentSeries_eq_single,
    HahnSeries.single_zero_mul_eq_smul, HahnSeries.coeff_smul, coeffEmb_coeff, smul_eq_mul,
    show ((y • zeroSeries Φ l).coeff k) = y * (zeroSeries Φ l).coeff k from rfl, map_mul]

include hA hcrit in

theorem exists_frickeInvolutionBar_smul_mem_integers (Φ : FamData p r) (l : Fin r) {n : ℤ} (hn : IsContent Φ l n) :
    ∃ h : frickeInvolutionBar (1 * p)
        (algebraMap (AlgebraicClosure ℚ) (modularFunctionFieldBar (1 * p))
          (algebraMap ℚ (AlgebraicClosure ℚ) (((p : ℚ) ^ n)⁻¹)) * Φ.t l) ∈ C.integers,
      C.residue ⟨_, h⟩ ≠ 0 := by
  obtain ⟨h1, k₀, h2⟩ := zeroSeries_rescaled_gaussUnit Φ l hn A hA
  have hf : ∀ k : ℤ, ((frickeInvolutionBar (1 * p)
      (algebraMap (AlgebraicClosure ℚ) (modularFunctionFieldBar (1 * p))
        (algebraMap ℚ (AlgebraicClosure ℚ) (((p : ℚ) ^ n)⁻¹)) * Φ.t l) : modularFunctionFieldBar (1 * p)) :
          LaurentSeries (AlgebraicClosure ℚ)).coeff k ∈ A := by
    intro k; rw [coe_frickeInvolutionBar_algebraMap_mul]; exact h1 k
  refine hcrit _ hf ⟨k₀, ?_⟩
  rw [ValuationSubring.valuation_eq_one_iff]
  refine le_antisymm (A.valuation_le_one _) ?_
  have h3 : ¬ A.valuation ((coeffEmb (AlgebraicClosure ℚ) (((p : ℚ) ^ n)⁻¹ • zeroSeries Φ l)).coeff k₀) < 1 :=
    fun h => h2 ((ValuationSubring.mem_nonunits_iff A).mpr h)
  rw [not_lt, ← coe_frickeInvolutionBar_algebraMap_mul] at h3
  exact h3

include hA hint_iff hres hnodes hzero_not hcrit in

theorem hasseContent_nonneg_of_chart (Φ : FamData p r) (l : Fin r) (hex : ∃ n : ℤ, IsContent Φ l n)
    (ht0 : Φ.t l ≠ 0) (ht_int : Φ.t l ∈ C.integers)
    (htpole : ∀ W : Place (AlgebraicClosure ℚ) (modularFunctionFieldBar (1 * p)), W.ord (Φ.t l) < 0 → W = cuspInftyBar (1 * p)) :
    0 ≤ hasseContent Φ l := by
  by_contra hneg
  push_neg at hneg
  have hnI := isContent_hasseContent Φ l hex
  set n := hasseContent Φ l with hn

  set m : ℕ := (-n).toNat with hm_def
  have hm : (m : ℤ) = -n := Int.toNat_of_nonneg (by omega)
  have hm0 : m ≠ 0 := by intro h; rw [h] at hm; simp at hm; omega
  have hy : algebraMap ℚ (AlgebraicClosure ℚ) (((p : ℚ) ^ n)⁻¹) = (p : AlgebraicClosure ℚ) ^ m := by
    rw [map_inv₀, map_zpow₀, map_natCast, ← zpow_neg, ← hm, zpow_natCast]
  have key := exists_frickeInvolutionBar_smul_mem_integers A hA C hcrit Φ l hnI
  rw [hy] at key
  obtain ⟨hwf_int, hwf_res⟩ := key

  have hpA : (p : AlgebraicClosure ℚ) ∈ A := natCast_mem A p
  have hxA : (p : AlgebraicClosure ℚ) ^ m ∈ A := pow_mem hpA m
  have hx_int : algebraMap (AlgebraicClosure ℚ) (modularFunctionFieldBar (1 * p)) ((p : AlgebraicClosure ℚ) ^ m) ∈ C.integers :=
    (C.algebraMap_mem_iff _).mpr hxA
  have hf_int : algebraMap (AlgebraicClosure ℚ) (modularFunctionFieldBar (1 * p)) ((p : AlgebraicClosure ℚ) ^ m) * Φ.t l ∈ C.integers :=
    mul_mem hx_int ht_int
  have hres_p : IsLocalRing.residue ↥A ⟨(p : AlgebraicClosure ℚ) ^ m, hxA⟩ = 0 := by
    have h1 : (⟨(p : AlgebraicClosure ℚ) ^ m, hxA⟩ : ↥A) = (⟨(p : AlgebraicClosure ℚ), hpA⟩ : ↥A) ^ m := by
      apply Subtype.ext; simp
    rw [h1, map_pow, (IsLocalRing.residue_eq_zero_iff _).mpr, zero_pow hm0]
    rw [← ValuationSubring.coe_mem_nonunits_iff]; exact hA
  have hresf : C.residue ⟨_, hf_int⟩ = 0 := by
    have h1 : (⟨_, hf_int⟩ : C.integers) = ⟨_, hx_int⟩ * ⟨Φ.t l, ht_int⟩ := rfl
    rw [h1, map_mul, C.residue_algebraMap ⟨_, hxA⟩, hres_p, map_zero, zero_mul]
  obtain ⟨a, ha⟩ := ssJSet_nonempty (q := p) (k := ResidueField ↥A)
  have hval : (charLGeomPlaceOfPoint (ResidueField ↥A) a).HasValue (C.residue ⟨_, hf_int⟩) 0 := by
    rw [hresf]; simpa using (charLGeomPlaceOfPoint (ResidueField ↥A) a).hasValue_algebraMap
      (F := ↥(modularFunctionFieldC (ResidueField ↥A) 1)) 0
  have hx0 : (p : AlgebraicClosure ℚ) ^ m ≠ 0 := pow_ne_zero _ (by exact_mod_cast (Fact.out : p.Prime).ne_zero)
  have hf0 : algebraMap (AlgebraicClosure ℚ) (modularFunctionFieldBar (1 * p)) ((p : AlgebraicClosure ℚ) ^ m) * Φ.t l ≠ 0 :=
    mul_ne_zero ((map_ne_zero _).mpr hx0) ht0
  have hfpole : ∀ W : Place (AlgebraicClosure ℚ) (modularFunctionFieldBar (1 * p)),
      W.ord (algebraMap (AlgebraicClosure ℚ) (modularFunctionFieldBar (1 * p)) ((p : AlgebraicClosure ℚ) ^ m) * Φ.t l) < 0 →
        W = cuspInftyBar (1 * p) := by
    intro W hW
    apply htpole W
    rwa [W.ord_mul ((map_ne_zero _).mpr hx0) ht0, Place.ord_algebraMap, zero_add] at hW
  exact hwf_res (ComponentChart.residue_frickeInvolutionBar_eq_zero_of_hasValue_zero_of_forall_pole_eq_cuspInftyBar A hA C hint_iff hres hnodes hzero_not _ hf0 hfpole hf_int hwf_int a ha hval)

include hA hint_iff hres hnodes hzero_not hcrit in

theorem one_le_hasseExp_of_chart (Φ : FamData p r) (l : Fin r) (hex : ∃ n : ℤ, IsContent Φ l n)
    (ht0 : Φ.t l ≠ 0) (ht_int : Φ.t l ∈ C.integers)
    (htpole : ∀ W : Place (AlgebraicClosure ℚ) (modularFunctionFieldBar (1 * p)), W.ord (Φ.t l) < 0 → W = cuspInftyBar (1 * p))
    (hnode : ∃ a ∈ ssJSet p (ResidueField ↥A), (charLGeomPlaceOfPoint (ResidueField ↥A) a).HasValue (C.residue ⟨Φ.t l, ht_int⟩) 0) :
    1 ≤ hasseExp Φ l := by
  have h0 := hasseContent_nonneg_of_chart A hA C hint_iff hres hnodes hzero_not hcrit Φ l hex ht0 ht_int htpole
  by_contra hlt
  push_neg at hlt
  have hE : hasseExp Φ l = 0 := by omega
  have hc0 : hasseContent Φ l = 0 := by
    have := hasseExp_cast Φ l h0; rw [hE] at this; exact_mod_cast this.symm
  have hnI := isContent_hasseContent Φ l hex
  rw [hc0] at hnI
  have key := exists_frickeInvolutionBar_smul_mem_integers A hA C hcrit Φ l hnI
  have h1 : algebraMap ℚ (AlgebraicClosure ℚ) (((p : ℚ) ^ (0 : ℤ))⁻¹) = 1 := by simp
  rw [h1, map_one, one_mul (Φ.t l)] at key
  obtain ⟨hwf_int, hwf_res⟩ := key
  obtain ⟨a, ha, hval⟩ := hnode
  exact hwf_res (ComponentChart.residue_frickeInvolutionBar_eq_zero_of_hasValue_zero_of_forall_pole_eq_cuspInftyBar A hA C hint_iff hres hnodes hzero_not _ ht0 htpole ht_int hwf_int a ha hval)

include hA hint_iff hres hnodes hzero_not hcrit in

theorem goodFamilyZero_mem_comap_integers_residue_ne_zero_of_chart (Φ : FamData p r) (l : Fin r)
    (hex : ∃ n : ℤ, IsContent Φ l n) (ht0 : Φ.t l ≠ 0) (ht_int : Φ.t l ∈ C.integers)
    (htpole : ∀ W : Place (AlgebraicClosure ℚ) (modularFunctionFieldBar (1 * p)), W.ord (Φ.t l) < 0 → W = cuspInftyBar (1 * p)) :
    ∃ h : goodFamilyZero Φ l ∈ (C.comap (frickeInvolutionBar (1 * p))).integers,
      (C.comap (frickeInvolutionBar (1 * p))).residue ⟨_, h⟩ ≠ 0 := by
  have h0 := hasseContent_nonneg_of_chart A hA C hint_iff hres hnodes hzero_not hcrit Φ l hex ht0 ht_int htpole
  obtain ⟨hf, k, hu⟩ := frickeInvolutionBar_goodFamilyZero_qCoeff Φ l hex h0 A hA
  obtain ⟨h, hres'⟩ := hcrit _ hf ⟨k, hu⟩
  exact ⟨h, by rw [ComponentChart.comap_residue_apply]; exact hres'⟩

end Sign

theorem zeroSeries_eq_one_of_t_eq_one (Φ : FamData p r) (l : Fin r) (h : Φ.t l = 1) : zeroSeries Φ l = 1 := by
  have h1 : (Φ.tRat l : LaurentSeries ℚ) = 1 := by
    have h2 : coeffEmb (AlgebraicClosure ℚ) (Φ.tRat l : LaurentSeries ℚ) = 1 := by
      have := congrArg Subtype.val (Φ.t_eq l)
      rw [h] at this
      exact this.symm
    exact (coeffEmb (AlgebraicClosure ℚ)).injective (by rw [h2, map_one])
  have h3 : Φ.tRat l = 1 := Subtype.ext h1
  rw [zeroSeries, h3, map_one]
  rfl

theorem isContent_zero_of_t_eq_one (Φ : FamData p r) (l : Fin r) (h : Φ.t l = 1) : IsContent Φ l 0 := by
  rw [IsContent, zeroSeries_eq_one_of_t_eq_one Φ l h]
  refine ⟨fun k hk => ?_, 0, ?_, ?_⟩
  · by_cases hk0 : k = 0
    · subst hk0; rw [HahnSeries.coeff_one]; simp
    · exfalso; apply hk; rw [HahnSeries.coeff_one]; simp [hk0]
  · rw [HahnSeries.coeff_one]; simp
  · rw [HahnSeries.coeff_one]; simp

theorem hasseExp_eq_zero_of_t_eq_one (Φ : FamData p r) (l : Fin r) (h : Φ.t l = 1) : hasseExp Φ l = 0 := by
  rw [hasseExp, hasseContent_eq_of_isContent (isContent_zero_of_t_eq_one Φ l h)]
  rfl

section Keyed

open ModularCurve.PlaceSpecialization ModularCurve.PlaceSpecialization.LevelOneProlongationPair

variable (p : ℕ) [Fact p.Prime] (hp5 : 5 ≤ p) (A : ValuationSubring (AlgebraicClosure ℚ)) (hA : A.LiesOverPrime p)
  [DecidableEq (ResidueField ↥A)] [CharP (ResidueField ↥A) p] (Γ : ChartCtx p A) {r : ℕ} (Φ : FamCtx p r)

theorem infChart_mem_integers_iff (g : modularFunctionFieldBar (1 * p)) :
    g ∈ (infChart Γ).integers ↔ (g : LaurentSeries (AlgebraicClosure ℚ)) ∈
      CharPReduction.modularLocalized (1 * p) A.toSubring (IsLocalRing.residue ↥A) := by
  show g ∈ (chartFst Γ.R Γ.S₁ Γ.Wn Γ.hWn Γ.supply).integers ↔ _
  rw [chartFst_integers]
  exact mem_integersFst_iff_coe_mem_modularLocalized Γ.R g

theorem infChart_residue_eq_modularRedLocHom' (g : modularFunctionFieldBar (1 * p))
    (hg : (g : LaurentSeries (AlgebraicClosure ℚ)) ∈
      CharPReduction.modularLocalized (1 * p) A.toSubring (IsLocalRing.residue ↥A)) :
    ∃ h : g ∈ (infChart Γ).integers,
      (((infChart Γ).residue ⟨g, h⟩ : ↥(modularFunctionFieldC (ResidueField ↥A) 1)) : LaurentSeries (ResidueField ↥A))
        = CharPReduction.modularRedLocHom (1 * p) A.toSubring (IsLocalRing.residue ↥A) ⟨_, hg⟩ :=
  chartFst_residue_eq_modularRedLocHom Γ.R Γ.S₁ Γ.Wn Γ.hWn Γ.supply g hg

theorem infChart_mem_nodes_iff (x : Place (ResidueField ↥A) ↥(modularFunctionFieldC (ResidueField ↥A) 1)) :
    x ∈ (infChart Γ).nodes ↔ ∃ a ∈ ssJSet p (ResidueField ↥A), charLGeomPlaceOfPoint (ResidueField ↥A) a = x :=
  mem_chartFst_nodes_iff Γ.R Γ.S₁ Γ.Wn Γ.hWn Γ.supply x

theorem infChart_criterion (g : modularFunctionFieldBar (1 * p))
    (hf : ∀ k : ℤ, (g : LaurentSeries (AlgebraicClosure ℚ)).coeff k ∈ A)
    (hu : ∃ k : ℤ, IsUnit (⟨(g : LaurentSeries (AlgebraicClosure ℚ)).coeff k, hf k⟩ : ↥A)) :
    ∃ h : g ∈ (infChart Γ).integers, (infChart Γ).residue ⟨g, h⟩ ≠ 0 :=
  chartFst_mem_integers_residue_ne_zero_of_qCoeff Γ.R Γ.S₁ Γ.Wn Γ.hWn Γ.supply g hf hu

theorem cuspZeroBar_not_mem_infChart_dom' : cuspZeroBar (1 * p) ∉ (infChart Γ).dom :=
  cuspZeroBar_not_mem_infChart_dom Γ

private theorem _root_.ModularCurve.MultCovering.t_ne_zero (l : Fin r) : Φ.t l ≠ 0 := Φ.t_basis.1.ne_zero l

p2m_export "ModularCurve.MultCovering" "t_ne_zero"
private theorem _root_.ModularCurve.MultCovering.t_mem_riemannRochSpace (l : Fin r) : Φ.t l ∈ riemannRochSpace (embDivisor (1 * p)) := by
  rw [← Φ.t_basis.2]
  exact Submodule.subset_span ⟨l, rfl⟩

p2m_export "ModularCurve.MultCovering" "t_mem_riemannRochSpace"
private theorem _root_.ModularCurve.MultCovering.t_pole (l : Fin r) :
    ∀ W : Place (AlgebraicClosure ℚ) (modularFunctionFieldBar (1 * p)), W.ord (Φ.t l) < 0 → W = cuspInftyBar (1 * p) := by
  intro W hW
  by_contra hne
  have h := (mem_riemannRochSpace_iff.mp (t_mem_riemannRochSpace p Φ l)) W
  rcases h with h | h
  · exact t_ne_zero p Φ l h
  · have : (embDivisor (1 * p)) W = 0 := by
      show ((embDegree (1 * p) : ℤ) • Finsupp.single (cuspInftyBar (1 * p)) (1 : ℤ)) W = 0
      rw [Finsupp.smul_apply]
      first
      | rw [Finsupp.single_eq_of_ne hne, smul_zero]
      | rw [Finsupp.single_eq_of_ne (Ne.symm hne), smul_zero]
    rw [this, neg_zero] at h
    omega

p2m_export "ModularCurve.MultCovering" "t_pole"
include hA in

theorem exists_isContent_goodFamily (l : Fin r) : ∃ n : ℤ, IsContent Φ.toFamData l n := by
  obtain ⟨c, hc0, hcA⟩ := exists_mul_coeff_frickeInvolutionBar_mem_of_mem_riemannRochSpace_cuspInftyBar p
    (embDegree (1 * p)) (Φ.t l) (t_mem_riemannRochSpace p Φ l) (t_ne_zero p Φ l) A hA
  exact exists_isContent Φ.toFamData l (t_ne_zero p Φ l) A hA c hc0 hcA

include hA in

theorem hasValue_zero_infChart_residue (l : Fin r) (hl : 1 ≤ (l : ℕ)) (hint : ∀ l, Φ.t l ∈ (infChart Γ).integers)
    (P : Fin r → Polynomial (ResidueField ↥A))
    (hP : (infChart Γ).residue ⟨Φ.t l, hint l⟩
      = ssPolyBar Γ * Polynomial.aeval (jBar (ResidueField ↥A)) (P l))
    (e : Fin (mAnnuli p)) :
    (charLGeomPlaceOfPoint (ResidueField ↥A) (ssValue Γ e)).HasValue ((infChart Γ).residue ⟨Φ.t l, hint l⟩) 0 := by
  haveI : IsAlgClosed (ResidueField ↥A) := ValuationSubring.isAlgClosed_residueField_algebraicClosure_rat A
  set v := charLGeomPlaceOfPoint (ResidueField ↥A) (ssValue Γ e) with hv
  have hvrat : v.IsRational := isRational_place_modularFunctionFieldC_one (ResidueField ↥A) v

  have hfac : ∀ c : ResidueField ↥A, (jBar (ResidueField ↥A) - algebraMap (ResidueField ↥A) _ c) ∈ v.toValuationSubring := by
    intro c
    by_cases h0 : (jBar (ResidueField ↥A) - algebraMap (ResidueField ↥A) _ c) = 0
    · rw [h0]; exact zero_mem _
    · apply Place.mem_of_ord_nonneg _ h0
      rw [hv, ord_charLGeomPlaceOfPoint_jqModC_sub_algebraMap]
      split_ifs <;> omega
  have hj0 : v.HasValue (jBar (ResidueField ↥A) - algebraMap (ResidueField ↥A) _ (ssValue Γ e)) 0 := by
    rw [Place.hasValue_iff_mem_and_eq_or_ord_sub_pos, map_zero, sub_zero]
    refine ⟨hfac _, ?_⟩
    by_cases h0 : (jBar (ResidueField ↥A) - algebraMap (ResidueField ↥A) _ (ssValue Γ e)) = 0
    · exact Or.inl h0
    · right; rw [hv, ord_charLGeomPlaceOfPoint_jqModC_sub_algebraMap, if_pos rfl]; exact zero_lt_one

  have hjmem : jBar (ResidueField ↥A) ∈ v.toValuationSubring := by
    have := add_mem (hfac (ssValue Γ e)) (v.algebraMap_mem' (ssValue Γ e))
    rwa [sub_add_cancel] at this
  have haeval : ∀ Q : Polynomial (ResidueField ↥A), Polynomial.aeval (jBar (ResidueField ↥A)) Q ∈ v.toValuationSubring := by
    intro Q
    rw [Polynomial.aeval_eq_sum_range]
    refine sum_mem fun n _ => ?_
    rw [Algebra.smul_def]
    exact mul_mem (v.algebraMap_mem' _) (pow_mem hjmem n)

  have hrest : (∏ e' ∈ Finset.univ.erase e, (jBar (ResidueField ↥A) - algebraMap (ResidueField ↥A) _ (ssValue Γ e'))) ∈ v.toValuationSubring :=
    prod_mem fun e' _ => hfac _
  obtain ⟨r₁, hr₁, -⟩ := v.exists_hasValue_of_surjective hvrat hrest
  obtain ⟨r₂, hr₂, -⟩ := v.exists_hasValue_of_surjective hvrat (haeval (P l))
  have hss : v.HasValue (ssPolyBar Γ) 0 := by
    have hsplit : ssPolyBar Γ = (jBar (ResidueField ↥A) - algebraMap (ResidueField ↥A) _ (ssValue Γ e)) *
        ∏ e' ∈ Finset.univ.erase e, (jBar (ResidueField ↥A) - algebraMap (ResidueField ↥A) _ (ssValue Γ e')) := by
      show (∏ e' : Fin (mAnnuli p), (jBar (ResidueField ↥A) - algebraMap (ResidueField ↥A) _ (ssValue Γ e'))) = _
      exact (Finset.mul_prod_erase (Finset.univ)
        (fun e' => jBar (ResidueField ↥A) - algebraMap (ResidueField ↥A) _ (ssValue Γ e')) (Finset.mem_univ e)).symm
    rw [hsplit]
    have := hj0.mul hr₁
    rwa [zero_mul] at this
  rw [hP]
  have := hss.mul hr₂
  rwa [zero_mul] at this

include hA in

private theorem _root_.ModularCurve.MultCovering.zeroChart_residue_goodFamilyZero_ne_zero' :
    ∃ hint : ∀ i, goodFamilyZero Φ.toFamData i ∈ (zeroChart Γ).integers,
      ∀ i, (zeroChart Γ).residue ⟨goodFamilyZero Φ.toFamData i, hint i⟩ ≠ 0 := by
  haveI : IsAlgClosed (ResidueField ↥A) := ValuationSubring.isAlgClosed_residueField_algebraicClosure_rat A
  obtain ⟨hint, -, -⟩ := Φ.t_inf A hA Γ
  have key : ∀ i, ∃ h : goodFamilyZero Φ.toFamData i ∈ (zeroChart Γ).integers,
      (zeroChart Γ).residue ⟨goodFamilyZero Φ.toFamData i, h⟩ ≠ 0 := fun i =>
    goodFamilyZero_mem_comap_integers_residue_ne_zero_of_chart A hA (infChart Γ) (infChart_mem_integers_iff p A Γ)
      (infChart_residue_eq_modularRedLocHom' p A Γ) (infChart_mem_nodes_iff p A Γ)
      (cuspZeroBar_not_mem_infChart_dom' p A Γ) (infChart_criterion p A Γ)
      Φ.toFamData i (exists_isContent_goodFamily p A hA Φ i) (t_ne_zero p Φ i) (hint i) (t_pole p Φ i)
  exact ⟨fun i => (key i).1, fun i => (key i).2⟩

p2m_export "ModularCurve.MultCovering" "zeroChart_residue_goodFamilyZero_ne_zero'"
include hA in

private theorem _root_.ModularCurve.MultCovering.goodFamilyZero_mem_zeroChart_integers : ∀ l : Fin r, goodFamilyZero Φ.toFamData l ∈ (zeroChart Γ).integers :=
  (zeroChart_residue_goodFamilyZero_ne_zero' p A hA Γ Φ).1

p2m_export "ModularCurve.MultCovering" "goodFamilyZero_mem_zeroChart_integers"
include hA Γ in

theorem one_le_hasseExp' : ∀ l : Fin r, 1 ≤ (l : ℕ) → 1 ≤ hasseExp Φ.toFamData l := by
  haveI : IsAlgClosed (ResidueField ↥A) := ValuationSubring.isAlgClosed_residueField_algebraicClosure_rat A
  intro l hl
  obtain ⟨hint, -, P, hP, -, -⟩ := Φ.t_inf A hA Γ
  obtain ⟨a, ha⟩ := ssJSet_nonempty (q := p) (k := ResidueField ↥A)
  obtain ⟨e, he⟩ := exists_ssValue_eq Γ a ha
  have hval := hasValue_zero_infChart_residue p A hA Γ Φ l hl hint P (hP l hl).2 e
  refine one_le_hasseExp_of_chart A hA (infChart Γ) (infChart_mem_integers_iff p A Γ)
    (infChart_residue_eq_modularRedLocHom' p A Γ) (infChart_mem_nodes_iff p A Γ)
    (cuspZeroBar_not_mem_infChart_dom' p A Γ) (infChart_criterion p A Γ)
    Φ.toFamData l (exists_isContent_goodFamily p A hA Φ l) (t_ne_zero p Φ l) (hint l) (t_pole p Φ l)
    ⟨ssValue Γ e, ssValue_mem_ssJSet Γ e, hval⟩

theorem hasseExp_zero' : ∀ l : Fin r, (l : ℕ) = 0 → hasseExp Φ.toFamData l = 0 := fun l hl =>
  hasseExp_eq_zero_of_t_eq_one Φ.toFamData l (Φ.t_zero l hl)

end Keyed

section Bound

open ModularCurve.PlaceSpecialization ModularCurve.PlaceSpecialization.LevelOneProlongationPair

variable (p : ℕ) [Fact p.Prime] (hp5 : 5 ≤ p) (A : ValuationSubring (AlgebraicClosure ℚ)) (hA : A.LiesOverPrime p)
  [DecidableEq (ResidueField ↥A)] [CharP (ResidueField ↥A) p] (Γ : ChartCtx p A) (Δ : AnnCtx Γ) {r : ℕ} (Φ : FamCtx p r)

include hA in

theorem exists_mem_dom_evalAt_eq_root (e : Fin (mAnnuli p)) (m : ℕ) (hm : 2 ≤ m) :
    ∃ c : AlgebraicClosure ℚ, c ^ m = (p : AlgebraicClosure ℚ) ∧ c ∈ A ∧
      ∃ Q ∈ (Δ.annOut e).dom, Q.evalAt (Δ.annOut e).param = c := by
  obtain ⟨c, hc⟩ := IsAlgClosed.exists_pow_nat_eq (p : AlgebraicClosure ℚ) (by omega : 0 < m)
  have hp0 : (p : AlgebraicClosure ℚ) ≠ 0 := by exact_mod_cast (Fact.out : p.Prime).ne_zero
  have hc0 : c ≠ 0 := by rintro rfl; rw [zero_pow (by omega)] at hc; exact hp0 hc.symm
  have hpA : (p : AlgebraicClosure ℚ) ∈ A := natCast_mem A p

  have hcA : c ∈ A := by
    by_contra h
    have hinv : c⁻¹ ∈ A := (A.mem_or_inv_mem c).resolve_left h
    have hp𝔪 : (⟨(p : AlgebraicClosure ℚ), hpA⟩ : ↥A) ∈ IsLocalRing.maximalIdeal ↥A := by
      rw [← ValuationSubring.coe_mem_nonunits_iff]; exact hA
    have hone : (⟨(p : AlgebraicClosure ℚ), hpA⟩ : ↥A) * (⟨c⁻¹, hinv⟩ : ↥A) ^ m = 1 := by
      apply Subtype.ext
      show (p : AlgebraicClosure ℚ) * (c⁻¹) ^ m = 1
      rw [← hc, inv_pow, mul_inv_cancel₀ (pow_ne_zero _ hc0)]
    have : (1 : ↥A) ∈ IsLocalRing.maximalIdeal ↥A := by
      rw [← hone]; exact Ideal.mul_mem_right _ _ hp𝔪
    exact (IsLocalRing.maximalIdeal.isMaximal ↥A).ne_top (Ideal.eq_top_of_isUnit_mem _ this isUnit_one)
  set cA : ↥A := ⟨c, hcA⟩ with hcA_def
  have hp𝔪 : (⟨(p : AlgebraicClosure ℚ), hpA⟩ : ↥A) ∈ IsLocalRing.maximalIdeal ↥A := by
    rw [← ValuationSubring.coe_mem_nonunits_iff]; exact hA
  have hcApow : cA ^ m = ⟨(p : AlgebraicClosure ℚ), hpA⟩ := Subtype.ext (by simpa [hcA_def] using hc)
  have hc𝔪 : cA ∈ IsLocalRing.maximalIdeal ↥A :=
    (IsLocalRing.maximalIdeal.isMaximal ↥A).isPrime.mem_of_pow_mem m (by rw [hcApow]; exact hp𝔪)

  have hmod : (Δ.annOut e).modulus = ((p : ℕ) : ↥A) ^ jWidth (ssValue Γ e) := by
    rw [Δ.modulus_eq' e]; exact Δ.modulus_eq e
  have hw : 1 ≤ jWidth (ssValue Γ e) := jWidth_pos _
  have hpnat : ((p : ℕ) : ↥A) = ⟨(p : AlgebraicClosure ℚ), hpA⟩ := Subtype.ext (by simp)
  have hdiv : ∃ m' ∈ IsLocalRing.maximalIdeal ↥A, ((Δ.annOut e).modulus : AlgebraicClosure ℚ) = c * m' := by
    refine ⟨cA ^ (m * jWidth (ssValue Γ e) - 1), ?_, ?_⟩
    · have h2 : 2 ≤ m * jWidth (ssValue Γ e) := le_trans (by omega) (Nat.mul_le_mul hm hw)
      exact Ideal.pow_mem_of_mem _ hc𝔪 _ (by omega)
    · rw [hmod, hpnat, ← hcApow, ← pow_mul]
      have : m * jWidth (ssValue Γ e) = (m * jWidth (ssValue Γ e) - 1) + 1 := by
        have : 1 ≤ m * jWidth (ssValue Γ e) := le_trans (by omega) (Nat.mul_le_mul (by omega : 1 ≤ m) hw)
        omega
      conv_lhs => rw [this, pow_succ]
      push_cast
      ring
  obtain ⟨Q, ⟨hQ, hQc⟩, -⟩ := (Δ.annOut e).existsUnique_evalAt_eq cA hc𝔪 (by exact hc0) hdiv
  exact ⟨c, hc, hcA, Q, hQ, hQc⟩

include hA in

theorem annOut_wide (μ : AbsoluteValue (AlgebraicClosure ℚ) ℝ) (hμp : μ (p : AlgebraicClosure ℚ) < 1)
    (e : Fin (mAnnuli p)) :
    ∃ Q₁ ∈ (Δ.annOut e).dom, ∃ Q₂ ∈ (Δ.annOut e).dom,
      μ (Q₁.evalAt (Δ.annOut e).param) ≠ μ (Q₂.evalAt (Δ.annOut e).param) := by
  obtain ⟨c₁, hc₁, -, Q₁, hQ₁, hQ₁c⟩ := exists_mem_dom_evalAt_eq_root p A hA Γ Δ e 2 le_rfl
  obtain ⟨c₂, hc₂, -, Q₂, hQ₂, hQ₂c⟩ := exists_mem_dom_evalAt_eq_root p A hA Γ Δ e 4 (by norm_num)
  refine ⟨Q₁, hQ₁, Q₂, hQ₂, ?_⟩
  rw [hQ₁c, hQ₂c]
  intro h
  have hμp0 : 0 < μ (p : AlgebraicClosure ℚ) := μ.pos (by exact_mod_cast (Fact.out : p.Prime).ne_zero)
  have h1 : μ c₁ ^ 4 = μ (p : AlgebraicClosure ℚ) ^ 2 := by
    rw [show (4 : ℕ) = 2 * 2 from rfl, pow_mul, ← map_pow, hc₁]
  have h2 : μ c₂ ^ 4 = μ (p : AlgebraicClosure ℚ) := by rw [← map_pow, hc₂]
  rw [h] at h1
  rw [h1] at h2

  nlinarith

end Bound

section WidthOne

open ModularCurve.PlaceSpecialization ModularCurve.PlaceSpecialization.LevelOneProlongationPair

variable (p : ℕ) [Fact p.Prime] (A : ValuationSubring (AlgebraicClosure ℚ)) (hA : A.LiesOverPrime p)
  [DecidableEq (ResidueField ↥A)] [CharP (ResidueField ↥A) p] (Γ : ChartCtx p A) (Δ : AnnCtx Γ) {r : ℕ} (Φ : FamCtx p r)

include hA Δ in

theorem twoEnd_bounds (μ : AbsoluteValue (AlgebraicClosure ℚ) ℝ) (hμp : μ (p : AlgebraicClosure ℚ) < 1)
    (hμA : ∀ a : AlgebraicClosure ℚ, a ∈ A ↔ μ a ≤ 1)
    (hint : ∀ l, goodFamily Φ l ∈ (infChart Γ).integers) (hres : ∀ l, (infChart Γ).residue ⟨goodFamily Φ l, hint l⟩ ≠ 0)
    (hint0 : ∀ l, goodFamilyZero Φ.toFamData l ∈ (zeroChart Γ).integers)
    (hres0 : ∀ l, (zeroChart Γ).residue ⟨goodFamilyZero Φ.toFamData l, hint0 l⟩ ≠ 0)
    (e : Fin (mAnnuli p)) (l : Fin r) :
    (μ (p : AlgebraicClosure ℚ) ^ jWidth (ssValue Γ e)) ^ (nodeTgt Γ e).ord ((infChart Γ).residue ⟨goodFamily Φ l, hint l⟩)
        ≤ μ (p : AlgebraicClosure ℚ) ^ hasseExp Φ.toFamData l ∧
      μ (p : AlgebraicClosure ℚ) ^ hasseExp Φ.toFamData l *
        (μ (p : AlgebraicClosure ℚ) ^ jWidth (ssValue Γ e))
          ^ (nodeSrc Γ e).ord ((zeroChart Γ).residue ⟨goodFamilyZero Φ.toFamData l, hint0 l⟩) ≤ 1 := by
  haveI : IsAlgClosed (ResidueField ↥A) := ValuationSubring.isAlgClosed_residueField_algebraicClosure_rat A
  haveI := hasPrincipalDivisors_modularFunctionFieldBar_unconditional (1 * p)
  set n := hasseExp Φ.toFamData l with hn
  have hp0 : (p : AlgebraicClosure ℚ) ≠ 0 := by exact_mod_cast (Fact.out : p.Prime).ne_zero
  have hdom : (Δ.annIn e).dom = (Δ.annOut e).dom := (Δ.dom_eq e).symm
  have hmodq : (Δ.annIn e).modulus = (Δ.annOut e).modulus := (Δ.modulus_eq' e).symm
  have hmod0 : ((Δ.annOut e).modulus : AlgebraicClosure ℚ) ≠ 0 := by
    rw [Δ.modulus_eq' e]; exact Δ.modulus_ne_zero e
  have htwo : (Δ.annIn e).param * (Δ.annOut e).param
      = algebraMap (AlgebraicClosure ℚ) _ ((Δ.annOut e).modulus : AlgebraicClosure ℚ) := by
    rw [mul_comm (Δ.annIn e).param (Δ.annOut e).param, Δ.modulus_eq' e]; exact Δ.param_mul_param e
  have hatt : (Δ.annOut e).IsAttached (infChart Γ) (nodeTgt Γ e) := Δ.attached_tgt e
  have hatt' : (Δ.annIn e).IsAttached (zeroChart Γ) (nodeSrc Γ e) := Δ.attached_src e
  have hwide := annOut_wide p A hA Γ Δ μ hμp e
  have hpole : ∀ Q ∈ (Δ.annOut e).dom, 0 ≤ Q.ord (Φ.t l) := by
    intro Q hQ
    by_contra hneg
    push_neg at hneg
    obtain rfl := t_pole p Φ l Q hneg
    rw [← hdom, Δ.mem_dom_iff] at hQ
    exact not_isSSCentred_of_mem_chartFst_dom Γ.R Γ.S₁ Γ.Wn Γ.hWn Γ.supply _
      (cuspInftyBar_mem_chartFst_dom Γ.R Γ.S₁ Γ.Wn Γ.hWn Γ.supply) _ (ssValue_mem_ssJSet Γ e) hQ
  have hcA : (p : AlgebraicClosure ℚ) ^ n ∈ A := pow_mem (natCast_mem A p) n
  have hmodval : ((Δ.annOut e).modulus : AlgebraicClosure ℚ) = (p : AlgebraicClosure ℚ) ^ jWidth (ssValue Γ e) := by
    rw [Δ.modulus_eq' e, Δ.modulus_eq e]; push_cast; rfl
  have hb := AlgebraicCurve.Annulus.abv_modulus_zpow_ord_residue_le_abv_of_isAttached_both_ends μ hμA
    (Δ.annOut e) (Δ.annIn e) hdom hmodq hmod0 htwo (infChart Γ) (nodeTgt Γ e) hatt (zeroChart Γ) (nodeSrc Γ e) hatt'
    hwide (Φ.t l) (hint l) (hres l) ((p : AlgebraicClosure ℚ) ^ n) (pow_ne_zero _ hp0) hcA
    (hint0 l) (hres0 l) hpole
  have hb' := AlgebraicCurve.Annulus.abv_mul_abv_modulus_zpow_ord_residue_le_one_of_isAttached_both_ends μ hμA
    (Δ.annOut e) (Δ.annIn e) hdom hmodq hmod0 htwo (infChart Γ) (nodeTgt Γ e) hatt (zeroChart Γ) (nodeSrc Γ e) hatt'
    hwide (Φ.t l) (hint l) (hres l) ((p : AlgebraicClosure ℚ) ^ n) (pow_ne_zero _ hp0) hcA
    (hint0 l) (hres0 l) hpole
  rw [hmodval, map_pow, map_pow] at hb hb'
  exact ⟨hb, hb'⟩

include hA Δ in

theorem exists_node_hasseExp_le_jWidth : ∀ l : Fin r, 1 ≤ (l : ℕ) → ∃ e : Fin (mAnnuli p),
    hasseExp Φ.toFamData l ≤ jWidth (ssValue Γ e) := by
  intro l hl1
  obtain ⟨μ, -, hμp, hμA⟩ :=
    ValuationSubring.exists_absoluteValue_isNonarchimedean_mem_iff_le_one_of_liesOverPrime (Fact.out : p.Prime) A hA
  obtain ⟨hint, hnode⟩ := infChart_nodeData_exists_node_of_member p A hA Γ Φ
  obtain ⟨e, he1⟩ := hnode l hl1
  obtain ⟨hint2, hres_ne⟩ := infChart_goodFamily_residue_ne_zero p A hA Γ Φ
  obtain ⟨hint0, hres0⟩ := zeroChart_residue_goodFamilyZero_ne_zero' p A hA Γ Φ
  obtain ⟨hb, -⟩ := twoEnd_bounds p A hA Γ Δ Φ μ hμp hμA hint hres_ne hint0 hres0 e l
  refine ⟨e, ?_⟩
  rw [he1, zpow_one] at hb
  have hμp0 : 0 < μ (p : AlgebraicClosure ℚ) := μ.pos (by exact_mod_cast (Fact.out : p.Prime).ne_zero)
  exact (pow_le_pow_iff_right_of_lt_one₀ hμp0 hμp).mp hb

include hA Δ in

theorem hasseExp_le_one_of_forall_widthOne (hw : ∀ e, ssValue Γ e ≠ 0 ∧ ssValue Γ e ≠ 1728) :
    ∀ l : Fin r, hasseExp Φ.toFamData l ≤ 1 := by
  intro l
  by_cases hl : (l : ℕ) = 0
  · rw [hasseExp_zero' p Φ l hl]; omega
  obtain ⟨e, he⟩ := exists_node_hasseExp_le_jWidth p A hA Γ Δ Φ l (by omega)
  rw [jWidth_of_ne (hw e).1 (hw e).2] at he
  exact he

end WidthOne

section Orth

open ModularCurve.PlaceSpecialization ModularCurve.PlaceSpecialization.LevelOneProlongationPair

variable (p : ℕ) [Fact p.Prime] {r : ℕ} (D : FamData p r)

namespace FamData p2m_export "ModularCurve.MultCovering.FamData" "t t_eq tRat" end FamData
end Orth

section OrthOne

open ModularCurve.PlaceSpecialization ModularCurve.PlaceSpecialization.LevelOneProlongationPair

variable (p : ℕ) [Fact p.Prime] {r : ℕ} (D : FamData p r)

end OrthOne

section OrthZ1

open ModularCurve.PlaceSpecialization ModularCurve.PlaceSpecialization.LevelOneProlongationPair

variable (p : ℕ) [Fact p.Prime] {r : ℕ} (D : FamData p r)

end OrthZ1

end ModularCurve.MultCovering

namespace ModularCurve
p2m_export "ModularCurve" "embDegree embDivisor IsEmbBasis frickeInvolutionFull cuspInftyBar modularFunctionFieldFull modularFunctionFieldBar algebraMap_laurentSeries_eq_single coeffEmb coeffEmb_coeff coeffEmb_mem_laurentBaseChange ssJSet PlaceSpecialization.LevelOneProlongationPair jqModC modularFunctionFieldC jqModC_mem modularFunctionFieldC_one PlaceSpecialization ratFuncEquivCharLOneC charLGeomPlaceEquiv charLGeomPlaceOfPoint charLGeomPlaceOfPoint_injective transcendental_jqModC CharPReduction.integralCoeffs CharPReduction.coeffRed_coeff CharPReduction.modularLocalized CharPReduction.modularRedLocHom frickeInvolutionBar cuspZeroBar cuspZeroBar_def jWidth jWidth_of_ne jWidth_eq_ite jWidth_pos jWidth_eq_one_or hasPrincipalDivisors_modularFunctionFieldBar_unconditional coeffEmb_smul_coeff_mem_and_not_mem_nonunits_of_le_padicValRat exists_isLeast_padicValRat_coeff_of_mul_coeffEmb_coeff_mem ssJSet_nonempty ComponentChart.residue_frickeInvolutionBar_eq_zero_of_hasValue_zero_of_forall_pole_eq_cuspInftyBar exists_mul_coeff_frickeInvolutionBar_mem_of_mem_riemannRochSpace_cuspInftyBar ComponentChart.exists_residue_frickeInvolutionBar_eq_algebraMap_of_forall_pole_eq_cuspInftyBar CharPReduction.modularRedLocHom_eq_coeffRed ord_charLGeomPlaceOfPoint_jqModC_sub_algebraMap isRational_place_modularFunctionFieldC_one zero_mem_ssJSet_iff exists_prod_mul_eq_aeval_of_forall_ord_nonneg_of_forall_neg_one_le_ord ord_charLGeomPlaceEquiv_placeInfty_jqModC MultCovering.mem_zeroChart_nodes_iff ofNat1728_mem_ssJSet_iff MultCovering.exists_combination_hasseExp_two_eq_prod_widthOne MultCovering.ord_nodeSrc_zeroChart_residue_of_digits MultCovering.ord_nodeSrc_zeroChart_residue_sub_algebraMap_eq_one_of_digits MultCovering.exists_hasseExp_eq_one_unramified_and_separates MultCovering.exists_rootMultiplicity_ssValue_minimal MultCovering.exists_famData_of_bifiltered_digits"
namespace MultCovering
p2m_export "ModularCurve.MultCovering" "FamData zeroSeries coe_frickeInvolutionBar_t hasseContent hasseExp goodFamilyZero ssPolyBar FamCtx goodFamily jBar mAnnuli modulusExp Fbar ChartCtx infChart zeroChart chart ssValue ssValue_mem_ssJSet ssValue_injective exists_ssValue_eq nodeSrc nodeTgt AnnCtx cuspZeroBar_not_mem_infChart_dom infChart_nodeData_exists_node_of_member infChart_goodFamily_residue_ne_zero eq_mAnnuli_add_one_of_isEmbBasis mem_zeroChart_nodes_iff exists_combination_hasseExp_two_eq_prod_widthOne ord_nodeSrc_zeroChart_residue_eq_neg_ord_nodeTgt_of_hasseExp_eq_jWidth_mul ord_nodeTgt_infChart_residue_of_digits ord_nodeSrc_zeroChart_residue_of_digits ord_nodeSrc_zeroChart_residue_sub_algebraMap_eq_one_of_digits exists_hasseExp_eq_one_unramified_and_separates exists_rootMultiplicity_ssValue_minimal exists_famData_of_bifiltered_digits"
p2m_open "ModularCurve.MultCovering ModularCurve~jBar"
section ContentTwo

open ModularCurve.PlaceSpecialization ModularCurve.PlaceSpecialization.LevelOneProlongationPair Polynomial

variable (p : ℕ) [Fact p.Prime] (A : ValuationSubring (AlgebraicClosure ℚ)) (hA : A.LiesOverPrime p)
  [DecidableEq (ResidueField ↥A)] [CharP (ResidueField ↥A) p] (Γ : ChartCtx p A) (Δ : AnnCtx Γ) {r : ℕ} (Φ : FamCtx p r)

theorem ssPolyBar_eq_aeval :
    ssPolyBar Γ = aeval (jBar (ResidueField ↥A)) (∏ e : Fin (mAnnuli p), (X - C (ssValue Γ e))) := by
  rw [ssPolyBar, map_prod]
  refine Finset.prod_congr rfl fun e _ => ?_
  rw [map_sub, aeval_X, aeval_C]

theorem rootMultiplicity_prod_X_sub_C (e : Fin (mAnnuli p)) :
    (∏ e' : Fin (mAnnuli p), (X - C (ssValue Γ e'))).rootMultiplicity (ssValue Γ e) = 1 := by
  classical
  have hne : (∏ e' : Fin (mAnnuli p), (X - C (ssValue Γ e'))) ≠ 0 :=
    Finset.prod_ne_zero_iff.mpr fun e' _ => X_sub_C_ne_zero _
  rw [← Polynomial.count_roots, Polynomial.roots_prod _ _ hne]
  simp only [Polynomial.roots_X_sub_C, Multiset.count_bind, Multiset.count_singleton]
  rw [show (Finset.univ.val.map fun e' : Fin (mAnnuli p) => if ssValue Γ e = ssValue Γ e' then 1 else 0).sum
      = ∑ e' : Fin (mAnnuli p), (if ssValue Γ e = ssValue Γ e' then 1 else 0) from rfl]
  rw [Finset.sum_eq_single e]
  · simp
  · intro e' _ hne'
    rw [if_neg]
    exact fun h => hne' ((ssValue_injective Γ) h).symm
  · simp

include hA Δ in

theorem hasseExp_le_jWidth_mul (l : Fin r) (hl : 1 ≤ (l : ℕ))
    (hint : ∀ l, Φ.t l ∈ (infChart Γ).integers)
    (P : Polynomial (ResidueField ↥A)) (hP0 : P ≠ 0)
    (hres : (infChart Γ).residue ⟨Φ.t l, hint l⟩ = ssPolyBar Γ * aeval (jBar (ResidueField ↥A)) P)
    (e : Fin (mAnnuli p)) :
    hasseExp Φ.toFamData l ≤ jWidth (ssValue Γ e) * (1 + P.rootMultiplicity (ssValue Γ e)) := by
  haveI : IsAlgClosed (ResidueField ↥A) := ValuationSubring.isAlgClosed_residueField_algebraicClosure_rat A
  obtain ⟨μ, -, hμp, hμA⟩ :=
    ValuationSubring.exists_absoluteValue_isNonarchimedean_mem_iff_le_one_of_liesOverPrime (Fact.out : p.Prime) A hA
  obtain ⟨hint2, hres_ne⟩ := infChart_goodFamily_residue_ne_zero p A hA Γ Φ
  obtain ⟨hint0, hres0⟩ := zeroChart_residue_goodFamilyZero_ne_zero' p A hA Γ Φ
  obtain ⟨hb, -⟩ := twoEnd_bounds p A hA Γ Δ Φ μ hμp hμA hint2 hres_ne hint0 hres0 e l
  have hord : (nodeTgt Γ e).ord ((infChart Γ).residue ⟨goodFamily Φ l, hint2 l⟩) = 1 + P.rootMultiplicity (ssValue Γ e) := by
    have e1 : (infChart Γ).residue ⟨goodFamily Φ l, hint2 l⟩ = ssPolyBar Γ * aeval (jBar (ResidueField ↥A)) P := hres
    rw [e1, ssPolyBar_eq_aeval, ← map_mul]
    have hne : (∏ e' : Fin (mAnnuli p), (X - C (ssValue Γ e'))) * P ≠ 0 :=
      mul_ne_zero (Finset.prod_ne_zero_iff.mpr fun e' _ => X_sub_C_ne_zero _) hP0
    rw [show nodeTgt Γ e = charLGeomPlaceOfPoint (ResidueField ↥A) (ssValue Γ e) from rfl,
      show (jBar (ResidueField ↥A)) = P2MF2J.jB (ResidueField ↥A) from rfl,
      P2MF2J.ord_charLGeomPlaceOfPoint_aeval _ _ _ hne, Polynomial.rootMultiplicity_mul hne,
      rootMultiplicity_prod_X_sub_C]
    push_cast
    ring
  rw [hord] at hb
  have hp0 : (p : AlgebraicClosure ℚ) ≠ 0 := by exact_mod_cast (Fact.out : p.Prime).ne_zero
  have hμp0 : 0 < μ (p : AlgebraicClosure ℚ) := μ.pos hp0
  have h1 : μ (p : AlgebraicClosure ℚ) ^ (((jWidth (ssValue Γ e) * (1 + P.rootMultiplicity (ssValue Γ e)) : ℕ) : ℤ))
      ≤ μ (p : AlgebraicClosure ℚ) ^ ((hasseExp Φ.toFamData l : ℕ) : ℤ) := by
    rw [zpow_natCast, zpow_natCast, pow_mul]
    have : (μ (p : AlgebraicClosure ℚ) ^ jWidth (ssValue Γ e)) ^ ((1 : ℤ) + (P.rootMultiplicity (ssValue Γ e) : ℤ))
        = (μ (p : AlgebraicClosure ℚ) ^ jWidth (ssValue Γ e)) ^ (1 + P.rootMultiplicity (ssValue Γ e)) := by
      rw [← zpow_natCast]; push_cast; rfl
    rw [← this]; exact hb
  have h2 := (zpow_le_zpow_iff_right_of_lt_one₀ hμp0 hμp).mp h1
  exact_mod_cast h2

include hA Δ in

theorem hasseExp_le_two_of_thirteen_le' (hp13 : 13 ≤ p) : ∀ l : Fin r, hasseExp Φ.toFamData l ≤ 2 := by
  classical
  haveI : IsAlgClosed (ResidueField ↥A) := ValuationSubring.isAlgClosed_residueField_algebraicClosure_rat A
  intro l
  by_cases hl0 : (l : ℕ) = 0
  · rw [hasseExp_zero' p Φ l hl0]; omega
  have hl : 1 ≤ (l : ℕ) := by omega
  by_contra h3
  push_neg at h3
  obtain ⟨hint, -, P, hP, hLI, -⟩ := Φ.t_inf A hA Γ
  obtain ⟨hdeg, hres⟩ := hP l hl
  have hP0 : P l ≠ 0 := hLI.ne_zero ⟨l, hl⟩
  have hmult : ∀ e : Fin (mAnnuli p), 3 ≤ jWidth (ssValue Γ e) + (P l).rootMultiplicity (ssValue Γ e) := by
    intro e
    have hb := hasseExp_le_jWidth_mul p A hA Γ Δ Φ l hl hint (P l) hP0 hres e
    have hw := jWidth_eq_one_or (ssValue Γ e)
    rcases hw with hw | hw | hw <;> rw [hw] at hb ⊢ <;> omega
  have hsum_mult : ∑ e : Fin (mAnnuli p), (P l).rootMultiplicity (ssValue Γ e) ≤ (P l).natDegree := by
    calc ∑ e : Fin (mAnnuli p), (P l).rootMultiplicity (ssValue Γ e)
        = ∑ a ∈ Finset.univ.image (ssValue Γ), (P l).rootMultiplicity a := by
          rw [Finset.sum_image (fun x _ y _ h => ssValue_injective Γ h)]
      _ = ∑ a ∈ Finset.univ.image (ssValue Γ), (P l).roots.count a := by
          refine Finset.sum_congr rfl fun a _ => ?_; rw [Polynomial.count_roots]
      _ = ∑ a ∈ (Finset.univ.image (ssValue Γ)).filter (· ∈ (P l).roots.toFinset), (P l).roots.count a := by
          rw [Finset.sum_filter]
          refine Finset.sum_congr rfl fun a _ => ?_
          split_ifs with h
          · rfl
          · exact Multiset.count_eq_zero_of_notMem (fun hm => h (Multiset.mem_toFinset.mpr hm))
      _ ≤ ∑ a ∈ (P l).roots.toFinset, (P l).roots.count a :=
          Finset.sum_le_sum_of_subset_of_nonneg (fun a ha => (Finset.mem_filter.mp ha).2) (fun _ _ _ => Nat.zero_le _)
      _ = (P l).roots.card := Multiset.toFinset_sum_count_eq _
      _ ≤ (P l).natDegree := Polynomial.card_roots' _
  set m := mAnnuli p with hm
  have hcount0 : (Finset.univ.filter fun e : Fin (mAnnuli p) => ssValue Γ e = 0).card ≤ 1 :=
    Finset.card_le_one.mpr fun a ha b hb => ssValue_injective Γ
      ((Finset.mem_filter.mp ha).2.trans (Finset.mem_filter.mp hb).2.symm)
  have hcount1728 : (Finset.univ.filter fun e : Fin (mAnnuli p) => ssValue Γ e = 1728).card ≤ 1 :=
    Finset.card_le_one.mpr fun a ha b hb => ssValue_injective Γ
      ((Finset.mem_filter.mp ha).2.trans (Finset.mem_filter.mp hb).2.symm)
  have hwle : ∀ e : Fin (mAnnuli p), jWidth (ssValue Γ e)
      ≤ 1 + 2 * (if ssValue Γ e = 0 then 1 else 0) + (if ssValue Γ e = 1728 then 1 else 0) := by
    intro e
    rw [jWidth_eq_ite]
    split_ifs <;> omega
  have hsumw : ∑ e : Fin (mAnnuli p), jWidth (ssValue Γ e) ≤ m + 3 := by
    have h1 : ∑ e : Fin (mAnnuli p), jWidth (ssValue Γ e)
        ≤ ∑ e : Fin (mAnnuli p), (1 + 2 * (if ssValue Γ e = 0 then 1 else 0) + (if ssValue Γ e = 1728 then 1 else 0)) :=
      Finset.sum_le_sum fun e _ => hwle e
    have h2 : ∑ e : Fin (mAnnuli p), (1 + 2 * (if ssValue Γ e = 0 then 1 else 0) + (if ssValue Γ e = 1728 then 1 else 0))
        = m + 2 * (Finset.univ.filter fun e : Fin (mAnnuli p) => ssValue Γ e = 0).card
          + (Finset.univ.filter fun e : Fin (mAnnuli p) => ssValue Γ e = 1728).card := by
      rw [Finset.sum_add_distrib, Finset.sum_add_distrib, ← Finset.mul_sum, Finset.sum_boole, Finset.sum_boole]
      simp [hm]
    omega
  have hsum3 : 3 * m ≤ ∑ e : Fin (mAnnuli p), (jWidth (ssValue Γ e) + (P l).rootMultiplicity (ssValue Γ e)) := by
    have : ∑ _e : Fin (mAnnuli p), (3 : ℕ) = 3 * m := by simp [hm, mul_comm]
    rw [← this]
    exact Finset.sum_le_sum fun e _ => hmult e
  rw [Finset.sum_add_distrib] at hsum3
  have hdeg' : (P l).natDegree + 1 ≤ m := hdeg
  have hm2 : m ≤ 2 := by omega
  have hsumw_ge : 2 * m + 1 ≤ ∑ e : Fin (mAnnuli p), jWidth (ssValue Γ e) := by omega
  have hex0 : ∃ e : Fin (mAnnuli p), ssValue Γ e = 0 := by
    by_contra hno
    push_neg at hno
    have hwle' : ∀ e : Fin (mAnnuli p), jWidth (ssValue Γ e) ≤ 1 + (if ssValue Γ e = 1728 then 1 else 0) := by
      intro e; rw [jWidth_eq_ite, if_neg (hno e)]; split_ifs <;> omega
    have h1 : ∑ e : Fin (mAnnuli p), jWidth (ssValue Γ e) ≤ ∑ e : Fin (mAnnuli p), (1 + (if ssValue Γ e = 1728 then 1 else 0)) :=
      Finset.sum_le_sum fun e _ => hwle' e
    have h2 : ∑ e : Fin (mAnnuli p), (1 + (if ssValue Γ e = 1728 then 1 else 0))
        = m + (Finset.univ.filter fun e : Fin (mAnnuli p) => ssValue Γ e = 1728).card := by
      rw [Finset.sum_add_distrib, Finset.sum_boole]; simp [hm]
    omega
  obtain ⟨e0, he0⟩ := hex0
  have h0mem : (0 : ResidueField ↥A) ∈ ssJSet p (ResidueField ↥A) := he0 ▸ ssValue_mem_ssJSet Γ e0
  have hp5 : 5 ≤ p := le_trans (by norm_num) hp13
  have hp3 : p % 3 = 2 := (ModularCurve.zero_mem_ssJSet_iff p hp5 (ResidueField ↥A)).mp h0mem
  have hdiv : 1 ≤ p / 12 := (Nat.le_div_iff_mul_le (by norm_num)).mpr (by omega)
  have hmform : m = p / 12 + (if p % 3 = 2 then 1 else 0) + (if p % 4 = 3 then 1 else 0) := by rw [hm]; rfl
  rw [if_pos hp3] at hmform
  have hex1728 : ∃ e : Fin (mAnnuli p), ssValue Γ e = 1728 := by
    by_contra hno
    push_neg at hno
    have hwle' : ∀ e : Fin (mAnnuli p), jWidth (ssValue Γ e) ≤ 1 + 2 * (if ssValue Γ e = 0 then 1 else 0) := by
      intro e; rw [jWidth_eq_ite]
      by_cases h1 : ssValue Γ e = 0
      · rw [if_pos h1, if_pos h1]
      · rw [if_neg h1, if_neg h1, if_neg (hno e)]
    have h1 : ∑ e : Fin (mAnnuli p), jWidth (ssValue Γ e) ≤ ∑ e : Fin (mAnnuli p), (1 + 2 * (if ssValue Γ e = 0 then 1 else 0)) :=
      Finset.sum_le_sum fun e _ => hwle' e
    have h2 : ∑ e : Fin (mAnnuli p), (1 + 2 * (if ssValue Γ e = 0 then 1 else 0))
        = m + 2 * (Finset.univ.filter fun e : Fin (mAnnuli p) => ssValue Γ e = 0).card := by
      rw [Finset.sum_add_distrib, ← Finset.mul_sum, Finset.sum_boole]; simp [hm]
    split_ifs at hmform <;> omega
  obtain ⟨e1, he1⟩ := hex1728
  have h1728mem : (1728 : ResidueField ↥A) ∈ ssJSet p (ResidueField ↥A) := he1 ▸ ssValue_mem_ssJSet Γ e1
  have hp4 : p % 4 = 3 := (ModularCurve.ofNat1728_mem_ssJSet_iff p hp5 (ResidueField ↥A)).mp h1728mem
  rw [if_pos hp4] at hmform
  omega

end ContentTwo
end ModularCurve.MultCovering

namespace ModularCurve
p2m_export "ModularCurve" "embDegree embDivisor IsEmbBasis frickeInvolutionFull cuspInftyBar modularFunctionFieldFull modularFunctionFieldBar algebraMap_laurentSeries_eq_single coeffEmb coeffEmb_coeff coeffEmb_mem_laurentBaseChange ssJSet PlaceSpecialization.LevelOneProlongationPair jqModC modularFunctionFieldC jqModC_mem modularFunctionFieldC_one PlaceSpecialization ratFuncEquivCharLOneC charLGeomPlaceEquiv charLGeomPlaceOfPoint charLGeomPlaceOfPoint_injective transcendental_jqModC CharPReduction.integralCoeffs CharPReduction.coeffRed_coeff CharPReduction.modularLocalized CharPReduction.modularRedLocHom frickeInvolutionBar cuspZeroBar cuspZeroBar_def jWidth jWidth_of_ne jWidth_eq_ite jWidth_pos jWidth_eq_one_or hasPrincipalDivisors_modularFunctionFieldBar_unconditional coeffEmb_smul_coeff_mem_and_not_mem_nonunits_of_le_padicValRat exists_isLeast_padicValRat_coeff_of_mul_coeffEmb_coeff_mem ssJSet_nonempty ComponentChart.residue_frickeInvolutionBar_eq_zero_of_hasValue_zero_of_forall_pole_eq_cuspInftyBar exists_mul_coeff_frickeInvolutionBar_mem_of_mem_riemannRochSpace_cuspInftyBar ComponentChart.exists_residue_frickeInvolutionBar_eq_algebraMap_of_forall_pole_eq_cuspInftyBar CharPReduction.modularRedLocHom_eq_coeffRed ord_charLGeomPlaceOfPoint_jqModC_sub_algebraMap isRational_place_modularFunctionFieldC_one zero_mem_ssJSet_iff exists_prod_mul_eq_aeval_of_forall_ord_nonneg_of_forall_neg_one_le_ord ord_charLGeomPlaceEquiv_placeInfty_jqModC MultCovering.mem_zeroChart_nodes_iff ofNat1728_mem_ssJSet_iff MultCovering.exists_combination_hasseExp_two_eq_prod_widthOne MultCovering.ord_nodeSrc_zeroChart_residue_of_digits MultCovering.ord_nodeSrc_zeroChart_residue_sub_algebraMap_eq_one_of_digits MultCovering.exists_hasseExp_eq_one_unramified_and_separates MultCovering.exists_rootMultiplicity_ssValue_minimal MultCovering.exists_famData_of_bifiltered_digits"
namespace MultCovering
p2m_export "ModularCurve.MultCovering" "FamData zeroSeries coe_frickeInvolutionBar_t hasseContent hasseExp goodFamilyZero ssPolyBar FamCtx goodFamily jBar mAnnuli modulusExp Fbar ChartCtx infChart zeroChart chart ssValue ssValue_mem_ssJSet ssValue_injective exists_ssValue_eq nodeSrc nodeTgt AnnCtx cuspZeroBar_not_mem_infChart_dom infChart_nodeData_exists_node_of_member infChart_goodFamily_residue_ne_zero eq_mAnnuli_add_one_of_isEmbBasis mem_zeroChart_nodes_iff exists_combination_hasseExp_two_eq_prod_widthOne ord_nodeSrc_zeroChart_residue_eq_neg_ord_nodeTgt_of_hasseExp_eq_jWidth_mul ord_nodeTgt_infChart_residue_of_digits ord_nodeSrc_zeroChart_residue_of_digits ord_nodeSrc_zeroChart_residue_sub_algebraMap_eq_one_of_digits exists_hasseExp_eq_one_unramified_and_separates exists_rootMultiplicity_ssValue_minimal exists_famData_of_bifiltered_digits"
p2m_open "ModularCurve.MultCovering ModularCurve~jBar"
section SpanWidthOne

open ModularCurve.PlaceSpecialization ModularCurve.PlaceSpecialization.LevelOneProlongationPair Polynomial

variable (p : ℕ) [Fact p.Prime] (A : ValuationSubring (AlgebraicClosure ℚ)) (hA : A.LiesOverPrime p)
  [DecidableEq (ResidueField ↥A)] [CharP (ResidueField ↥A) p] (Γ : ChartCtx p A) (Δ : AnnCtx Γ) {r : ℕ} (Φ : FamCtx p r)

include hA Δ in

theorem hasseExp_add_jWidth_mul_ord_nonneg (hint : ∀ l, goodFamilyZero Φ.toFamData l ∈ (zeroChart Γ).integers)
    (e : Fin (mAnnuli p)) (l : Fin r) :
    0 ≤ (hasseExp Φ.toFamData l : ℤ) + (jWidth (ssValue Γ e) : ℤ)
      * (nodeSrc Γ e).ord ((zeroChart Γ).residue ⟨goodFamilyZero Φ.toFamData l, hint l⟩) := by
  haveI : IsAlgClosed (ResidueField ↥A) := ValuationSubring.isAlgClosed_residueField_algebraicClosure_rat A
  obtain ⟨μ, -, hμp, hμA⟩ :=
    ValuationSubring.exists_absoluteValue_isNonarchimedean_mem_iff_le_one_of_liesOverPrime (Fact.out : p.Prime) A hA
  obtain ⟨hint2, hres_ne⟩ := infChart_goodFamily_residue_ne_zero p A hA Γ Φ
  obtain ⟨hint0, hres0⟩ := zeroChart_residue_goodFamilyZero_ne_zero' p A hA Γ Φ
  obtain ⟨-, hb'⟩ := twoEnd_bounds p A hA Γ Δ Φ μ hμp hμA hint2 hres_ne hint0 hres0 e l
  have hp0 : (p : AlgebraicClosure ℚ) ≠ 0 := by exact_mod_cast (Fact.out : p.Prime).ne_zero
  have hμp0 : 0 < μ (p : AlgebraicClosure ℚ) := μ.pos hp0
  set n := hasseExp Φ.toFamData l
  set w := jWidth (ssValue Γ e)
  set a' := (nodeSrc Γ e).ord ((zeroChart Γ).residue ⟨goodFamilyZero Φ.toFamData l, hint0 l⟩) with ha'
  have hz : μ (p : AlgebraicClosure ℚ) ^ ((n : ℤ) + (w : ℤ) * a') ≤ 1 := by
    rw [zpow_add₀ hμp0.ne', zpow_mul, zpow_natCast, zpow_natCast]; exact hb'
  exact (zpow_le_one_iff_right_of_lt_one₀ hμp0 hμp).mp hz

end SpanWidthOne
end ModularCurve.MultCovering

namespace ModularCurve
p2m_export "ModularCurve" "embDegree embDivisor IsEmbBasis frickeInvolutionFull cuspInftyBar modularFunctionFieldFull modularFunctionFieldBar algebraMap_laurentSeries_eq_single coeffEmb coeffEmb_coeff coeffEmb_mem_laurentBaseChange ssJSet PlaceSpecialization.LevelOneProlongationPair jqModC modularFunctionFieldC jqModC_mem modularFunctionFieldC_one PlaceSpecialization ratFuncEquivCharLOneC charLGeomPlaceEquiv charLGeomPlaceOfPoint charLGeomPlaceOfPoint_injective transcendental_jqModC CharPReduction.integralCoeffs CharPReduction.coeffRed_coeff CharPReduction.modularLocalized CharPReduction.modularRedLocHom frickeInvolutionBar cuspZeroBar cuspZeroBar_def jWidth jWidth_of_ne jWidth_eq_ite jWidth_pos jWidth_eq_one_or hasPrincipalDivisors_modularFunctionFieldBar_unconditional coeffEmb_smul_coeff_mem_and_not_mem_nonunits_of_le_padicValRat exists_isLeast_padicValRat_coeff_of_mul_coeffEmb_coeff_mem ssJSet_nonempty ComponentChart.residue_frickeInvolutionBar_eq_zero_of_hasValue_zero_of_forall_pole_eq_cuspInftyBar exists_mul_coeff_frickeInvolutionBar_mem_of_mem_riemannRochSpace_cuspInftyBar ComponentChart.exists_residue_frickeInvolutionBar_eq_algebraMap_of_forall_pole_eq_cuspInftyBar CharPReduction.modularRedLocHom_eq_coeffRed ord_charLGeomPlaceOfPoint_jqModC_sub_algebraMap isRational_place_modularFunctionFieldC_one zero_mem_ssJSet_iff exists_prod_mul_eq_aeval_of_forall_ord_nonneg_of_forall_neg_one_le_ord ord_charLGeomPlaceEquiv_placeInfty_jqModC MultCovering.mem_zeroChart_nodes_iff ofNat1728_mem_ssJSet_iff MultCovering.exists_combination_hasseExp_two_eq_prod_widthOne MultCovering.ord_nodeSrc_zeroChart_residue_of_digits MultCovering.ord_nodeSrc_zeroChart_residue_sub_algebraMap_eq_one_of_digits MultCovering.exists_hasseExp_eq_one_unramified_and_separates MultCovering.exists_rootMultiplicity_ssValue_minimal MultCovering.exists_famData_of_bifiltered_digits"
namespace MultCovering
p2m_export "ModularCurve.MultCovering" "FamData zeroSeries coe_frickeInvolutionBar_t hasseContent hasseExp goodFamilyZero ssPolyBar FamCtx goodFamily jBar mAnnuli modulusExp Fbar ChartCtx infChart zeroChart chart ssValue ssValue_mem_ssJSet ssValue_injective exists_ssValue_eq nodeSrc nodeTgt AnnCtx cuspZeroBar_not_mem_infChart_dom infChart_nodeData_exists_node_of_member infChart_goodFamily_residue_ne_zero eq_mAnnuli_add_one_of_isEmbBasis mem_zeroChart_nodes_iff exists_combination_hasseExp_two_eq_prod_widthOne ord_nodeSrc_zeroChart_residue_eq_neg_ord_nodeTgt_of_hasseExp_eq_jWidth_mul ord_nodeTgt_infChart_residue_of_digits ord_nodeSrc_zeroChart_residue_of_digits ord_nodeSrc_zeroChart_residue_sub_algebraMap_eq_one_of_digits exists_hasseExp_eq_one_unramified_and_separates exists_rootMultiplicity_ssValue_minimal exists_famData_of_bifiltered_digits"
p2m_open "ModularCurve.MultCovering ModularCurve~jBar"
section CensusExport

open ModularCurve.PlaceSpecialization ModularCurve.PlaceSpecialization.LevelOneProlongationPair Polynomial

variable (p : ℕ) [Fact p.Prime] (A : ValuationSubring (AlgebraicClosure ℚ)) (hA : A.LiesOverPrime p)
  [DecidableEq (ResidueField ↥A)] [CharP (ResidueField ↥A) p] (Γ : ChartCtx p A) (Δ : AnnCtx Γ) {r : ℕ} (Φ : FamCtx p r)

end CensusExport
end ModularCurve.MultCovering

namespace P2MW8

p2m_open "AlgebraicCurve IsLocalRing ModularCurve~jBar P2MW.S_ModularCurve_MultCovering_exists_unimodular_famData_wideCertificates.ModularCurve ModularCurve.MultCovering P2MW.S_ModularCurve_MultCovering_exists_unimodular_famData_wideCertificates.ModularCurve.MultCovering"

variable {p : ℕ} [Fact p.Prime] {r : ℕ}

section Charts

variable (A : ValuationSubring (AlgebraicClosure ℚ)) (hA : A.LiesOverPrime p)
  [DecidableEq (ResidueField ↥A)] [CharP (ResidueField ↥A) p] (Γ : ChartCtx p A)

end Charts

end P2MW8

set_option autoImplicit false
set_option maxHeartbeats 1600000
set_option synthInstance.maxHeartbeats 1600000

namespace P2MW8

p2m_open "AlgebraicCurve IsLocalRing ModularCurve~jBar P2MW.S_ModularCurve_MultCovering_exists_unimodular_famData_wideCertificates.ModularCurve ModularCurve.MultCovering P2MW.S_ModularCurve_MultCovering_exists_unimodular_famData_wideCertificates.ModularCurve.MultCovering Polynomial"

variable {p : ℕ} [Fact p.Prime] (A : ValuationSubring (AlgebraicClosure ℚ)) (hA : A.LiesOverPrime p)
  [DecidableEq (ResidueField ↥A)] [CharP (ResidueField ↥A) p] (Γ : ChartCtx p A)

theorem rootMultiplicity_eq_zero_iff_eval_ne_zero {k : Type*} [CommRing k] [IsDomain k] {Q : Polynomial k}
    (hQ : Q ≠ 0) (a : k) : Q.rootMultiplicity a = 0 ↔ Q.eval a ≠ 0 := by
  rw [Polynomial.rootMultiplicity_eq_zero_iff]
  exact ⟨fun h hroot => hQ (h hroot), fun h hroot => absurd hroot h⟩

section Numerator

variable {r : ℕ}

end Numerator

end P2MW8

set_option autoImplicit false
set_option maxHeartbeats 1600000
set_option synthInstance.maxHeartbeats 1600000

namespace P2MW8

p2m_open "AlgebraicCurve IsLocalRing ModularCurve~jBar P2MW.S_ModularCurve_MultCovering_exists_unimodular_famData_wideCertificates.ModularCurve ModularCurve.MultCovering P2MW.S_ModularCurve_MultCovering_exists_unimodular_famData_wideCertificates.ModularCurve.MultCovering Polynomial"

section Values

variable {K F : Type*} [Field K] [Field F] [Algebra K F]

theorem hasValue_evalAt (v : Place K F) (hv : v.IsRational) {f : F} (hf : f ∈ v.toValuationSubring) :
    v.HasValue f (v.evalAt f) :=
  ⟨hf, (v.algebraMap_evalAt hv hf).symm⟩

theorem hasValue_const_smul {v : Place K F} {g : F} {a : K} (h : v.HasValue g a) (c : K) :
    v.HasValue (c • g) (c * a) := by
  rw [Algebra.smul_def]; exact (Place.hasValue_algebraMap v c).mul h

theorem hasValue_neg {v : Place K F} {g : F} {a : K} (h : v.HasValue g a) : v.HasValue (-g) (-a) := by
  have := hasValue_const_smul h (-1)
  simpa using this

theorem hasValue_sub {v : Place K F} {g g' : F} {a a' : K} (h : v.HasValue g a) (h' : v.HasValue g' a') :
    v.HasValue (g - g') (a - a') := by
  have := P2MF2J.HasValue.add h (hasValue_neg h')
  simpa [sub_eq_add_neg] using this

theorem ord_eq_zero_iff_value_ne_zero {v : Place K F} {g : F} {a : K} (h : v.HasValue g a) (hg : g ≠ 0) :
    v.ord g = 0 ↔ a ≠ 0 := by
  constructor
  · intro h0 ha
    subst ha
    rw [Place.hasValue_iff_mem_and_eq_or_ord_sub_pos, map_zero, sub_zero] at h
    rcases h.2 with h1 | h1
    · exact hg h1
    · omega
  · exact h.ord_eq_zero

theorem ord_sub_pos_of_hasValue {v : Place K F} {g : F} {a : K} (h : v.HasValue g a) (hne : g ≠ algebraMap K F a) :
    0 < v.ord (g - algebraMap K F a) := by
  rw [Place.hasValue_iff_mem_and_eq_or_ord_sub_pos] at h
  rcases h.2 with h1 | h1
  · exact absurd h1 hne
  · exact h1

end Values

section JLineDeriv

variable (k : Type*) [Field k] [DecidableEq k]

def HasDerivVal (x : k) (g : ↥(modularFunctionFieldC k 1)) (a w : k) : Prop :=
  (charLGeomPlaceOfPoint k x).HasValue g a ∧
    (charLGeomPlaceOfPoint k x).HasValue
      ((g - algebraMap k _ a) * (P2MF2J.jB k - algebraMap k _ x)⁻¹) w

variable {k}

theorem jB_sub_ne_zero (x : k) : P2MF2J.jB k - algebraMap k ↥(modularFunctionFieldC k 1) x ≠ 0 := by
  intro h0
  have h1 := ModularCurve.ord_charLGeomPlaceOfPoint_jqModC_sub_algebraMap k x x
  rw [if_pos rfl] at h1
  change (charLGeomPlaceOfPoint k x).ord (P2MF2J.jB k - algebraMap k _ x) = 1 at h1
  rw [h0, Place.ord_zero] at h1
  exact zero_ne_one h1

theorem ord_jB_sub_self (x : k) :
    (charLGeomPlaceOfPoint k x).ord (P2MF2J.jB k - algebraMap k ↥(modularFunctionFieldC k 1) x) = 1 := by
  have h1 := ModularCurve.ord_charLGeomPlaceOfPoint_jqModC_sub_algebraMap k x x
  rw [if_pos rfl] at h1
  exact h1

theorem HasDerivVal.ord_sub_eq_one_iff {x : k} {g : ↥(modularFunctionFieldC k 1)} {a w : k}
    (h : HasDerivVal k x g a w) (hne : g ≠ algebraMap k _ a) :
    (charLGeomPlaceOfPoint k x).ord (g - algebraMap k _ a) = 1 ↔ w ≠ 0 := by
  have hu : P2MF2J.jB k - algebraMap k ↥(modularFunctionFieldC k 1) x ≠ 0 := jB_sub_ne_zero x
  have hga : g - algebraMap k _ a ≠ 0 := sub_ne_zero.mpr hne
  have hq : (g - algebraMap k _ a) * (P2MF2J.jB k - algebraMap k ↥(modularFunctionFieldC k 1) x)⁻¹ ≠ 0 :=
    mul_ne_zero hga (inv_ne_zero hu)
  have key := ord_eq_zero_iff_value_ne_zero h.2 hq
  have e1 : g - algebraMap k _ a = ((g - algebraMap k _ a) * (P2MF2J.jB k - algebraMap k ↥(modularFunctionFieldC k 1) x)⁻¹)
      * (P2MF2J.jB k - algebraMap k ↥(modularFunctionFieldC k 1) x) := by
    rw [mul_assoc, inv_mul_cancel₀ hu, mul_one]
  have e2 : (charLGeomPlaceOfPoint k x).ord (g - algebraMap k _ a)
      = (charLGeomPlaceOfPoint k x).ord ((g - algebraMap k _ a) * (P2MF2J.jB k - algebraMap k ↥(modularFunctionFieldC k 1) x)⁻¹) + 1 := by
    conv_lhs => rw [e1]
    rw [(charLGeomPlaceOfPoint k x).ord_mul hq hu, ord_jB_sub_self x]
  rw [e2]
  constructor
  · intro h1
    exact key.mp (by omega)
  · intro hw
    rw [key.mpr hw]
    norm_num

theorem exists_hasDerivVal [IsAlgClosed k] (x : k) (g : ↥(modularFunctionFieldC k 1))
    (hg : g ∈ (charLGeomPlaceOfPoint k x).toValuationSubring) : ∃ a w : k, HasDerivVal k x g a w := by
  have hv : (charLGeomPlaceOfPoint k x).IsRational := ModularCurve.isRational_place_modularFunctionFieldC_one k _
  have h1 : (charLGeomPlaceOfPoint k x).HasValue g ((charLGeomPlaceOfPoint k x).evalAt g) := hasValue_evalAt _ hv hg
  have hu : P2MF2J.jB k - algebraMap k ↥(modularFunctionFieldC k 1) x ≠ 0 := jB_sub_ne_zero x

  have hmem : (g - algebraMap k _ ((charLGeomPlaceOfPoint k x).evalAt g)) * (P2MF2J.jB k - algebraMap k ↥(modularFunctionFieldC k 1) x)⁻¹
      ∈ (charLGeomPlaceOfPoint k x).toValuationSubring := by
    by_cases hga : g = algebraMap k _ ((charLGeomPlaceOfPoint k x).evalAt g)
    · rw [← hga, sub_self, zero_mul]; exact zero_mem _
    · have hpos := ord_sub_pos_of_hasValue h1 hga
      have hq : (g - algebraMap k _ ((charLGeomPlaceOfPoint k x).evalAt g)) * (P2MF2J.jB k - algebraMap k ↥(modularFunctionFieldC k 1) x)⁻¹ ≠ 0 :=
        mul_ne_zero (sub_ne_zero.mpr hga) (inv_ne_zero hu)
      apply (charLGeomPlaceOfPoint k x).mem_toValuationSubring_of_ord_nonneg_alt hq
      rw [(charLGeomPlaceOfPoint k x).ord_mul (sub_ne_zero.mpr hga) (inv_ne_zero hu), (charLGeomPlaceOfPoint k x).ord_inv, ord_jB_sub_self x]
      omega
  exact ⟨_, _, h1, hasValue_evalAt _ hv hmem⟩

end JLineDeriv

end P2MW8

set_option autoImplicit false

namespace P2MW8

open AlgebraicCurve IsLocalRing

variable (p : ℕ) [Fact p.Prime] {k : Type*} [Field k] [CharP k p]

noncomputable def digitFunctional {r : ℕ} (w : Fin r → k) : letI := ZMod.algebra k p; (Fin r → ZMod p) →ᵃ[ZMod p] k :=
  letI := ZMod.algebra k p
  LinearMap.toAffineMap
    { toFun := fun d => ∑ j, algebraMap (ZMod p) k (d j) * w j
      map_add' := by
        intro x y
        simp only [Pi.add_apply, map_add, add_mul, Finset.sum_add_distrib]
      map_smul' := by
        intro c x
        simp only [Pi.smul_apply, smul_eq_mul, map_mul, RingHom.id_apply, Algebra.smul_def, Finset.mul_sum, mul_assoc] }

theorem digitFunctional_apply {r : ℕ} (w : Fin r → k) (d : Fin r → ZMod p) :
    letI := ZMod.algebra k p; digitFunctional p w d = ∑ j, ((d j).val : k) * w j := by
  letI := ZMod.algebra k p
  show ∑ j, algebraMap (ZMod p) k (d j) * w j = _
  refine Finset.sum_congr rfl fun j _ => ?_
  congr 1
  haveI : NeZero p := ⟨(Fact.out : p.Prime).ne_zero⟩
  first
  | rfl
  | (change (ZMod.cast (d j) : k) = _; exact ZMod.cast_eq_val (d j))
  | (simp only [ZMod.algebra, RingHom.toAlgebra, RingHom.algebraMap_toAlgebra, ZMod.castHom_apply, ZMod.cast_eq_val])
  | (simp [ZMod.algebra, ZMod.cast_eq_val])

theorem exists_digitFunctional_ne_zero {r : ℕ} (w : Fin r → k) (j₀ : Fin r) (hj : w j₀ ≠ 0) :
    letI := ZMod.algebra k p; ∃ d : Fin r → ZMod p, digitFunctional p w d ≠ 0 := by
  letI := ZMod.algebra k p
  refine ⟨Pi.single j₀ 1, ?_⟩
  rw [digitFunctional_apply]
  rw [Finset.sum_eq_single j₀]
  · have hp : (p : ℕ).Prime := Fact.out
    haveI : Fact (1 < p) := ⟨hp.one_lt⟩
    rw [Pi.single_eq_same, ZMod.val_one, Nat.cast_one, one_mul]
    exact hj
  · intro j _ hne
    rw [Pi.single_eq_of_ne hne, ZMod.val_zero, Nat.cast_zero, zero_mul]
  · intro h; exact absurd (Finset.mem_univ j₀) h

end P2MW8

set_option autoImplicit false
set_option maxHeartbeats 1600000

namespace P2MW8

p2m_open "AlgebraicCurve IsLocalRing ModularCurve~jBar P2MW.S_ModularCurve_MultCovering_exists_unimodular_famData_wideCertificates.ModularCurve ModularCurve.MultCovering P2MW.S_ModularCurve_MultCovering_exists_unimodular_famData_wideCertificates.ModularCurve.MultCovering Polynomial"

variable (p : ℕ) [Fact p.Prime] (A : ValuationSubring (AlgebraicClosure ℚ)) (hA : A.LiesOverPrime p)
  [DecidableEq (ResidueField ↥A)] [CharP (ResidueField ↥A) p] (Γ : ChartCtx p A) (Δ : AnnCtx Γ) {r : ℕ} (Φ : FamCtx p r)

include hA in

theorem exists_jWidth_eq_one (hp13 : 13 ≤ p) : ∃ e : Fin (mAnnuli p), jWidth (ssValue Γ e) = 1 := by
  classical
  haveI : IsAlgClosed (ResidueField ↥A) := ValuationSubring.isAlgClosed_residueField_algebraicClosure_rat A
  have hp5 : 5 ≤ p := le_trans (by norm_num) hp13
  by_contra hnone
  push_neg at hnone

  have hval : ∀ e : Fin (mAnnuli p), ssValue Γ e = 0 ∨ ssValue Γ e = 1728 := by
    intro e
    by_contra hc
    push_neg at hc
    exact hnone e (jWidth_of_ne hc.1 hc.2)

  have h1 : ∀ c : ResidueField ↥A, (Finset.univ.filter fun e : Fin (mAnnuli p) => ssValue Γ e = c).card ≤ 1 := by
    intro c
    rw [Finset.card_le_one]
    intro a ha b hb
    exact ssValue_injective Γ ((Finset.mem_filter.mp ha).2.trans (Finset.mem_filter.mp hb).2.symm)
  have h0 : (Finset.univ.filter fun e : Fin (mAnnuli p) => ssValue Γ e = 0).card ≤ (if p % 3 = 2 then 1 else 0) := by
    split_ifs with h3
    · exact h1 0
    · rw [Nat.le_zero, Finset.card_eq_zero, Finset.filter_eq_empty_iff]
      intro e _ he
      have hmem : (0 : ResidueField ↥A) ∈ ssJSet p (ResidueField ↥A) := he ▸ ssValue_mem_ssJSet Γ e
      exact h3 ((ModularCurve.zero_mem_ssJSet_iff p hp5 (ResidueField ↥A)).mp hmem)
  have h1728 : (Finset.univ.filter fun e : Fin (mAnnuli p) => ssValue Γ e = 1728).card ≤ (if p % 4 = 3 then 1 else 0) := by
    split_ifs with h4
    · exact h1 1728
    · rw [Nat.le_zero, Finset.card_eq_zero, Finset.filter_eq_empty_iff]
      intro e _ he
      have hmem : (1728 : ResidueField ↥A) ∈ ssJSet p (ResidueField ↥A) := he ▸ ssValue_mem_ssJSet Γ e
      exact h4 ((ModularCurve.ofNat1728_mem_ssJSet_iff p hp5 (ResidueField ↥A)).mp hmem)
  have hsub : (Finset.univ : Finset (Fin (mAnnuli p)))
      ⊆ (Finset.univ.filter fun e => ssValue Γ e = 0) ∪ (Finset.univ.filter fun e => ssValue Γ e = 1728) := by
    intro e _
    rcases hval e with h | h
    · exact Finset.mem_union_left _ (Finset.mem_filter.mpr ⟨Finset.mem_univ _, h⟩)
    · exact Finset.mem_union_right _ (Finset.mem_filter.mpr ⟨Finset.mem_univ _, h⟩)
  have hcard : mAnnuli p ≤ (if p % 3 = 2 then 1 else 0) + (if p % 4 = 3 then 1 else 0) := by
    calc mAnnuli p = (Finset.univ : Finset (Fin (mAnnuli p))).card := by simp
      _ ≤ ((Finset.univ.filter fun e => ssValue Γ e = 0) ∪ (Finset.univ.filter fun e => ssValue Γ e = 1728)).card :=
          Finset.card_le_card hsub
      _ ≤ (Finset.univ.filter fun e => ssValue Γ e = 0).card + (Finset.univ.filter fun e => ssValue Γ e = 1728).card :=
          Finset.card_union_le _ _
      _ ≤ _ := Nat.add_le_add h0 h1728
  have hm : mAnnuli p = p / 12 + (if p % 3 = 2 then 1 else 0) + (if p % 4 = 3 then 1 else 0) := rfl
  omega

include hA Δ in

theorem exists_hasseExp_eq_one (hp13 : 13 ≤ p) : ∃ l : Fin r, 1 ≤ (l : ℕ) ∧ hasseExp Φ.toFamData l = 1 := by
  classical
  haveI : IsAlgClosed (ResidueField ↥A) := ValuationSubring.isAlgClosed_residueField_algebraicClosure_rat A
  have hp5 : 5 ≤ p := le_trans (by norm_num) hp13
  obtain ⟨e, he⟩ := exists_jWidth_eq_one p A hA Γ hp13
  obtain ⟨hintI, -, P, hP, hPLI, hPspan⟩ := Φ.t_inf A hA Γ
  by_contra hnone
  push_neg at hnone

  have hr : r = mAnnuli p + 1 := eq_mAnnuli_add_one_of_isEmbBasis p hp5 Φ.t Φ.t_basis
  have h2 : ∀ l : Fin r, 1 ≤ (l : ℕ) → hasseExp Φ.toFamData l = 2 := by
    intro l hl
    have h1 := one_le_hasseExp' p A hA Γ Φ l hl
    have h3 := hasseExp_le_two_of_thirteen_le' p A hA Γ Δ Φ hp13 l
    have h4 := hnone l hl
    omega
  have hroot : ∀ l : Fin r, 1 ≤ (l : ℕ) → (P l).eval (ssValue Γ e) = 0 := by
    intro l hl
    have hP0 : P l ≠ 0 := hPLI.ne_zero ⟨l, hl⟩
    have hb := hasseExp_le_jWidth_mul p A hA Γ Δ Φ l hl hintI (P l) hP0 (hP l hl).2 e
    rw [he, one_mul, h2 l hl] at hb
    have hmult : 1 ≤ (P l).rootMultiplicity (ssValue Γ e) := by omega
    have := (Polynomial.le_rootMultiplicity_iff hP0).mp hmult
    simpa using (Polynomial.dvd_iff_isRoot.mp (by simpa using this))

  have hm1 : 1 ≤ mAnnuli p := by have := (Finset.univ : Finset (Fin (mAnnuli p))).card_pos.mpr ⟨e, Finset.mem_univ e⟩; (first | exact this | simpa using this | (simp only [Finset.card_univ, Fintype.card_fin] at this; omega))
  have h1mem : (1 : Polynomial (ResidueField ↥A)) ∈ Polynomial.degreeLT (ResidueField ↥A) (mAnnuli p) := by
    rw [Polynomial.mem_degreeLT, Polynomial.degree_one]; exact_mod_cast hm1
  rw [← hPspan] at h1mem
  have hvan : ∀ q ∈ Submodule.span (ResidueField ↥A) (Set.range fun l : {l : Fin r // 1 ≤ (l : ℕ)} => P l),
      q.eval (ssValue Γ e) = 0 := by
    intro q hq
    refine Submodule.span_induction ?_ ?_ ?_ ?_ hq
    · rintro _ ⟨l, rfl⟩; exact hroot l l.2
    · simp
    · intro x y _ _ hx hy; rw [eval_add, hx, hy, add_zero]
    · intro c x _ hx; rw [eval_smul, hx, smul_zero]
  have := hvan 1 h1mem
  simp at this

include hA Δ in

theorem exists_hasseExp_eq_two (hp13 : 13 ≤ p)
    (hint : ∀ l, goodFamilyZero Φ.toFamData l ∈ (zeroChart Γ).integers)
    (hLI : LinearIndependent (ResidueField ↥A)
      (fun l : Fin r => (zeroChart Γ).residue ⟨goodFamilyZero Φ.toFamData l, hint l⟩))
    (hwide : ∃ e : Fin (mAnnuli p), jWidth (ssValue Γ e) ≠ 1) : ∃ l : Fin r, hasseExp Φ.toFamData l = 2 := by
  classical
  obtain ⟨hintI, -, P, hP, hPLI, -⟩ := Φ.t_inf A hA Γ
  obtain ⟨c, hc, hsum⟩ := ModularCurve.MultCovering.exists_combination_hasseExp_two_eq_prod_widthOne p hp13 A hA Γ Δ Φ
    hint hLI hwide hintI P hP hPLI
  have hne : ∏ e ∈ Finset.univ.filter (fun e => jWidth (ssValue Γ e) = 1),
      (Polynomial.X - Polynomial.C (ssValue Γ e)) ≠ (0 : Polynomial (ResidueField ↥A)) :=
    Finset.prod_ne_zero_iff.mpr fun e _ => X_sub_C_ne_zero _
  rw [← hsum] at hne
  obtain ⟨l, -, hl⟩ := Finset.exists_ne_zero_of_sum_ne_zero hne
  have : c l ≠ 0 := by intro h0; apply hl; rw [h0, zero_smul]
  exact ⟨l, hc l this⟩

end P2MW8

set_option autoImplicit false
set_option maxHeartbeats 3200000
set_option synthInstance.maxHeartbeats 1600000

namespace P2MW8E4

p2m_open "AlgebraicCurve IsLocalRing ModularCurve~jBar P2MW.S_ModularCurve_MultCovering_exists_unimodular_famData_wideCertificates.ModularCurve ModularCurve.MultCovering P2MW.S_ModularCurve_MultCovering_exists_unimodular_famData_wideCertificates.ModularCurve.MultCovering Polynomial"

variable (p : ℕ) [Fact p.Prime] (A : ValuationSubring (AlgebraicClosure ℚ)) (hA : A.LiesOverPrime p)
  [DecidableEq (ResidueField ↥A)] [CharP (ResidueField ↥A) p] (Γ : ChartCtx p A) (Δ : AnnCtx Γ) {r : ℕ}

include hA in

theorem ord_nodeSrc_eq_neg_ord_nodeTgt_of_eq
    (t' : Fin r → ↥(modularFunctionFieldBar (1 * p))) (hintI' : ∀ l, t' l ∈ (infChart Γ).integers)
    (n : Fin r → ℕ) (g' : Fin r → ↥(modularFunctionFieldBar (1 * p)))
    (hg' : ∀ l, g' l = (algebraMap (AlgebraicClosure ℚ) ↥(modularFunctionFieldBar (1 * p))
      ((p : AlgebraicClosure ℚ) ^ (n l)))⁻¹ * t' l)
    (hint' : ∀ l, g' l ∈ (zeroChart Γ).integers)
    (hres' : ∀ l, (zeroChart Γ).residue ⟨g' l, hint' l⟩ ≠ 0)
    (hresI : ∀ l, (infChart Γ).residue ⟨t' l, hintI' l⟩ ≠ 0)
    (hfpole : ∀ l (W : Place (AlgebraicClosure ℚ) ↥(modularFunctionFieldBar (1 * p))), W.ord (t' l) < 0 → W = cuspInftyBar (1 * p)) :
    ∀ (e : Fin (mAnnuli p)) (l : Fin r),
      ((n l : ℤ) = (jWidth (ssValue Γ e) : ℤ) * (nodeTgt Γ e).ord ((infChart Γ).residue ⟨t' l, hintI' l⟩)) →
      (∀ Q ∈ (Δ.annIn e).dom, Q.ord (t' l) = 0) ∧
      (nodeSrc Γ e).ord ((zeroChart Γ).residue ⟨g' l, hint' l⟩)
        = -(nodeTgt Γ e).ord ((infChart Γ).residue ⟨t' l, hintI' l⟩) := by
  intro e l hna
  have hC' : (algebraMap (AlgebraicClosure ℚ) ↥(modularFunctionFieldBar (1 * p)) ((p : AlgebraicClosure ℚ) ^ (n l)))⁻¹ * t' l
      ∈ (zeroChart Γ).integers := by rw [← hg' l]; exact hint' l
  have hsub : (⟨(algebraMap (AlgebraicClosure ℚ) ↥(modularFunctionFieldBar (1 * p)) ((p : AlgebraicClosure ℚ) ^ (n l)))⁻¹ * t' l, hC'⟩
      : (zeroChart Γ).integers) = ⟨g' l, hint' l⟩ := Subtype.ext (hg' l).symm
  have hres'' : (zeroChart Γ).residue ⟨_, hC'⟩ ≠ 0 := by rw [hsub]; exact hres' l
  have key := ord_nodeSrc_zeroChart_residue_eq_neg_ord_nodeTgt_of_hasseExp_eq_jWidth_mul p A hA Γ Δ e (t' l) (hintI' l)
    (hresI l) (hfpole l) (n l) hC' hres'' hna
  rw [hsub] at key
  exact key

include hA Δ in

theorem ord_nodeSrc_eq_neg_div_of_triple
    (t' : Fin r → ↥(modularFunctionFieldBar (1 * p))) (hintI' : ∀ l, t' l ∈ (infChart Γ).integers)
    (n : Fin r → ℕ) (g' : Fin r → ↥(modularFunctionFieldBar (1 * p)))
    (hg' : ∀ l, g' l = (algebraMap (AlgebraicClosure ℚ) ↥(modularFunctionFieldBar (1 * p))
      ((p : AlgebraicClosure ℚ) ^ (n l)))⁻¹ * t' l)
    (hint' : ∀ l, g' l ∈ (zeroChart Γ).integers)
    (hres' : ∀ l, (zeroChart Γ).residue ⟨g' l, hint' l⟩ ≠ 0)
    (hresI : ∀ l, (infChart Γ).residue ⟨t' l, hintI' l⟩ ≠ 0)
    (hfpole : ∀ l (W : Place (AlgebraicClosure ℚ) ↥(modularFunctionFieldBar (1 * p))), W.ord (t' l) < 0 → W = cuspInftyBar (1 * p))
    (e : Fin (mAnnuli p)) (l : Fin r)
    (htriple :
      (n l = 1 ∧ jWidth (ssValue Γ e) = 1 ∧ (nodeTgt Γ e).ord ((infChart Γ).residue ⟨t' l, hintI' l⟩) = 1) ∨
      (n l = 2 ∧ jWidth (ssValue Γ e) = 1 ∧ (nodeTgt Γ e).ord ((infChart Γ).residue ⟨t' l, hintI' l⟩) = 2) ∨
      (n l = 2 ∧ jWidth (ssValue Γ e) = 2 ∧ (nodeTgt Γ e).ord ((infChart Γ).residue ⟨t' l, hintI' l⟩) = 1)) :
    (nodeSrc Γ e).ord ((zeroChart Γ).residue ⟨g' l, hint' l⟩) = -((n l / jWidth (ssValue Γ e) : ℕ) : ℤ) := by
  have main := ord_nodeSrc_eq_neg_ord_nodeTgt_of_eq p A hA Γ Δ t' hintI' n g' hg' hint' hres' hresI hfpole e l
  rcases htriple with ⟨hn, hw, hα⟩ | ⟨hn, hw, hα⟩ | ⟨hn, hw, hα⟩
  · rw [(main (by rw [hn, hw, hα]; norm_num)).2, hα, hn, hw]; norm_num
  · rw [(main (by rw [hn, hw, hα]; norm_num)).2, hα, hn, hw]; norm_num
  · rw [(main (by rw [hn, hw, hα]; norm_num)).2, hα, hn, hw]; norm_num

theorem eq_cuspInftyBar_of_ord_sum_lt_zero (Φ : FamCtx p r) (c : Fin r → AlgebraicClosure ℚ) :
    ∀ W : Place (AlgebraicClosure ℚ) ↥(modularFunctionFieldBar (1 * p)),
      W.ord (∑ j, algebraMap (AlgebraicClosure ℚ) ↥(modularFunctionFieldBar (1 * p)) (c j) * Φ.t j) < 0 →
        W = cuspInftyBar (1 * p) := by
  intro W hW
  by_contra hne
  have hmem : (∑ j, algebraMap (AlgebraicClosure ℚ) ↥(modularFunctionFieldBar (1 * p)) (c j) * Φ.t j)
      ∈ W.toValuationSubring := by
    refine sum_mem fun j _ => mul_mem (W.algebraMap_mem' _) ?_
    refine Place.mem_of_ord_nonneg _ (t_ne_zero p Φ j) ?_
    by_contra hlt
    push Not at hlt
    exact hne (t_pole p Φ j W hlt)
  have := Place.ord_nonneg_of_mem W hmem
  omega

include hA Δ in

theorem zeroChart_residue_mem_nodeSrc_of_hasseExp_lt_jWidth (Φ : FamCtx p r)
    (hint : ∀ l, goodFamilyZero Φ.toFamData l ∈ (zeroChart Γ).integers) :
    ∀ (e : Fin (mAnnuli p)) (j : Fin r), hasseExp Φ.toFamData j < jWidth (ssValue Γ e) →
      (zeroChart Γ).residue ⟨goodFamilyZero Φ.toFamData j, hint j⟩ ∈ (nodeSrc Γ e).toValuationSubring := by
  intro e j hlt
  have h0 := hasseExp_add_jWidth_mul_ord_nonneg p A hA Γ Δ Φ hint e j
  obtain ⟨hint0, hres0⟩ := zeroChart_residue_goodFamilyZero_ne_zero' p A hA Γ Φ
  have hne : (zeroChart Γ).residue ⟨goodFamilyZero Φ.toFamData j, hint j⟩ ≠ 0 := hres0 j
  refine Place.mem_of_ord_nonneg _ hne ?_

  by_contra hneg
  push Not at hneg
  have hw : (0 : ℤ) < jWidth (ssValue Γ e) := by exact_mod_cast jWidth_pos (ssValue Γ e)
  have hle : (jWidth (ssValue Γ e) : ℤ) * (nodeSrc Γ e).ord ((zeroChart Γ).residue ⟨goodFamilyZero Φ.toFamData j, hint j⟩)
      ≤ (jWidth (ssValue Γ e) : ℤ) * (-1) := mul_le_mul_of_nonneg_left (by omega) hw.le
  have hlt' : (hasseExp Φ.toFamData j : ℤ) < jWidth (ssValue Γ e) := by exact_mod_cast hlt
  omega

include hA Δ in

theorem eval_eq_zero_of_hasseExp_eq_two_of_jWidth_eq_one (Φ : FamCtx p r)
    (hintI : ∀ l, goodFamily Φ l ∈ (infChart Γ).integers)
    (P : Fin r → Polynomial (ResidueField ↥A))
    (hP : ∀ l : Fin r, 1 ≤ (l : ℕ) →
      (P l).natDegree + 1 ≤ mAnnuli p ∧
      (infChart Γ).residue ⟨goodFamily Φ l, hintI l⟩ = ssPolyBar Γ * Polynomial.aeval (jBar (ResidueField ↥A)) (P l))
    (hPLI : LinearIndependent (ResidueField ↥A) (fun l : {l : Fin r // 1 ≤ (l : ℕ)} => P l)) :
    ∀ (e : Fin (mAnnuli p)) (j : Fin r), 1 ≤ (j : ℕ) → hasseExp Φ.toFamData j = 2 → jWidth (ssValue Γ e) = 1 →
      (P j).eval (ssValue Γ e) = 0 := by
  intro e j hj hn2 hw1
  have hP0 : P j ≠ 0 := hPLI.ne_zero ⟨j, hj⟩
  have h := hasseExp_le_jWidth_mul p A hA Γ Δ Φ j hj hintI (P j) hP0 (hP j hj).2 e
  rw [hn2, hw1, one_mul] at h
  have hmult : 0 < (P j).rootMultiplicity (ssValue Γ e) := by omega
  exact (Polynomial.rootMultiplicity_pos hP0).mp hmult

include hA Δ in

theorem ord_nodeSrc_eq_neg_div_all (Φ : FamCtx p r) (hp13 : 13 ≤ p)
    (t' : Fin r → ↥(modularFunctionFieldBar (1 * p))) (hintI' : ∀ l, t' l ∈ (infChart Γ).integers)
    (g' : Fin r → ↥(modularFunctionFieldBar (1 * p)))
    (hg' : ∀ l, g' l = (algebraMap (AlgebraicClosure ℚ) ↥(modularFunctionFieldBar (1 * p))
      ((p : AlgebraicClosure ℚ) ^ hasseExp Φ.toFamData l))⁻¹ * t' l)
    (hint' : ∀ l, g' l ∈ (zeroChart Γ).integers)
    (hres' : ∀ l, (zeroChart Γ).residue ⟨g' l, hint' l⟩ ≠ 0)
    (hresI : ∀ l, (infChart Γ).residue ⟨t' l, hintI' l⟩ ≠ 0)
    (hfpole : ∀ l (W : Place (AlgebraicClosure ℚ) ↥(modularFunctionFieldBar (1 * p))), W.ord (t' l) < 0 → W = cuspInftyBar (1 * p))
    (hrow0 : ∀ l : Fin r, (l : ℕ) = 0 → (zeroChart Γ).residue ⟨g' l, hint' l⟩ = 1)
    (hIwide : ∀ (e : Fin (mAnnuli p)) (l : Fin r), 1 ≤ (l : ℕ) → jWidth (ssValue Γ e) ≠ 1 →
      (nodeTgt Γ e).ord ((infChart Γ).residue ⟨t' l, hintI' l⟩) = 1)
    (hIone : ∀ (e : Fin (mAnnuli p)) (l : Fin r), 1 ≤ (l : ℕ) → hasseExp Φ.toFamData l = 1 →
      (nodeTgt Γ e).ord ((infChart Γ).residue ⟨t' l, hintI' l⟩) = 1)
    (hItwo : ∀ (e : Fin (mAnnuli p)) (l : Fin r), 1 ≤ (l : ℕ) → hasseExp Φ.toFamData l = 2 → jWidth (ssValue Γ e) = 1 →
      (nodeTgt Γ e).ord ((infChart Γ).residue ⟨t' l, hintI' l⟩) = 2)
    (hval : ∀ (e : Fin (mAnnuli p)) (i : Fin r), jWidth (ssValue Γ e) ≠ 1 → hasseExp Φ.toFamData i < jWidth (ssValue Γ e) →
      (nodeSrc Γ e).ord ((zeroChart Γ).residue ⟨g' i, hint' i⟩) = 0)
    (hn1 : ∀ l : Fin r, 1 ≤ (l : ℕ) → 1 ≤ hasseExp Φ.toFamData l)
    (hn2 : ∀ l : Fin r, hasseExp Φ.toFamData l ≤ 2) :
    ∀ (e : Fin (mAnnuli p)) (l : Fin r),
      (nodeSrc Γ e).ord ((zeroChart Γ).residue ⟨g' l, hint' l⟩)
        = -((hasseExp Φ.toFamData l / jWidth (ssValue Γ e) : ℕ) : ℤ) := by
  intro e l
  have hwpos : 0 < jWidth (ssValue Γ e) := jWidth_pos _
  by_cases hl : (l : ℕ) = 0
  · rw [hrow0 l hl, Place.ord_one, hasseExp_zero' p Φ l hl, Nat.zero_div]; simp
  have hl1 : 1 ≤ (l : ℕ) := by omega
  have htri := ord_nodeSrc_eq_neg_div_of_triple p A hA Γ Δ t' hintI' (fun l => hasseExp Φ.toFamData l) g' hg' hint' hres'
    hresI hfpole e l
  have h1 := hn1 l hl1
  have h2 := hn2 l
  rcases jWidth_eq_one_or (ssValue Γ e) with hw | hw | hw
  ·
    by_cases hn : hasseExp Φ.toFamData l = 1
    · exact htri (Or.inl ⟨hn, hw, hIone e l hl1 hn⟩)
    · have hn' : hasseExp Φ.toFamData l = 2 := by omega
      exact htri (Or.inr (Or.inl ⟨hn', hw, hItwo e l hl1 hn' hw⟩))
  ·
    by_cases hn : hasseExp Φ.toFamData l = 2
    · exact htri (Or.inr (Or.inr ⟨hn, hw, hIwide e l hl1 (by rw [hw]; decide)⟩))
    · have hn' : hasseExp Φ.toFamData l = 1 := by omega
      rw [hval e l (by rw [hw]; decide) (by rw [hn', hw]; decide), hn', hw]
      decide
  ·
    rw [hval e l (by rw [hw]; decide) (by rw [hw]; omega), hw, Nat.div_eq_of_lt (by omega)]
    simp

include hA Δ in

theorem infty_certificates (Φ : FamCtx p r) (hp13 : 13 ≤ p)
    (hintI : ∀ l, Φ.t l ∈ (infChart Γ).integers)
    (P : Fin r → Polynomial (ResidueField ↥A))
    (hP : ∀ l : Fin r, 1 ≤ (l : ℕ) → (P l).natDegree + 1 ≤ mAnnuli p ∧
      (infChart Γ).residue ⟨Φ.t l, hintI l⟩ = ssPolyBar Γ * Polynomial.aeval (jBar (ResidueField ↥A)) (P l))
    (hPLI : LinearIndependent (ResidueField ↥A) (fun l : {l : Fin r // 1 ≤ (l : ℕ)} => P l))
    (hPspan : Submodule.span (ResidueField ↥A) (Set.range fun l : {l : Fin r // 1 ≤ (l : ℕ)} => P l)
      = Polynomial.degreeLT (ResidueField ↥A) (mAnnuli p))
    (d : Fin r → Fin r → ZMod p)
    (t' : Fin r → ↥(modularFunctionFieldBar (1 * p))) (hintI' : ∀ l, t' l ∈ (infChart Γ).integers)
    (h0' : ∀ l : Fin r, (l : ℕ) = 0 → (infChart Γ).residue ⟨t' l, hintI' l⟩ = 1)
    (hres : ∀ i : Fin r, (infChart Γ).residue ⟨t' i, hintI' i⟩
      = ∑ j : Fin r, algebraMap (ResidueField ↥A) ↥(modularFunctionFieldC (ResidueField ↥A) 1)
          (if hasseExp Φ.toFamData i ≤ hasseExp Φ.toFamData j then ((d i j).val : ResidueField ↥A) else 0)
          * (infChart Γ).residue ⟨Φ.t j, hintI j⟩)
    (hav : ∀ (e : Fin (mAnnuli p)) (i : Fin r), 1 ≤ (i : ℕ) →
      (∑ j : Fin r, ((d i j).val : ResidueField ↥A) *
        (if 1 ≤ (j : ℕ) ∧ hasseExp Φ.toFamData i ≤ hasseExp Φ.toFamData j then
          (if hasseExp Φ.toFamData i = 2 ∧ jWidth (ssValue Γ e) = 1 then
            (Polynomial.derivative (P j)).eval (ssValue Γ e) else (P j).eval (ssValue Γ e))
         else 0)) ≠ 0) :
    (∀ l, (infChart Γ).residue ⟨t' l, hintI' l⟩ ≠ 0) ∧
    (∀ (e : Fin (mAnnuli p)) (l : Fin r), 1 ≤ (l : ℕ) → jWidth (ssValue Γ e) ≠ 1 →
      (nodeTgt Γ e).ord ((infChart Γ).residue ⟨t' l, hintI' l⟩) = 1) ∧
    (∀ (e : Fin (mAnnuli p)) (l : Fin r), 1 ≤ (l : ℕ) → hasseExp Φ.toFamData l = 1 →
      (nodeTgt Γ e).ord ((infChart Γ).residue ⟨t' l, hintI' l⟩) = 1) ∧
    (∀ (e : Fin (mAnnuli p)) (l : Fin r), 1 ≤ (l : ℕ) → hasseExp Φ.toFamData l = 2 → jWidth (ssValue Γ e) = 1 →
      (nodeTgt Γ e).ord ((infChart Γ).residue ⟨t' l, hintI' l⟩) = 2) := by
  classical
  have hav0 := eval_eq_zero_of_hasseExp_eq_two_of_jWidth_eq_one p A hA Γ Δ Φ hintI P hP hPLI

  have heval : ∀ (e : Fin (mAnnuli p)) (i : Fin r),
      (∑ j : Fin r, (if 1 ≤ (j : ℕ) ∧ hasseExp Φ.toFamData i ≤ hasseExp Φ.toFamData j
          then ((d i j).val : ResidueField ↥A) else 0) • P j).eval (ssValue Γ e)
        = ∑ j : Fin r, ((d i j).val : ResidueField ↥A) *
            (if 1 ≤ (j : ℕ) ∧ hasseExp Φ.toFamData i ≤ hasseExp Φ.toFamData j then (P j).eval (ssValue Γ e) else 0) := by
    intro e i
    rw [Polynomial.eval_finset_sum]
    refine Finset.sum_congr rfl fun j _ => ?_
    rw [Polynomial.eval_smul, smul_eq_mul]
    split_ifs <;> simp
  have hderiv : ∀ (e : Fin (mAnnuli p)) (i : Fin r),
      (Polynomial.derivative (∑ j : Fin r, (if 1 ≤ (j : ℕ) ∧ hasseExp Φ.toFamData i ≤ hasseExp Φ.toFamData j
          then ((d i j).val : ResidueField ↥A) else 0) • P j)).eval (ssValue Γ e)
        = ∑ j : Fin r, ((d i j).val : ResidueField ↥A) *
            (if 1 ≤ (j : ℕ) ∧ hasseExp Φ.toFamData i ≤ hasseExp Φ.toFamData j
              then (Polynomial.derivative (P j)).eval (ssValue Γ e) else 0) := by
    intro e i
    rw [Polynomial.derivative_sum, Polynomial.eval_finset_sum]
    refine Finset.sum_congr rfl fun j _ => ?_
    rw [Polynomial.derivative_smul, Polynomial.eval_smul, smul_eq_mul]
    split_ifs <;> simp
  have hav1 : ∀ (e : Fin (mAnnuli p)) (i : Fin r), 1 ≤ (i : ℕ) →
      (jWidth (ssValue Γ e) ≠ 1 ∨ hasseExp Φ.toFamData i = 1) →
      (∑ j : Fin r, (if 1 ≤ (j : ℕ) ∧ hasseExp Φ.toFamData i ≤ hasseExp Φ.toFamData j
          then ((d i j).val : ResidueField ↥A) else 0) • P j).eval (ssValue Γ e) ≠ 0 := by
    intro e i hi hcase
    have hneg : ¬ (hasseExp Φ.toFamData i = 2 ∧ jWidth (ssValue Γ e) = 1) := by
      rintro ⟨h2, h1⟩; rcases hcase with h | h <;> omega
    have h := hav e i hi
    rw [heval]
    convert h using 2 with j
    by_cases hc : 1 ≤ (j : ℕ) ∧ hasseExp Φ.toFamData i ≤ hasseExp Φ.toFamData j
    · rw [if_pos hc, if_pos hc, if_neg hneg]
    · rw [if_neg hc, if_neg hc]
  have hav2 : ∀ (e : Fin (mAnnuli p)) (i : Fin r), 1 ≤ (i : ℕ) → hasseExp Φ.toFamData i = 2 → jWidth (ssValue Γ e) = 1 →
      (Polynomial.derivative (∑ j : Fin r, (if 1 ≤ (j : ℕ) ∧ hasseExp Φ.toFamData i ≤ hasseExp Φ.toFamData j
          then ((d i j).val : ResidueField ↥A) else 0) • P j)).eval (ssValue Γ e) ≠ 0 := by
    intro e i hi h2 h1
    have hpos : hasseExp Φ.toFamData i = 2 ∧ jWidth (ssValue Γ e) = 1 := ⟨h2, h1⟩
    have h := hav e i hi
    rw [hderiv]
    convert h using 2 with j
    by_cases hc : 1 ≤ (j : ℕ) ∧ hasseExp Φ.toFamData i ≤ hasseExp Φ.toFamData j
    · rw [if_pos hc, if_pos hc, if_pos hpos]
    · rw [if_neg hc, if_neg hc]
  exact ord_nodeTgt_infChart_residue_of_digits p hp13 A hA Γ Δ Φ hintI P hP hPLI d t' hintI' h0' (fun i _ => hres i)
    hav0 hav1 hav2

end P2MW8E4

set_option autoImplicit false
set_option maxHeartbeats 3200000
set_option synthInstance.maxHeartbeats 1600000

namespace P2MW8

p2m_open "AlgebraicCurve IsLocalRing ModularCurve~jBar P2MW.S_ModularCurve_MultCovering_exists_unimodular_famData_wideCertificates.ModularCurve ModularCurve.MultCovering P2MW.S_ModularCurve_MultCovering_exists_unimodular_famData_wideCertificates.ModularCurve.MultCovering Polynomial"

variable (p : ℕ) [Fact p.Prime] (A : ValuationSubring (AlgebraicClosure ℚ)) (hA : A.LiesOverPrime p)
  [DecidableEq (ResidueField ↥A)] [CharP (ResidueField ↥A) p] (Γ : ChartCtx p A) (Δ : AnnCtx Γ) {r : ℕ} (Φ : FamCtx p r)

theorem budget (hp13 : 13 ≤ p) : 4 * mAnnuli p + 1 < p := by
  have hp : p.Prime := Fact.out
  have hm : mAnnuli p = p / 12 + (if p % 3 = 2 then 1 else 0) + (if p % 4 = 3 then 1 else 0) := rfl
  rw [hm]
  split_ifs <;> omega

theorem derivative_eval_ne_zero_of_rootMultiplicity_eq_one {k : Type*} [Field k] {Q : Polynomial k} (hQ : Q ≠ 0) {a : k}
    (h1 : Q.rootMultiplicity a = 1) : (derivative Q).eval a ≠ 0 := by
  classical
  have hroot : Q.IsRoot a := by
    by_contra h; rw [Polynomial.rootMultiplicity_eq_zero h] at h1; exact zero_ne_one h1
  obtain ⟨R, hR⟩ := Polynomial.dvd_iff_isRoot.mpr hroot
  have hd : derivative Q = R + (X - C a) * derivative R := by
    rw [hR, derivative_mul, derivative_sub, derivative_X, derivative_C, sub_zero, one_mul]
  intro h0
  rw [hd, eval_add, eval_mul, eval_sub, eval_X, eval_C, sub_self, zero_mul, add_zero] at h0

  obtain ⟨R', hR'⟩ := Polynomial.dvd_iff_isRoot.mpr h0
  have h2 : (X - C a) ^ 2 ∣ Q := ⟨R', by rw [hR, hR']; ring⟩
  have := (Polynomial.le_rootMultiplicity_iff hQ).mpr h2
  omega

set_option maxHeartbeats 6400000 in
include hA Δ in
theorem w8gen_main (hp13 : 13 ≤ p)
    (hint : ∀ l, goodFamilyZero Φ.toFamData l ∈ (zeroChart Γ).integers)
    (hLI : LinearIndependent (ResidueField ↥A)
      (fun l : Fin r => (zeroChart Γ).residue ⟨goodFamilyZero Φ.toFamData l, hint l⟩)) :
    ∃ (U : Matrix (Fin r) (Fin r) ℚ) (D' : FamData p r)
      (hint' : ∀ l, goodFamilyZero D' l ∈ (zeroChart Γ).integers)
      (hintI' : ∀ l, D'.t l ∈ (infChart Γ).integers),
      IsUnit U ∧
      (∀ i j, max 0 ((hasseExp Φ.toFamData i : ℤ) - (hasseExp Φ.toFamData j : ℤ)) ≤ padicValRat p (U i j)
        ∨ U i j = 0) ∧
      (∀ i j, max 0 ((hasseExp Φ.toFamData i : ℤ) - (hasseExp Φ.toFamData j : ℤ)) ≤ padicValRat p (U⁻¹ i j)
        ∨ U⁻¹ i j = 0) ∧
      (∀ i j : Fin r, (i : ℕ) = 0 → U i j = if (j : ℕ) = 0 then 1 else 0) ∧
      (∀ i, D'.tRat i = ∑ j, U i j • Φ.tRat j) ∧
      (∀ i, D'.t i = ∑ j, algebraMap (AlgebraicClosure ℚ) ↥(modularFunctionFieldBar (1 * p))
          (algebraMap ℚ (AlgebraicClosure ℚ) (U i j)) * Φ.t j) ∧
      (∀ l, hasseExp D' l = hasseExp Φ.toFamData l) ∧
      (∀ l, goodFamilyZero D' l = (algebraMap (AlgebraicClosure ℚ) ↥(modularFunctionFieldBar (1 * p))
          ((p : AlgebraicClosure ℚ) ^ hasseExp Φ.toFamData l))⁻¹
        * ∑ j, algebraMap (AlgebraicClosure ℚ) ↥(modularFunctionFieldBar (1 * p))
          (algebraMap ℚ (AlgebraicClosure ℚ) (U l j)) * Φ.t j) ∧
      LinearIndependent (ResidueField ↥A) (fun l : Fin r => (zeroChart Γ).residue ⟨goodFamilyZero D' l, hint' l⟩) ∧
      (∃ l : Fin r, 1 ≤ (l : ℕ) ∧ hasseExp Φ.toFamData l = 1) ∧
      ((∃ e : Fin (mAnnuli p), jWidth (ssValue Γ e) ≠ 1) → ∃ l : Fin r, hasseExp Φ.toFamData l = 2) ∧
      (∀ l, (infChart Γ).residue ⟨D'.t l, hintI' l⟩ ≠ 0) ∧
      (∀ (e : Fin (mAnnuli p)) (l : Fin r),
        (nodeSrc Γ e).ord ((zeroChart Γ).residue ⟨goodFamilyZero D' l, hint' l⟩)
          = -((hasseExp Φ.toFamData l / jWidth (ssValue Γ e) : ℕ) : ℤ)) ∧
      (∀ (e : Fin (mAnnuli p)) (l : Fin r), 1 ≤ (l : ℕ) → jWidth (ssValue Γ e) ≠ 1 →
        (nodeTgt Γ e).ord ((infChart Γ).residue ⟨D'.t l, hintI' l⟩) = 1) ∧
      (∀ (e : Fin (mAnnuli p)) (l : Fin r), 1 ≤ (l : ℕ) → hasseExp Φ.toFamData l = 1 →
        (nodeTgt Γ e).ord ((infChart Γ).residue ⟨D'.t l, hintI' l⟩) = 1) ∧
      (∀ (e : Fin (mAnnuli p)) (l : Fin r), 1 ≤ (l : ℕ) → hasseExp Φ.toFamData l = 2 → jWidth (ssValue Γ e) = 1 →
        (nodeTgt Γ e).ord ((infChart Γ).residue ⟨D'.t l, hintI' l⟩) = 2) ∧
      (∀ (e e' : Fin (mAnnuli p)) (l : Fin r), e ≠ e' → jWidth (ssValue Γ e) ≠ 1 → jWidth (ssValue Γ e') ≠ 1 →
        1 ≤ (l : ℕ) → hasseExp Φ.toFamData l = 1 →
        (nodeSrc Γ e).evalAt ((zeroChart Γ).residue ⟨goodFamilyZero D' l, hint' l⟩)
          ≠ (nodeSrc Γ e').evalAt ((zeroChart Γ).residue ⟨goodFamilyZero D' l, hint' l⟩)) ∧
      (∀ (e : Fin (mAnnuli p)) (l : Fin r), jWidth (ssValue Γ e) = 3 → 1 ≤ (l : ℕ) → hasseExp Φ.toFamData l = 1 →
        ∃ c : ResidueField ↥A,
          (nodeSrc Γ e).ord ((zeroChart Γ).residue ⟨goodFamilyZero D' l, hint' l⟩
            - algebraMap (ResidueField ↥A) ↥(modularFunctionFieldC (ResidueField ↥A) 1) c) = 1) := by
  classical
  letI : Algebra (ZMod p) (ResidueField ↥A) := ZMod.algebra _ p
  haveI : IsAlgClosed (ResidueField ↥A) := ValuationSubring.isAlgClosed_residueField_algebraicClosure_rat A
  have hp5 : 5 ≤ p := le_trans (by norm_num) hp13

  set n : Fin r → ℕ := fun l => hasseExp Φ.toFamData l with hn
  have hn0 : ∀ i : Fin r, (i : ℕ) = 0 → n i = 0 := fun i hi => hasseExp_zero' p Φ i hi
  have hn1 : ∀ i : Fin r, 1 ≤ (i : ℕ) → 1 ≤ n i := fun i hi => one_le_hasseExp' p A hA Γ Φ i hi
  have hn2 : ∀ i : Fin r, n i ≤ 2 := fun i => hasseExp_le_two_of_thirteen_le' p A hA Γ Δ Φ hp13 i

  obtain ⟨hintI, h0res, P, hP, hPLI, hPspan⟩ := Φ.t_inf A hA Γ

  set res₀ : Fin r → ↥(modularFunctionFieldC (ResidueField ↥A) 1) :=
    fun l => (zeroChart Γ).residue ⟨goodFamilyZero Φ.toFamData l, hint l⟩ with hres₀
  have hnodeSrc : ∀ e, nodeSrc Γ e = charLGeomPlaceOfPoint (ResidueField ↥A) (ssValue Γ e ^ p) := fun e => rfl
  let val : Fin (mAnnuli p) → Fin r → ResidueField ↥A := fun e j => (nodeSrc Γ e).evalAt (res₀ j)
  let der : Fin (mAnnuli p) → Fin r → ResidueField ↥A := fun e j =>
    if h : res₀ j ∈ (charLGeomPlaceOfPoint (ResidueField ↥A) (ssValue Γ e ^ p)).toValuationSubring then
      (exists_hasDerivVal (ssValue Γ e ^ p) (res₀ j) h).choose_spec.choose
    else 0

  let W : Fin r → (Fin 4 × Fin (mAnnuli p)) → (Fin r → ResidueField ↥A) := fun i c j =>
    match c.1 with
    | 0 => if 1 ≤ (j : ℕ) ∧ n i ≤ n j then
             (if n i = 2 ∧ jWidth (ssValue Γ c.2) = 1 then (derivative (P j)).eval (ssValue Γ c.2)
              else (P j).eval (ssValue Γ c.2))
           else 0
    | 1 => if jWidth (ssValue Γ c.2) ≠ 1 then (if n j ≤ n i then val c.2 j else 0)
           else (if (j : ℕ) = 0 then 1 else 0)
    | 2 => if n i = 1 ∧ jWidth (ssValue Γ c.2) = 2 ∧ (∃ e₀ : Fin (mAnnuli p), jWidth (ssValue Γ e₀) = 3) then
             (if n j ≤ 1 then
               (val (if h : ∃ e₀ : Fin (mAnnuli p), jWidth (ssValue Γ e₀) = 3 then h.choose else c.2) j - val c.2 j)
              else 0)
           else (if (j : ℕ) = 0 then 1 else 0)
    | 3 => if n i = 1 ∧ jWidth (ssValue Γ c.2) = 3 then (if n j ≤ 1 then der c.2 j else 0)
           else (if (j : ℕ) = 0 then 1 else 0)
  let φ : ∀ i : Fin r, (Fin 4 × Fin (mAnnuli p)) → ((Fin r → ZMod p) →ᵃ[ZMod p] ResidueField ↥A) :=
    fun i c => digitFunctional p (W i c)

  have hr : r = mAnnuli p + 1 := eq_mAnnuli_add_one_of_isEmbBasis p hp5 Φ.t Φ.t_basis
  have hr1 : 0 < r := by omega
  have hres0_one : res₀ ⟨0, hr1⟩ = 1 := by
    have h00 : hasseExp Φ.toFamData ⟨0, hr1⟩ = 0 := hasseExp_zero' p Φ _ rfl
    have hg : goodFamilyZero Φ.toFamData ⟨0, hr1⟩ = 1 := by
      unfold goodFamilyZero; rw [h00, pow_zero, map_one, inv_one]; exact (one_mul _).trans (Φ.t_zero _ rfl)
    have : (⟨goodFamilyZero Φ.toFamData ⟨0, hr1⟩, hint _⟩ : (zeroChart Γ).integers) = 1 := Subtype.ext hg
    simp only [hres₀]; rw [this, map_one]
  have hval0 : ∀ e, val e ⟨0, hr1⟩ = 1 := by
    intro e; show (nodeSrc Γ e).evalAt (res₀ ⟨0, hr1⟩) = 1; rw [hres0_one]; exact (nodeSrc Γ e).evalAt_one
  obtain ⟨eW, heW⟩ := exists_jWidth_eq_one p A hA Γ hp13
  have hWIT := ModularCurve.MultCovering.exists_rootMultiplicity_ssValue_minimal p hp13 A hA Γ Δ Φ hint hLI hintI P hP hPLI hPspan

  have hwide_of_two : ∀ i : Fin r, n i = 2 → ∃ e₀ : Fin (mAnnuli p), jWidth (ssValue Γ e₀) ≠ 1 := by
    intro i hi
    by_contra hno; push_neg at hno
    have hw : ∀ e, ssValue Γ e ≠ 0 ∧ ssValue Γ e ≠ 1728 := by
      intro e
      rcases jWidth_eq_one_or (ssValue Γ e) with h | h | h
      · constructor
        · intro h0; rw [h0] at h; simp only [jWidth] at h; split_ifs at h <;> first | omega | simp_all
        · intro h0; rw [h0] at h; simp only [jWidth] at h; split_ifs at h <;> first | omega | simp_all
      · exact absurd h (by rw [hno e]; omega)
      · exact absurd h (by rw [hno e]; omega)
    have := ModularCurve.MultCovering.hasseExp_le_one_of_forall_widthOne p A hA Γ Δ Φ hw i
    simp only [hn] at hi; omega
  have hφ : ∀ i : Fin r, (i : ℕ) ≠ 0 → ∀ c, ∃ x, φ i c x ≠ 0 := by
    intro i hi c
    obtain ⟨t, e⟩ := c
    have hi1 : 1 ≤ (i : ℕ) := Nat.one_le_iff_ne_zero.mpr hi
    have hni : n i = 1 ∨ n i = 2 := by have := hn1 i hi1; have := hn2 i; omega
    suffices key : ∃ j, W i (t, e) j ≠ 0 by
      obtain ⟨j₀, hj₀⟩ := key
      exact exists_digitFunctional_ne_zero p _ j₀ hj₀
    have hres_ne : ∀ l, res₀ l ≠ 0 := by
      obtain ⟨hint0, h0⟩ := zeroChart_residue_goodFamilyZero_ne_zero' p A hA Γ Φ
      intro l; exact h0 l
    have hreg13 : ∀ (e : Fin (mAnnuli p)) (l : Fin r), n l < jWidth (ssValue Γ e) →
        res₀ l ∈ (nodeSrc Γ e).toValuationSubring := by
      intro e l hlt
      apply (nodeSrc Γ e).mem_toValuationSubring_of_ord_nonneg_alt (hres_ne l)
      have hb := hasseExp_add_jWidth_mul_ord_nonneg p A hA Γ Δ Φ hint e l
      simp only [hn] at hlt
      by_contra hneg; push_neg at hneg
      have : (jWidth (ssValue Γ e) : ℤ) * (nodeSrc Γ e).ord (res₀ l) ≤ -(jWidth (ssValue Γ e) : ℤ) := by
        have h1 : (nodeSrc Γ e).ord (res₀ l) ≤ -1 := by omega
        nlinarith [h1, (show (0 : ℤ) ≤ jWidth (ssValue Γ e) by positivity)]
      simp only [hres₀] at this
      omega
    fin_cases t
    ·
      rcases hni with h1 | h2
      · obtain ⟨l, hl1, hl⟩ := (hWIT e).1
        refine ⟨l, ?_⟩
        have hle : n i ≤ n l := by rw [h1]; exact hn1 l hl1
        have hn2' : ¬ (n i = 2 ∧ jWidth (ssValue Γ e) = 1) := by rw [h1]; simp
        simp only [W, hl1, hle, and_self, if_true, if_neg hn2']
        exact hl
      · obtain ⟨e₀, he₀⟩ := hwide_of_two i h2
        obtain ⟨l, hl2, hPl0, hmult⟩ := (hWIT e).2 ⟨e₀, he₀⟩
        have hl1 : 1 ≤ (l : ℕ) := by
          by_contra h0; push_neg at h0
          have := hn0 l (by omega); simp only [hn] at this; omega
        refine ⟨l, ?_⟩
        have hle : n i ≤ n l := by simp only [hn] at h2 ⊢; omega
        by_cases hw : jWidth (ssValue Γ e) = 1
        · have hc : n i = 2 ∧ jWidth (ssValue Γ e) = 1 := ⟨h2, hw⟩
          simp only [W, hl1, hle, and_self, if_true, if_pos hc]
          rw [if_pos hw] at hmult
          have hge : 1 ≤ (P l).rootMultiplicity (ssValue Γ e) := by
            have hb := hasseExp_le_jWidth_mul p A hA Γ Δ Φ l hl1 hintI (P l) hPl0 (hP l hl1).2 e
            rw [hw, one_mul, hl2] at hb; omega
          exact derivative_eval_ne_zero_of_rootMultiplicity_eq_one hPl0 (le_antisymm hmult hge)
        · have hc : ¬ (n i = 2 ∧ jWidth (ssValue Γ e) = 1) := fun h => hw h.2
          simp only [W, hl1, hle, and_self, if_true, if_neg hc]
          rw [if_neg hw, Nat.le_zero] at hmult
          exact (rootMultiplicity_eq_zero_iff_eval_ne_zero hPl0 _).mp hmult
    ·
      refine ⟨⟨0, hr1⟩, ?_⟩
      have h00 : n ⟨0, hr1⟩ = 0 := hn0 _ rfl
      by_cases hw : jWidth (ssValue Γ e) ≠ 1
      · simp only [W, if_pos hw, h00, Nat.zero_le, if_true, hval0]; exact one_ne_zero
      · simp only [W, if_neg hw]; simp
    ·
      by_cases hc : n i = 1 ∧ jWidth (ssValue Γ e) = 2 ∧ ∃ e₀ : Fin (mAnnuli p), jWidth (ssValue Γ e₀) = 3
      · have hc' := hc
        obtain ⟨h1, h2w, hex⟩ := hc'
        have he₀ : jWidth (ssValue Γ hex.choose) = 3 := hex.choose_spec
        have hwide₀ : jWidth (ssValue Γ hex.choose) ≠ 1 := by rw [he₀]; omega
        obtain ⟨-, hsep⟩ := ModularCurve.MultCovering.exists_hasseExp_eq_one_unramified_and_separates p hp13 A hA Γ Δ Φ
          hint hLI hex.choose hwide₀
        obtain ⟨l, hl1, hne⟩ := hsep e (by intro h; rw [← h, h2w] at he₀; omega) (by rw [h2w]; omega)
        refine ⟨l, ?_⟩
        have hl1' : n l ≤ 1 := by simp only [hn]; rw [hl1]
        simp only [W, if_pos hc, if_pos hl1', dif_pos hex]
        exact sub_ne_zero.mpr hne
      · refine ⟨⟨0, hr1⟩, ?_⟩; simp only [W, if_neg hc]; simp
    ·
      by_cases hc : n i = 1 ∧ jWidth (ssValue Γ e) = 3
      · obtain ⟨⟨l, hl1, c, hc1⟩, -⟩ := ModularCurve.MultCovering.exists_hasseExp_eq_one_unramified_and_separates p hp13 A hA Γ Δ Φ
          hint hLI e (by rw [hc.2]; omega)
        refine ⟨l, ?_⟩
        have hl1' : n l ≤ 1 := by simp only [hn]; rw [hl1]
        have hregl : res₀ l ∈ (charLGeomPlaceOfPoint (ResidueField ↥A) (ssValue Γ e ^ p)).toValuationSubring := by
          rw [← hnodeSrc]; exact hreg13 e l (by simp only [hn]; rw [hl1, hc.2]; omega)
        simp only [W, if_pos hc, if_pos hl1']
        show (if h : res₀ l ∈ (charLGeomPlaceOfPoint (ResidueField ↥A) (ssValue Γ e ^ p)).toValuationSubring then
            (exists_hasDerivVal (ssValue Γ e ^ p) (res₀ l) h).choose_spec.choose else 0) ≠ 0
        rw [dif_pos hregl]
        set hD := (exists_hasDerivVal (ssValue Γ e ^ p) (res₀ l) hregl) with hDdef
        have hspec : HasDerivVal (ResidueField ↥A) (ssValue Γ e ^ p) (res₀ l) hD.choose hD.choose_spec.choose :=
          hD.choose_spec.choose_spec

        have hc1' : (nodeSrc Γ e).ord (res₀ l - algebraMap (ResidueField ↥A) _ c) = 1 := hc1
        have hca : c = hD.choose := by
          by_contra hca
          have hv : (nodeSrc Γ e).HasValue (res₀ l - algebraMap (ResidueField ↥A) _ c) (hD.choose - c) :=
            hasValue_sub hspec.1 (Place.hasValue_algebraMap _ c)
          have h0 := hv.ord_eq_zero (sub_ne_zero.mpr (Ne.symm hca))
          rw [h0] at hc1'
          exact zero_ne_one hc1'
        subst hca
        have hne : res₀ l ≠ algebraMap (ResidueField ↥A) _ hD.choose := by
          intro h0
          have hz : res₀ l - algebraMap (ResidueField ↥A) _ hD.choose = 0 := by rw [sub_eq_zero]; exact h0
          rw [hz, Place.ord_zero] at hc1'
          exact zero_ne_one hc1'
        exact (hspec.ord_sub_eq_one_iff hne).mp hc1'
      · refine ⟨⟨0, hr1⟩, ?_⟩; simp only [W, if_neg hc]; simp
  have hm : ∀ i : Fin r, Fintype.card (Fin 4 × Fin (mAnnuli p)) + 1 < p := by
    intro i; rw [Fintype.card_prod, Fintype.card_fin, Fintype.card_fin]; exact budget p hp13
  obtain ⟨U, d, hUunit, hU, hUinv, hU0, hUd, hblock, havoid⟩ :=
    Matrix.exists_bifiltered_unimodular_of_forall_block_avoidance p n hn0 φ hφ hm
  obtain ⟨D', hint', hintI', htRat, ht, hexp, hgfz, hLI', hresI, hres0⟩ :=
    ModularCurve.MultCovering.exists_famData_of_bifiltered_digits p hp5 A hA Γ Δ Φ hintI hint hLI U d
      hUunit hU hUinv hU0 hUd hblock

  have havoid' : ∀ i : Fin r, 1 ≤ (i : ℕ) → ∀ c, (∑ j : Fin r, ((d i j).val : ResidueField ↥A) * W i c j) ≠ 0 := by
    intro i hi c
    have := havoid i (by omega) c
    rwa [show φ i c (d i) = digitFunctional p (W i c) (d i) from rfl, digitFunctional_apply] at this

  have hd0 : ∀ j : Fin r, ((d ⟨0, hr1⟩ j).val : ResidueField ↥A) = if (j : ℕ) = 0 then 1 else 0 := by
    intro j
    have h1 := hUd ⟨0, hr1⟩ j
    rw [hU0 ⟨0, hr1⟩ j rfl, hn0 ⟨0, hr1⟩ rfl] at h1
    simp only [Nat.cast_zero, zero_sub] at h1
    have hmax : (max 0 (-(n j : ℤ))).toNat = 0 := by simp
    rw [hmax, pow_zero, one_mul] at h1
    haveI : NeZero p := ⟨(Fact.out : p.Prime).ne_zero⟩
    split_ifs at h1 with hj
    · have : (d ⟨0, hr1⟩ j).val = 1 := by exact_mod_cast h1.symm
      rw [if_pos hj, this, Nat.cast_one]
    · have : (d ⟨0, hr1⟩ j).val = 0 := by exact_mod_cast h1.symm
      rw [if_neg hj, this, Nat.cast_zero]
  set g' : Fin r → ↥(modularFunctionFieldBar (1 * p)) := fun l => goodFamilyZero D' l with hg'def
  have hg' : ∀ l, g' l = (algebraMap (AlgebraicClosure ℚ) ↥(modularFunctionFieldBar (1 * p))
      ((p : AlgebraicClosure ℚ) ^ hasseExp Φ.toFamData l))⁻¹ * D'.t l := by
    intro l; simp only [hg'def]; rw [hgfz l, ht l]
  have hres' : ∀ l, (zeroChart Γ).residue ⟨g' l, hint' l⟩ ≠ 0 := fun l => hLI'.ne_zero l
  have hfpole : ∀ l (Wp : Place (AlgebraicClosure ℚ) ↥(modularFunctionFieldBar (1 * p))), Wp.ord (D'.t l) < 0 →
      Wp = cuspInftyBar (1 * p) := by
    intro l Wp hlt
    rw [ht l] at hlt
    exact P2MW8E4.eq_cuspInftyBar_of_ord_sum_lt_zero p Φ (fun j => algebraMap ℚ (AlgebraicClosure ℚ) (U l j)) Wp hlt
  have hrow0 : ∀ l : Fin r, (l : ℕ) = 0 → (zeroChart Γ).residue ⟨g' l, hint' l⟩ = 1 := by
    intro l hl
    have hl0 : l = ⟨0, hr1⟩ := Fin.ext hl
    subst hl0
    rw [hres0]
    rw [Finset.sum_eq_single ⟨0, hr1⟩]
    · rw [hd0, if_pos rfl, if_pos (le_refl _), map_one, one_mul]
      simpa only [hres₀] using hres0_one
    · intro j _ hj
      have : (j : ℕ) ≠ 0 := fun h => hj (Fin.ext h)
      rw [hd0, if_neg this]; simp
    · intro h; exact absurd (Finset.mem_univ _) h

  obtain ⟨hW5, hIwide, hIone, hItwo⟩ := P2MW8E4.infty_certificates p A hA Γ Δ Φ hp13 hintI P hP hPLI hPspan d D'.t hintI'
    (fun l hl => by

      have hl0 : l = ⟨0, hr1⟩ := Fin.ext hl
      have ht0 : D'.t l = 1 := by
        rw [ht l, Finset.sum_eq_single ⟨0, hr1⟩]
        · rw [hU0 l _ hl]; simp only [Fin.val_mk, if_true, map_one, one_mul]; exact Φ.t_zero _ rfl
        · intro j _ hj
          have : (j : ℕ) ≠ 0 := fun h => hj (Fin.ext h)
          rw [hU0 l _ hl, if_neg this, map_zero, map_zero, zero_mul]
        · intro h; exact absurd (Finset.mem_univ _) h
      have : (⟨D'.t l, hintI' l⟩ : (infChart Γ).integers) = 1 := Subtype.ext ht0
      rw [this, map_one])
    hresI (fun e i hi => havoid' i hi (0, e))

  have hreg := P2MW8E4.zeroChart_residue_mem_nodeSrc_of_hasseExp_lt_jWidth p A hA Γ Δ Φ hint
  have hz : ∀ (e : Fin (mAnnuli p)) (i : Fin r), jWidth (ssValue Γ e) ≠ 1 → hasseExp Φ.toFamData i < jWidth (ssValue Γ e) →
      (∑ j : Fin r, (if hasseExp Φ.toFamData j ≤ hasseExp Φ.toFamData i then ((d i j).val : ResidueField ↥A) else 0)
        * (nodeSrc Γ e).evalAt ((zeroChart Γ).residue ⟨goodFamilyZero Φ.toFamData j, hint j⟩)) ≠ 0 := by
    intro e i hw hlt
    by_cases hi : 1 ≤ (i : ℕ)
    · have := havoid' i hi (1, e)
      convert this using 2 with j _
      simp only [W, if_pos hw]
      show (if n j ≤ n i then ((d i j).val : ResidueField ↥A) else 0) * val e j = ((d i j).val : ResidueField ↥A) * (if n j ≤ n i then val e j else 0)
      split_ifs <;> simp
    · have hi0 : i = ⟨0, hr1⟩ := Fin.ext (show (i : ℕ) = 0 by omega)
      subst hi0
      rw [Finset.sum_eq_single ⟨0, hr1⟩]
      · rw [hd0, if_pos rfl, if_pos (le_refl _), one_mul]
        show val e ⟨0, hr1⟩ ≠ 0
        rw [hval0]; exact one_ne_zero
      · intro j _ hj
        have : (j : ℕ) ≠ 0 := fun h => hj (Fin.ext h)
        rw [hd0, if_neg this]; simp
      · intro h; exact absurd (Finset.mem_univ _) h
  have hsep : ∀ (e e' : Fin (mAnnuli p)) (i : Fin r), e ≠ e' → jWidth (ssValue Γ e) ≠ 1 → jWidth (ssValue Γ e') ≠ 1 →
      1 ≤ (i : ℕ) → hasseExp Φ.toFamData i = 1 →
      (∑ j : Fin r, (if hasseExp Φ.toFamData j ≤ hasseExp Φ.toFamData i then ((d i j).val : ResidueField ↥A) else 0)
        * ((nodeSrc Γ e).evalAt ((zeroChart Γ).residue ⟨goodFamilyZero Φ.toFamData j, hint j⟩)
           - (nodeSrc Γ e').evalAt ((zeroChart Γ).residue ⟨goodFamilyZero Φ.toFamData j, hint j⟩))) ≠ 0 := by
    intro e e' i hne hw hw' hi h1

    have hw3 : ∀ e₁ e₂ : Fin (mAnnuli p), jWidth (ssValue Γ e₁) = 3 → jWidth (ssValue Γ e₂) = 3 → e₁ = e₂ := by
      intro e₁ e₂ h₁ h₂
      apply ssValue_injective Γ
      have z : ∀ a : ResidueField ↥A, jWidth a = 3 → a = 0 := by
        intro a ha; by_contra h0
        simp only [jWidth, if_neg h0] at ha
        by_cases h2 : a = 1728
        · rw [if_pos h2] at ha; omega
        · rw [if_neg h2] at ha; omega
      rw [z _ h₁, z _ h₂]
    have hw2 : ∀ e₁ e₂ : Fin (mAnnuli p), jWidth (ssValue Γ e₁) = 2 → jWidth (ssValue Γ e₂) = 2 → e₁ = e₂ := by
      intro e₁ e₂ h₁ h₂
      apply ssValue_injective Γ
      have z : ∀ a : ResidueField ↥A, jWidth a = 2 → a = 1728 := by
        intro a ha; by_contra h0
        simp only [jWidth] at ha
        by_cases h1 : a = 0
        · rw [if_pos h1] at ha; omega
        · rw [if_neg h1, if_neg h0] at ha; omega
      rw [z _ h₁, z _ h₂]
    have key : ∀ (e₂ e₃ : Fin (mAnnuli p)), jWidth (ssValue Γ e₂) = 2 → jWidth (ssValue Γ e₃) = 3 →
        (∑ j : Fin r, (if n j ≤ n i then ((d i j).val : ResidueField ↥A) else 0) * (val e₃ j - val e₂ j)) ≠ 0 := by
      intro e₂ e₃ h2 h3
      have hex : ∃ e₀ : Fin (mAnnuli p), jWidth (ssValue Γ e₀) = 3 := ⟨e₃, h3⟩
      have hc : n i = 1 ∧ jWidth (ssValue Γ e₂) = 2 ∧ ∃ e₀ : Fin (mAnnuli p), jWidth (ssValue Γ e₀) = 3 := ⟨h1, h2, hex⟩
      have hch : hex.choose = e₃ := hw3 _ _ hex.choose_spec h3
      have := havoid' i hi (2, e₂)
      convert this using 2 with j _
      have h1' : n i = 1 := h1
      have hiff : (n j ≤ n i) ↔ (n j ≤ 1) := by rw [h1']
      simp only [W, if_pos hc, dif_pos hex]
      rw [hch]
      by_cases h : n j ≤ 1
      · rw [if_pos (hiff.mpr h), if_pos h]
      · rw [if_neg (mt hiff.mp h), if_neg h, zero_mul, mul_zero]
    rcases jWidth_eq_one_or (ssValue Γ e) with h | h | h
    · exact absurd h hw
    · rcases jWidth_eq_one_or (ssValue Γ e') with h' | h' | h'
      · exact absurd h' hw'
      · exact absurd (hw2 _ _ h h') hne
      ·
        have k := key e e' h h'
        intro h0; apply k
        have : (∑ j : Fin r, (if n j ≤ n i then ((d i j).val : ResidueField ↥A) else 0) * (val e' j - val e j))
            = -(∑ j : Fin r, (if hasseExp Φ.toFamData j ≤ hasseExp Φ.toFamData i then ((d i j).val : ResidueField ↥A) else 0)
              * ((nodeSrc Γ e).evalAt (res₀ j) - (nodeSrc Γ e').evalAt (res₀ j))) := by
          rw [← Finset.sum_neg_distrib]; refine Finset.sum_congr rfl fun j _ => ?_; simp only [hn]; ring
        rw [this]; simpa [hres₀] using congrArg Neg.neg h0
    · rcases jWidth_eq_one_or (ssValue Γ e') with h' | h' | h'
      · exact absurd h' hw'
      · have k := key e' e h' h
        simpa only [hn, hres₀] using k
      · exact absurd (hw3 _ _ h h') hne
  obtain ⟨hZval, hSEP⟩ := ModularCurve.MultCovering.ord_nodeSrc_zeroChart_residue_of_digits p hp13 A hA Γ Δ Φ hint d g' hint'
    hres0 hreg hz hsep

  have hZ := P2MW8E4.ord_nodeSrc_eq_neg_div_all p A hA Γ Δ Φ hp13 D'.t hintI' g' hg' hint' hres' hW5 hfpole hrow0
    hIwide hIone hItwo hZval (fun l hl => hn1 l hl) (fun l => hn2 l)
  refine ⟨U, D', hint', hintI', hUunit, hU, hUinv, hU0, htRat, ht, hexp, hgfz, hLI', ?_, ?_, hW5, hZ, hIwide, hIone, hItwo, hSEP, ?_⟩
  · exact exists_hasseExp_eq_one p A hA Γ Δ Φ hp13
  · exact exists_hasseExp_eq_two p A hA Γ Δ Φ hp13 hint hLI
  ·
    intro e l he hl h1

    let a : Fin r → ResidueField ↥A := fun j =>
      if h : res₀ j ∈ (charLGeomPlaceOfPoint (ResidueField ↥A) (ssValue Γ e ^ p)).toValuationSubring then
        (exists_hasDerivVal (ssValue Γ e ^ p) (res₀ j) h).choose else 0
    have hadef : ∀ j (h : res₀ j ∈ (charLGeomPlaceOfPoint (ResidueField ↥A) (ssValue Γ e ^ p)).toValuationSubring),
        HasDerivVal (ResidueField ↥A) (ssValue Γ e ^ p) (res₀ j) (a j) (der e j) := by
      intro j h
      simp only [a, der, dif_pos h]
      exact (exists_hasDerivVal (ssValue Γ e ^ p) (res₀ j) h).choose_spec.choose_spec
    have hregj : ∀ j : Fin r, hasseExp Φ.toFamData j ≤ 1 →
        res₀ j ∈ (charLGeomPlaceOfPoint (ResidueField ↥A) (ssValue Γ e ^ p)).toValuationSubring := by
      intro j hj; rw [← hnodeSrc]; exact hreg e j (by rw [he]; omega)
    refine ModularCurve.MultCovering.ord_nodeSrc_zeroChart_residue_sub_algebraMap_eq_one_of_digits p hp13 A hA Γ Δ Φ hint d g'
      hint' hres0 e he a (fun j => der e j) (fun j hj => (hadef j (hregj j hj)).1) (fun j hj => (hadef j (hregj j hj)).2) ?_ l hl h1
    intro i hi hni
    have hc : n i = 1 ∧ jWidth (ssValue Γ e) = 3 := ⟨hni, he⟩
    have := havoid' i hi (3, e)
    convert this using 2 with j _
    have hni' : n i = 1 := hni
    have hiff : (hasseExp Φ.toFamData j ≤ hasseExp Φ.toFamData i) ↔ (n j ≤ 1) := by
      show (n j ≤ n i) ↔ _; rw [hni']
    simp only [W, if_pos hc]
    by_cases h : n j ≤ 1
    · rw [if_pos (hiff.mpr h), if_pos h]
    · rw [if_neg (mt hiff.mp h), if_neg h, zero_mul, mul_zero]

end P2MW8

p2m_open "AlgebraicCurve IsLocalRing ModularCurve~jBar P2MW.S_ModularCurve_MultCovering_exists_unimodular_famData_wideCertificates.ModularCurve ModularCurve.MultCovering P2MW.S_ModularCurve_MultCovering_exists_unimodular_famData_wideCertificates.ModularCurve.MultCovering"

set_option maxHeartbeats 6400000 in
theorem solution
    (p : ℕ) [Fact p.Prime] (hp13 : 13 ≤ p) (A : ValuationSubring (AlgebraicClosure ℚ)) (hA : A.LiesOverPrime p)
    [DecidableEq (ResidueField ↥A)] [CharP (ResidueField ↥A) p] (Γ : ChartCtx p A) (Δ : AnnCtx Γ)
    {r : ℕ} (Φ : FamCtx p r) (hint : ∀ l, goodFamilyZero Φ.toFamData l ∈ (zeroChart Γ).integers)
    (hLI : LinearIndependent (ResidueField ↥A)
      (fun l : Fin r => (zeroChart Γ).residue ⟨goodFamilyZero Φ.toFamData l, hint l⟩)) :
    ∃ (U : Matrix (Fin r) (Fin r) ℚ) (D' : FamData p r)
      (hint' : ∀ l, goodFamilyZero D' l ∈ (zeroChart Γ).integers)
      (hintI' : ∀ l, D'.t l ∈ (infChart Γ).integers),
      IsUnit U ∧
      (∀ i j, max 0 ((hasseExp Φ.toFamData i : ℤ) - (hasseExp Φ.toFamData j : ℤ)) ≤ padicValRat p (U i j)
        ∨ U i j = 0) ∧
      (∀ i j, max 0 ((hasseExp Φ.toFamData i : ℤ) - (hasseExp Φ.toFamData j : ℤ)) ≤ padicValRat p (U⁻¹ i j)
        ∨ U⁻¹ i j = 0) ∧
      (∀ i j : Fin r, (i : ℕ) = 0 → U i j = if (j : ℕ) = 0 then 1 else 0) ∧
      (∀ i, D'.tRat i = ∑ j, U i j • Φ.tRat j) ∧
      (∀ i, D'.t i = ∑ j, algebraMap (AlgebraicClosure ℚ) ↥(modularFunctionFieldBar (1 * p))
          (algebraMap ℚ (AlgebraicClosure ℚ) (U i j)) * Φ.t j) ∧
      (∀ l, hasseExp D' l = hasseExp Φ.toFamData l) ∧
      (∀ l, goodFamilyZero D' l = (algebraMap (AlgebraicClosure ℚ) ↥(modularFunctionFieldBar (1 * p))
          ((p : AlgebraicClosure ℚ) ^ hasseExp Φ.toFamData l))⁻¹
        * ∑ j, algebraMap (AlgebraicClosure ℚ) ↥(modularFunctionFieldBar (1 * p))
          (algebraMap ℚ (AlgebraicClosure ℚ) (U l j)) * Φ.t j) ∧
      LinearIndependent (ResidueField ↥A) (fun l : Fin r => (zeroChart Γ).residue ⟨goodFamilyZero D' l, hint' l⟩) ∧
      (∃ l : Fin r, 1 ≤ (l : ℕ) ∧ hasseExp Φ.toFamData l = 1) ∧
      ((∃ e : Fin (mAnnuli p), jWidth (ssValue Γ e) ≠ 1) → ∃ l : Fin r, hasseExp Φ.toFamData l = 2) ∧
      (∀ l, (infChart Γ).residue ⟨D'.t l, hintI' l⟩ ≠ 0) ∧
      (∀ (e : Fin (mAnnuli p)) (l : Fin r),
        (nodeSrc Γ e).ord ((zeroChart Γ).residue ⟨goodFamilyZero D' l, hint' l⟩)
          = -((hasseExp Φ.toFamData l / jWidth (ssValue Γ e) : ℕ) : ℤ)) ∧
      (∀ (e : Fin (mAnnuli p)) (l : Fin r), 1 ≤ (l : ℕ) → jWidth (ssValue Γ e) ≠ 1 →
        (nodeTgt Γ e).ord ((infChart Γ).residue ⟨D'.t l, hintI' l⟩) = 1) ∧
      (∀ (e : Fin (mAnnuli p)) (l : Fin r), 1 ≤ (l : ℕ) → hasseExp Φ.toFamData l = 1 →
        (nodeTgt Γ e).ord ((infChart Γ).residue ⟨D'.t l, hintI' l⟩) = 1) ∧
      (∀ (e : Fin (mAnnuli p)) (l : Fin r), 1 ≤ (l : ℕ) → hasseExp Φ.toFamData l = 2 → jWidth (ssValue Γ e) = 1 →
        (nodeTgt Γ e).ord ((infChart Γ).residue ⟨D'.t l, hintI' l⟩) = 2) ∧
      (∀ (e e' : Fin (mAnnuli p)) (l : Fin r), e ≠ e' → jWidth (ssValue Γ e) ≠ 1 → jWidth (ssValue Γ e') ≠ 1 →
        1 ≤ (l : ℕ) → hasseExp Φ.toFamData l = 1 →
        (nodeSrc Γ e).evalAt ((zeroChart Γ).residue ⟨goodFamilyZero D' l, hint' l⟩)
          ≠ (nodeSrc Γ e').evalAt ((zeroChart Γ).residue ⟨goodFamilyZero D' l, hint' l⟩)) ∧
      (∀ (e : Fin (mAnnuli p)) (l : Fin r), jWidth (ssValue Γ e) = 3 → 1 ≤ (l : ℕ) → hasseExp Φ.toFamData l = 1 →
        ∃ c : ResidueField ↥A,
          (nodeSrc Γ e).ord ((zeroChart Γ).residue ⟨goodFamilyZero D' l, hint' l⟩
            - algebraMap (ResidueField ↥A) ↥(modularFunctionFieldC (ResidueField ↥A) 1) c) = 1) :=
  P2MW8.w8gen_main p A hA Γ Δ Φ hp13 hint hLI
