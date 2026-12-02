import Mathlib
import Definitions.Def_ModularCurve_NodeLocalized
import Definitions.Def_ModularCurve_ModularUnit
import Theorems.Thm_ModularCurve_NodeLocalized_mem_modularLocalizedAtPoint_of_mem_modularLocalized_of_isIntegral
import Theorems.Thm_ModularCurve_NodeLocalized_exists_sub_algebraMap_mem_nonunits_of_mem_modularLocalizedAtPoint
import Theorems.Thm_ModularCurve_PlaceSpecialization_LevelOneProlongationPair_mem_integersFst_iff_coe_mem_modularLocalized
import Theorems.Thm_ModularCurve_isIntegral_adjoin_jq_modularUnitSeries
import Theorems.Thm_ModularCurve_isIntegral_adjoin_jq_modularUnitSeries_inv
import Theorems.Thm_ValuationSubring_map_eq_zero_of_valuation_lt_one_of_charP
import Definitions.Def_ModularCurve_LevelOneProlongationPair
import Definitions.Def_ModularCurve_ModularUnit
import Theorems.Thm_ModularCurve_modularUnitSeries_mem_modularFunctionFieldFull
import Definitions.Def_AlgebraicCurve_RatFuncPlaceInfty
import Theorems.Thm_ModularCurve_PlaceSpecialization_redFst_eq_charLGeomPlaceOfPoint_of_ord_pos
import Theorems.Thm_ModularCurve_PlaceSpecialization_redSnd_eq_charLGeomPlaceOfPoint_of_ord_pos
import Theorems.Thm_ModularCurve_PlaceSpecialization_redFst_eq_placeInfty_of_forall_ord_le_zero
import Theorems.Thm_ModularCurve_PlaceSpecialization_sp_eq_placeInfty_of_forall_ord_le_zero
import Theorems.Thm_ModularCurve_frobOnPlacesGeomLevel_charLGeomPlaceEquiv_placeInfty
import Theorems.Thm_ModularCurve_eq_charLGeomPlaceOfPoint_of_ord_pos
import Theorems.Thm_AlgebraicCurve_RationalFunctionField_ord_X_sub_C
import Theorems.Thm_ModularCurve_finrank_adjoin_coeffEmb_modularUnitSeries_inv
import Theorems.Thm_ModularCurve_hasPrincipalDivisors_modularFunctionFieldBar_unconditional
import Theorems.Thm_ModularCurve_isCusp_iff_ord_neg
import Theorems.Thm_ModularCurve_eq_cuspInftyBar_or_eq_cuspZeroBar
import Theorems.Thm_ModularCurve_isCusp_cuspInftyBar
import Theorems.Thm_ModularCurve_isCusp_cuspZeroBar
import Theorems.Thm_ModularCurve_ord_cuspInftyBar_coeffEmb_modularUnitSeries
import Theorems.Thm_ModularCurve_ord_cuspZeroBar_coeffEmb_modularUnitSeries
import Theorems.Thm_ModularCurve_ord_coeffEmb_modularUnitSeries_of_not_isCusp
import Theorems.Thm_ModularCurve_ord_cuspInftyBar_coeffEmb_jq
import Theorems.Thm_ModularCurve_ord_cuspInftyBar_coeffEmb_qExpand
import Theorems.Thm_ModularCurve_frickeInvolutionBar_frickeInvolutionBar
import Theorems.Thm_ModularCurve_frickeInvolutionBar_coeffEmb_qExpand
import Theorems.Thm_ModularCurve_exists_isFrickeAutFull_of_neZero
import Theorems.Thm_AlgebraicCurve_isIntegral_adjoin_of_forall_ord_nonneg
import Theorems.Thm_AlgebraicCurve_Place_transcendental_of_ord_ne_zero
import Definitions.Def_ModularCurve_LevelOneGlueData
import Definitions.Def_ModularCurve_SpecializeModuli
import Definitions.Def_ModularCurve_SupersingularModuli
import Definitions.Def_ModularCurve_CharPReduction
import Definitions.Def_ModularCurve_CuspidalClass
import Definitions.Def_ModularCurve_LaurentCoeff
import Definitions.Def_ModularCurve_JqCoeff
import Definitions.Def_ModularCurve_JWidth
import Definitions.Def_AlgebraicCurve_RatFuncPlaces
import Definitions.Def_AlgebraicCurve_RegularProlongation
import Definitions.Def_AlgebraicCurve_IsCurveOver
import Theorems.Thm_ModularCurve_map_intCast_pow_char_eq_qExpand
import Theorems.Thm_ModularCurve_delta_pow_mul_prod_jqModC_sub_pow_eq_one
import Theorems.Thm_ModularCurve_zero_mem_ssJSet_of_lt_five
import Theorems.Thm_ModularCurve_ssJSet_finite
import Theorems.Thm_ModularCurve_pow_q_sq_eq_self_of_mem_ssJSet
import Theorems.Thm_ModularCurve_PlaceSpecialization_LevelOneProlongationPair_coeffEmb_modularUnitSeries_mem_integersFst
import Theorems.Thm_ModularCurve_PlaceSpecialization_LevelOneProlongationPair_residue_coeffEmb_modularUnitSeries_ne_zero
import Theorems.Thm_ModularCurve_PlaceSpecialization_LevelOneProlongationPair_finrank_adjoin_residue_coeffEmb_modularUnitSeries_inv
import Theorems.Thm_ModularCurve_PlaceSpecialization_LevelOneProlongationPair_exists_isIntegral_and_residue_eq_of_isIntegral_adjoin_residue_modularUnitSeries_inv
import Theorems.Thm_ValuationSubring_isAlgClosed_residueField_algebraicClosure_rat
import Theorems.Thm_ModularCurve_PlaceSpecialization_exists_levelOneProlongationPair
import Theorems.Thm_ModularCurve_PlaceSpecialization_sp_eq_charLGeomPlaceOfPoint_of_ord_pos
import Theorems.Thm_ModularCurve_PlaceSpecialization_red_surjective
import Theorems.Thm_ModularCurve_PlaceSpecialization_isAlgClosed
import Theorems.Thm_ModularCurve_restrictAlong_heckeAlphaBar_frickeInvolutionBar_smul
import Theorems.Thm_ModularCurve_restrictAlong_heckeBetaBar_frickeInvolutionBar_smul
import Theorems.Thm_ModularCurve_frickeInvolutionBar_coeffEmb_modularUnitSeries
import Theorems.Thm_ModularCurve_isCurveOver_modularFunctionFieldBar
import Theorems.Thm_ModularCurve_isCurveOver_modularFunctionFieldFullC
import Theorems.Thm_AlgebraicCurve_RegularProlongation_sum_ord_eq_ord_residue_of_residue_integralClosure_surjective
import Theorems.Thm_AlgebraicCurve_RegularProlongation_existsUnique_place_forall_residue_sub_mem_nonunits
import Theorems.Thm_AlgebraicCurve_RationalFunctionField_ord_placeInfty_algebraMap
import P2M.Util
namespace P2MW.S_ModularCurve_PlaceSpecialization_LevelOneProlongationPair_exists_red_ne_zero_and_coeffEmb_modularUnitSeries_inv_sub_algebraMap_mem_nonunits_of_isStrictTypeOne
attribute [-instance] ModularCurve.PhiGen.instNeZeroPhiGenCosetA AlgebraicCurve.Place.instIsPrimeCenter AlgebraicCurve.Place.instIsFractionRingIntegralClosureAt AlgebraicCurve.Place.instIsTorsionFreeSubtypeMemValuationSubringToValuationSubringIntegralClosureAt AlgebraicCurve.Place.instIsDedekindDomainIntegralClosureAt AlgebraicCurve.Place.instFiniteSubtypeMemValuationSubringToValuationSubringIntegralClosureAt ModularCurve.NodeLocalized.isLocalization_nodeDenominators ModularCurve.NodeLocalized.algebraEvalRange ModularCurve.NodeLocalized.isLocalRing_modularLocalizedAtPoint AlgebraicCurve.RationalFunctionField.instNontrivialSubtypeUnitsWithZeroMultiplicativeIntMemSubgroupValueGroupRatFuncValuationInftyValuation_definitions ModularCurve.instIsElliptic_tateLaurent ModularCurve.instIsElliptic_tateBase WeierstrassCurve.instIsEllipticBaseChange WeierstrassCurve.Univ.Affine.instAddGroupPointFieldBaseChangeMvPolynomialCoeffIntCurve WeierstrassCurve.Univ.instIsEllipticFieldPointedCurve WeierstrassCurve.Univ.instCommRingPoly
attribute [-simp] ModularCurve.evalAtJqN_X ModularCurve.qTwistFun_coeff ModularCurve.swapBivar_C_X ModularCurve.PhiGen.cosetA_succ ModularCurve.qTwist_coeff ModularCurve.PhiGen.cosetB_zero ModularCurve.PhiGen.cosetA_zero ModularCurve.qTwist_single ModularCurve.swapBivar_X ModularCurve.aeval_toRingHom_X ModularCurve.PhiGen.cosetB_succ ModularForm.val_heckeDiagMatrix ModularForm.heckeU_zero ModularForm.heckeU_zero_left ModularForm.heckeT_zero ModularForm.val_heckeMatrix ModularForm.heckeMatrix_zero ModularForm.heckeT_zero_left ModularForm.heckeDiagMatrix_zero ModularForm.val_upperTriangularGL AlgebraicCurve.Place.placeOfPrime_toValuationSubring AlgebraicCurve.Place.mem_fiberOver AlgebraicCurve.Place.fiberEquiv_symm_apply AlgebraicCurve.Place.fiberEquiv_apply AlgebraicCurve.Place.centerHeightOneSpectrum_asIdeal ModularCurve.coe_towerInclBar ModularCurve.coe_towerSubstBar ModularCurve.NodeLocalized.coe_modularEvalAt ModularCurve.reductionDivAlong_apply ModularCurve.coe_reductionDegZeroAlong AlgebraicCurve.RationalFunctionField.placeEquivOption_placeInfty AlgebraicCurve.RationalFunctionField.placeEquivOption_symm_some AlgebraicCurve.RationalFunctionField.placeEquivOption_placeOfPoint AlgebraicCurve.RationalFunctionField.placeEquivOption_symm_none AlgebraicCurve.mulAdele_apply AlgebraicCurve.residuePairing_apply_coe AlgebraicCurve.mem_adeleBdd AlgebraicCurve.weilSmul_one AlgebraicCurve.diagonalHom_apply AlgebraicCurve.weilSmul_apply
attribute [-simp] AlgebraicCurve.adeleSpaceMul_coe AlgebraicCurve.mulAdele_one AlgebraicCurve.TranscendenceTower.mk.sizeOf_spec AlgebraicCurve.IntegralBasisInLSpace.mk.injEq AlgebraicCurve.TranscendenceTower.mk.injEq AlgebraicCurve.PoleDivisorPackage.mk.sizeOf_spec AlgebraicCurve.IntegralBasisInLSpace.mk.sizeOf_spec AlgebraicCurve.PoleDivisorPackage.mk.injEq ModularCurve.tateLaurent_a₆ ModularCurve.tatePowerSeries_a₄ ModularCurve.tatePowerSeries_a₆ ModularCurve.tateLaurent_a₄ ModularCurve.tatePowerSeries_a₁ ModularCurve.tatePowerSeries_a₂ ModularCurve.tatePowerSeries_a₃ ModularCurve.tateUnivCurve_a₂ ModularCurve.tateUnivCurve_a₃ ModularCurve.tateUnivCurve_a₆ ModularCurve.nonToricPoint_fst ModularCurve.toricPoint_snd ModularCurve.tateUnivCurve_a₁ ModularCurve.nonToricPoint_snd ModularCurve.tateUnivCurve_a₄ ModularCurve.toricPoint_fst TateCurve.curve_a₂ TateCurve.b_one TateCurve.curve_a₁ TateCurve.term_zero TateCurve.curve_a₆ TateCurve.curve_a₄ TateCurve.curve_a₃ TateCurve.yfun_zero TateCurve.xfun_zero TateCurve.yTerm_zero TateCurve.xTerm_zero TateCurve.xCoeffFull_succ TateCurve.a₆Coeff_zero TateCurve.a₄Coeff_succ TateCurve.a₄Coeff_zero TateCurve.cauchyMul_zero
attribute [-simp] TateCurve.a₆Coeff_succ TateCurve.yCoeffFull_succ TateCurve.xCoeffFull_zero TateCurve.yCoeffFull_zero TateCurve.cauchyMulInt_zero TateCurve.cauchyMulInt3_zero TateCurve.tent_one TateCurve.Gz_zero TateCurve.cauchyMulInt_one TateCurve.tent_zero TateCurve.Fz_zero FLT.DivisorConvolution.sigma_zero_right FLT.DivisorConvolution.sigma_one_right FLT.DivisorConvolution.sigmaConv_one FLT.DivisorConvolution.sigmaConv_zero compl₂EDSAux_neg_two compl₂EDSAux_zero WeierstrassCurve.ωe_zero WeierstrassCurve.Univ.pointedCurve_a₁ WeierstrassCurve.Univ.polyToField_polynomial WeierstrassCurve.Coeff.A₁.sizeOf_spec compl₂EDS_zero compl₂EDS_one WeierstrassCurve.Univ.Affine.smulY_zero Param.C.sizeOf_spec EllSequence.redInvarDenom_zero compl₂EDSAux_two compl₂EDSAux_neg_one compl₂EDSAux_one WeierstrassCurve.Coeff.A₆.sizeOf_spec WeierstrassCurve.ψc_neg WeierstrassCurve.Univ.Affine.smulY_one WeierstrassCurve.Univ.Affine.smulX_one WeierstrassCurve.Coeff.A₂.sizeOf_spec WeierstrassCurve.Univ.pointedCurve_a₄ compl₂EDS_neg WeierstrassCurve.Univ.pointedCurve_a₃ EllSequence.redInvarDenom_two WeierstrassCurve.Univ.pointedCurve_a₆ Param.D.sizeOf_spec
attribute [-simp] WeierstrassCurve.ωe_one WeierstrassCurve.Univ.Affine.smulX_zero WeierstrassCurve.Coeff.A₃.sizeOf_spec EllSequence.redInvarDenom_one WeierstrassCurve.Coeff.A₄.sizeOf_spec WeierstrassCurve.Univ.pointedCurve_a₂ Param.B.sizeOf_spec compl₂EDS_two ModularCurve.coe_frobeniusModL ModularCurve.coe_frobeniusDegZeroPullbackModL ModularCurve.coe_frobeniusDegZeroPushforwardModL

set_option autoImplicit false
set_option synthInstance.maxHeartbeats 1600000
set_option maxHeartbeats 3200000

p2m_open "HahnSeries ModularCurve~coeffMap_injective P2MW.S_ModularCurve_PlaceSpecialization_LevelOneProlongationPair_exists_red_ne_zero_and_coeffEmb_modularUnitSeries_inv_sub_algebraMap_mem_nonunits_of_isStrictTypeOne.ModularCurve"

noncomputable section

namespace ModularCurve
p2m_export "ModularCurve" "CharPReduction.modularLocalized coeffMap coeffMap_coeff coeffMap_single coeffMap_coeffMap coeffMap_congr algebraMap_laurentSeries_eq_single coeffEmb coeffEmb_mem_laurentBaseChange jqModC jqNModC jqModC_rat modularFunctionFieldC jqModC_mem qExpand qExpand_coeff_mul qExpand_coeff_of_not_dvd qExpand_one_apply eisenstein4 dedekindEtaUnit constantCoeff_dedekindEtaUnit dedekindEtaUnitInv dedekindEtaUnit_mul_inv jNum constantCoeff_jNum jq ofPowerSeries_coeff_of_neg ModularPolynomialData jq_mem jqd_mem_full modularFunctionField_le_full deltaSeries deltaSeriesN deltaSeriesN_ne_zero modularUnitSeries NodeLocalized.mem_modularLocalizedAtPoint_of_mem_modularLocalized_of_isIntegral qExpand_jqModC_eq_pow frobeniusGeomLevel frobeniusGeomLevel_jq frobOnPlacesGeomLevel mem_frobOnPlacesGeomLevel_iff frobOnPlacesGeomLevel_injective KroneckerCongruence NodeLocalized.exists_sub_algebraMap_mem_nonunits_of_mem_modularLocalizedAtPoint PlaceSpecialization.LevelOneProlongationPair modularFunctionFieldBar PlaceSpecialization heckeAlphaBar coe_heckeAlphaBar heckeBetaBar coe_heckeBetaBar HeckeAlphaBarIntegral HeckeBetaBarIntegral ratFuncEquivCharLOneC charLGeomPlaceEquiv charLGeomPlaceOfPoint charLGeomPlaceOfPoint_injective transcendental_jqModC ssJSet frickeInvolutionBar cuspZeroBar_def isFrickeAutFull_frickeInvolutionFull cuspInftyBar jq_mem_full IsCusp coeffMap_ofPowerSeries coeffMap_jqModC modularFunctionFieldFullC jqModC_mem_full modularFunctionFieldC_le_full coeffMap_qExpand isIntegral_adjoin_jq_modularUnitSeries isIntegral_adjoin_jq_modularUnitSeries_inv modularUnitSeries_mem_modularFunctionFieldFull frobOnPlacesGeomLevel_charLGeomPlaceEquiv_placeInfty eq_charLGeomPlaceOfPoint_of_ord_pos finrank_adjoin_coeffEmb_modularUnitSeries_inv hasPrincipalDivisors_modularFunctionFieldBar_unconditional isCusp_iff_ord_neg eq_cuspInftyBar_or_eq_cuspZeroBar isCusp_cuspInftyBar isCusp_cuspZeroBar ord_cuspInftyBar_coeffEmb_modularUnitSeries ord_cuspZeroBar_coeffEmb_modularUnitSeries ord_coeffEmb_modularUnitSeries_of_not_isCusp ord_cuspInftyBar_coeffEmb_jq ord_cuspInftyBar_coeffEmb_qExpand frickeInvolutionBar_frickeInvolutionBar frickeInvolutionBar_coeffEmb_qExpand exists_isFrickeAutFull_of_neZero jWidth jWidth_eq_one_or map_intCast_pow_char_eq_qExpand delta_pow_mul_prod_jqModC_sub_pow_eq_one zero_mem_ssJSet_of_lt_five ssJSet_finite pow_q_sq_eq_self_of_mem_ssJSet restrictAlong_heckeAlphaBar_frickeInvolutionBar_smul restrictAlong_heckeBetaBar_frickeInvolutionBar_smul frickeInvolutionBar_coeffEmb_modularUnitSeries"
namespace N1Glue
p2m_open "ModularCurve~coeffMap_injective"

end ModularCurve.N1Glue

namespace ModularCurve
p2m_export "ModularCurve" "CharPReduction.modularLocalized coeffMap coeffMap_coeff coeffMap_single coeffMap_coeffMap coeffMap_congr algebraMap_laurentSeries_eq_single coeffEmb coeffEmb_mem_laurentBaseChange jqModC jqNModC jqModC_rat modularFunctionFieldC jqModC_mem qExpand qExpand_coeff_mul qExpand_coeff_of_not_dvd qExpand_one_apply eisenstein4 dedekindEtaUnit constantCoeff_dedekindEtaUnit dedekindEtaUnitInv dedekindEtaUnit_mul_inv jNum constantCoeff_jNum jq ofPowerSeries_coeff_of_neg ModularPolynomialData jq_mem jqd_mem_full modularFunctionField_le_full deltaSeries deltaSeriesN deltaSeriesN_ne_zero modularUnitSeries NodeLocalized.mem_modularLocalizedAtPoint_of_mem_modularLocalized_of_isIntegral qExpand_jqModC_eq_pow frobeniusGeomLevel frobeniusGeomLevel_jq frobOnPlacesGeomLevel mem_frobOnPlacesGeomLevel_iff frobOnPlacesGeomLevel_injective KroneckerCongruence NodeLocalized.exists_sub_algebraMap_mem_nonunits_of_mem_modularLocalizedAtPoint PlaceSpecialization.LevelOneProlongationPair modularFunctionFieldBar PlaceSpecialization heckeAlphaBar coe_heckeAlphaBar heckeBetaBar coe_heckeBetaBar HeckeAlphaBarIntegral HeckeBetaBarIntegral ratFuncEquivCharLOneC charLGeomPlaceEquiv charLGeomPlaceOfPoint charLGeomPlaceOfPoint_injective transcendental_jqModC ssJSet frickeInvolutionBar cuspZeroBar_def isFrickeAutFull_frickeInvolutionFull cuspInftyBar jq_mem_full IsCusp coeffMap_ofPowerSeries coeffMap_jqModC modularFunctionFieldFullC jqModC_mem_full modularFunctionFieldC_le_full coeffMap_qExpand isIntegral_adjoin_jq_modularUnitSeries isIntegral_adjoin_jq_modularUnitSeries_inv modularUnitSeries_mem_modularFunctionFieldFull frobOnPlacesGeomLevel_charLGeomPlaceEquiv_placeInfty eq_charLGeomPlaceOfPoint_of_ord_pos finrank_adjoin_coeffEmb_modularUnitSeries_inv hasPrincipalDivisors_modularFunctionFieldBar_unconditional isCusp_iff_ord_neg eq_cuspInftyBar_or_eq_cuspZeroBar isCusp_cuspInftyBar isCusp_cuspZeroBar ord_cuspInftyBar_coeffEmb_modularUnitSeries ord_cuspZeroBar_coeffEmb_modularUnitSeries ord_coeffEmb_modularUnitSeries_of_not_isCusp ord_cuspInftyBar_coeffEmb_jq ord_cuspInftyBar_coeffEmb_qExpand frickeInvolutionBar_frickeInvolutionBar frickeInvolutionBar_coeffEmb_qExpand exists_isFrickeAutFull_of_neZero jWidth jWidth_eq_one_or map_intCast_pow_char_eq_qExpand delta_pow_mul_prod_jqModC_sub_pow_eq_one zero_mem_ssJSet_of_lt_five ssJSet_finite pow_q_sq_eq_self_of_mem_ssJSet restrictAlong_heckeAlphaBar_frickeInvolutionBar_smul restrictAlong_heckeBetaBar_frickeInvolutionBar_smul frickeInvolutionBar_coeffEmb_modularUnitSeries"
namespace N1Glue
p2m_open "ModularCurve~coeffMap_injective"

open Polynomial

section JqModCPow
variable (K : Type*) [CommRing K]

end JqModCPow

end ModularCurve.N1Glue

p2m_open "AlgebraicCurve ModularCurve~coeffMap_injective P2MW.S_ModularCurve_PlaceSpecialization_LevelOneProlongationPair_exists_red_ne_zero_and_coeffEmb_modularUnitSeries_inv_sub_algebraMap_mem_nonunits_of_isStrictTypeOne.ModularCurve IsLocalRing"

namespace ModularCurve
p2m_export "ModularCurve" "CharPReduction.modularLocalized coeffMap coeffMap_coeff coeffMap_single coeffMap_coeffMap coeffMap_congr algebraMap_laurentSeries_eq_single coeffEmb coeffEmb_mem_laurentBaseChange jqModC jqNModC jqModC_rat modularFunctionFieldC jqModC_mem qExpand qExpand_coeff_mul qExpand_coeff_of_not_dvd qExpand_one_apply eisenstein4 dedekindEtaUnit constantCoeff_dedekindEtaUnit dedekindEtaUnitInv dedekindEtaUnit_mul_inv jNum constantCoeff_jNum jq ofPowerSeries_coeff_of_neg ModularPolynomialData jq_mem jqd_mem_full modularFunctionField_le_full deltaSeries deltaSeriesN deltaSeriesN_ne_zero modularUnitSeries NodeLocalized.mem_modularLocalizedAtPoint_of_mem_modularLocalized_of_isIntegral qExpand_jqModC_eq_pow frobeniusGeomLevel frobeniusGeomLevel_jq frobOnPlacesGeomLevel mem_frobOnPlacesGeomLevel_iff frobOnPlacesGeomLevel_injective KroneckerCongruence NodeLocalized.exists_sub_algebraMap_mem_nonunits_of_mem_modularLocalizedAtPoint PlaceSpecialization.LevelOneProlongationPair modularFunctionFieldBar PlaceSpecialization heckeAlphaBar coe_heckeAlphaBar heckeBetaBar coe_heckeBetaBar HeckeAlphaBarIntegral HeckeBetaBarIntegral ratFuncEquivCharLOneC charLGeomPlaceEquiv charLGeomPlaceOfPoint charLGeomPlaceOfPoint_injective transcendental_jqModC ssJSet frickeInvolutionBar cuspZeroBar_def isFrickeAutFull_frickeInvolutionFull cuspInftyBar jq_mem_full IsCusp coeffMap_ofPowerSeries coeffMap_jqModC modularFunctionFieldFullC jqModC_mem_full modularFunctionFieldC_le_full coeffMap_qExpand isIntegral_adjoin_jq_modularUnitSeries isIntegral_adjoin_jq_modularUnitSeries_inv modularUnitSeries_mem_modularFunctionFieldFull frobOnPlacesGeomLevel_charLGeomPlaceEquiv_placeInfty eq_charLGeomPlaceOfPoint_of_ord_pos finrank_adjoin_coeffEmb_modularUnitSeries_inv hasPrincipalDivisors_modularFunctionFieldBar_unconditional isCusp_iff_ord_neg eq_cuspInftyBar_or_eq_cuspZeroBar isCusp_cuspInftyBar isCusp_cuspZeroBar ord_cuspInftyBar_coeffEmb_modularUnitSeries ord_cuspZeroBar_coeffEmb_modularUnitSeries ord_coeffEmb_modularUnitSeries_of_not_isCusp ord_cuspInftyBar_coeffEmb_jq ord_cuspInftyBar_coeffEmb_qExpand frickeInvolutionBar_frickeInvolutionBar frickeInvolutionBar_coeffEmb_qExpand exists_isFrickeAutFull_of_neZero jWidth jWidth_eq_one_or map_intCast_pow_char_eq_qExpand delta_pow_mul_prod_jqModC_sub_pow_eq_one zero_mem_ssJSet_of_lt_five ssJSet_finite pow_q_sq_eq_self_of_mem_ssJSet restrictAlong_heckeAlphaBar_frickeInvolutionBar_smul restrictAlong_heckeBetaBar_frickeInvolutionBar_smul frickeInvolutionBar_coeffEmb_modularUnitSeries"
p2m_open "ModularCurve~coeffMap_injective"

private theorem pinN_ratFuncEquivCharLOneC_X (k : Type*) [Field k] :
    ratFuncEquivCharLOneC k RatFunc.X = ⟨jqModC k, jqModC_mem k 1⟩ := by
  apply Subtype.ext
  simp only [ratFuncEquivCharLOneC, AlgEquiv.trans_apply]
  exact RatFunc.algEquivOfTranscendental_X (f := jqModC k) (h := transcendental_jqModC k)

private theorem pinN_ord_charLGeomPlaceEquiv (k : Type*) [Field k] (v₀ : Place k (RatFunc k)) (f : RatFunc k) :
    (charLGeomPlaceEquiv k v₀).ord (ratFuncEquivCharLOneC k f) = v₀.ord f :=
  Place.ord_congrRingEquiv (ratFuncEquivCharLOneC k).toRingEquiv
    (fun a => (ratFuncEquivCharLOneC k).commutes a) v₀ f
end ModularCurve

namespace ModularCurve
p2m_export "ModularCurve" "CharPReduction.modularLocalized coeffMap coeffMap_coeff coeffMap_single coeffMap_coeffMap coeffMap_congr algebraMap_laurentSeries_eq_single coeffEmb coeffEmb_mem_laurentBaseChange jqModC jqNModC jqModC_rat modularFunctionFieldC jqModC_mem qExpand qExpand_coeff_mul qExpand_coeff_of_not_dvd qExpand_one_apply eisenstein4 dedekindEtaUnit constantCoeff_dedekindEtaUnit dedekindEtaUnitInv dedekindEtaUnit_mul_inv jNum constantCoeff_jNum jq ofPowerSeries_coeff_of_neg ModularPolynomialData jq_mem jqd_mem_full modularFunctionField_le_full deltaSeries deltaSeriesN deltaSeriesN_ne_zero modularUnitSeries NodeLocalized.mem_modularLocalizedAtPoint_of_mem_modularLocalized_of_isIntegral qExpand_jqModC_eq_pow frobeniusGeomLevel frobeniusGeomLevel_jq frobOnPlacesGeomLevel mem_frobOnPlacesGeomLevel_iff frobOnPlacesGeomLevel_injective KroneckerCongruence NodeLocalized.exists_sub_algebraMap_mem_nonunits_of_mem_modularLocalizedAtPoint PlaceSpecialization.LevelOneProlongationPair modularFunctionFieldBar PlaceSpecialization heckeAlphaBar coe_heckeAlphaBar heckeBetaBar coe_heckeBetaBar HeckeAlphaBarIntegral HeckeBetaBarIntegral ratFuncEquivCharLOneC charLGeomPlaceEquiv charLGeomPlaceOfPoint charLGeomPlaceOfPoint_injective transcendental_jqModC ssJSet frickeInvolutionBar cuspZeroBar_def isFrickeAutFull_frickeInvolutionFull cuspInftyBar jq_mem_full IsCusp coeffMap_ofPowerSeries coeffMap_jqModC modularFunctionFieldFullC jqModC_mem_full modularFunctionFieldC_le_full coeffMap_qExpand isIntegral_adjoin_jq_modularUnitSeries isIntegral_adjoin_jq_modularUnitSeries_inv modularUnitSeries_mem_modularFunctionFieldFull frobOnPlacesGeomLevel_charLGeomPlaceEquiv_placeInfty eq_charLGeomPlaceOfPoint_of_ord_pos finrank_adjoin_coeffEmb_modularUnitSeries_inv hasPrincipalDivisors_modularFunctionFieldBar_unconditional isCusp_iff_ord_neg eq_cuspInftyBar_or_eq_cuspZeroBar isCusp_cuspInftyBar isCusp_cuspZeroBar ord_cuspInftyBar_coeffEmb_modularUnitSeries ord_cuspZeroBar_coeffEmb_modularUnitSeries ord_coeffEmb_modularUnitSeries_of_not_isCusp ord_cuspInftyBar_coeffEmb_jq ord_cuspInftyBar_coeffEmb_qExpand frickeInvolutionBar_frickeInvolutionBar frickeInvolutionBar_coeffEmb_qExpand exists_isFrickeAutFull_of_neZero jWidth jWidth_eq_one_or map_intCast_pow_char_eq_qExpand delta_pow_mul_prod_jqModC_sub_pow_eq_one zero_mem_ssJSet_of_lt_five ssJSet_finite pow_q_sq_eq_self_of_mem_ssJSet restrictAlong_heckeAlphaBar_frickeInvolutionBar_smul restrictAlong_heckeBetaBar_frickeInvolutionBar_smul frickeInvolutionBar_coeffEmb_modularUnitSeries"
namespace PlaceSpecialization
p2m_export "ModularCurve.PlaceSpecialization" "LevelOneProlongationPair jFun jqFun redFst redSnd IsStrictTypeOne IsStrictTypeTwo sp d0_jN d4 redFst_eq_charLGeomPlaceOfPoint_of_ord_pos redSnd_eq_charLGeomPlaceOfPoint_of_ord_pos redFst_eq_placeInfty_of_forall_ord_le_zero sp_eq_placeInfty_of_forall_ord_le_zero sp_eq_charLGeomPlaceOfPoint_of_ord_pos red_surjective"
namespace LevelOneProlongationPair
p2m_export "ModularCurve.PlaceSpecialization.LevelOneProlongationPair" "residue₁ residue₁_apply residue₁_coeffMap redBar ι_coe ι R₁ redBar_residue mem_integersFst_iff_coe_mem_modularLocalized residue_coeffEmb_modularUnitSeries_ne_zero"
p2m_open "ModularCurve.PlaceSpecialization.LevelOneProlongationPair ModularCurve.PlaceSpecialization ModularCurve~coeffMap_injective"

variable {q : ℕ} [Fact q.Prime] {A : ValuationSubring (AlgebraicClosure ℚ)}
  {k : Type*} [Field k] [CharP k q] {red : A →+* k}
  {data : ModularPolynomialData q} {hKr : KroneckerCongruence q data}
  {hα : HeckeAlphaBarIntegral (AlgebraicClosure ℚ) 1 q}
  {hβ : HeckeBetaBarIntegral (AlgebraicClosure ℚ) 1 q}
  {P : PlaceSpecialization A q 1 data hKr k red hα hβ} (R : LevelOneProlongationPair P)

noncomputable def uFun : ↥(modularFunctionFieldBar (1 * q)) :=
  ⟨coeffEmb (AlgebraicClosure ℚ) (modularUnitSeries (1 * q)),
    coeffEmb_mem_laurentBaseChange (AlgebraicClosure ℚ)
      (modularUnitSeries_mem_modularFunctionFieldFull (1 * q))⟩

def UInvFinite (W : Place (AlgebraicClosure ℚ) ↥(modularFunctionFieldBar (1 * q))) : Prop :=
  ∃ a : A, ((uFun (q := q))⁻¹ : ↥(modularFunctionFieldBar (1 * q)))
      - algebraMap (AlgebraicClosure ℚ) _ (a : AlgebraicClosure ℚ) ∈ W.toValuationSubring.nonunits

private def _root_.ModularCurve.PlaceSpecialization.LevelOneProlongationPair.ReducesOnUInvChart (W : Place (AlgebraicClosure ℚ) ↥(modularFunctionFieldBar (1 * q)))
    (Q : Place (ResidueField A) ↥(modularFunctionFieldFullC (ResidueField A) 1)) : Prop :=
  ∀ h : R.R₁.integers,
    IsIntegral (Algebra.adjoin (AlgebraicClosure ℚ)
      {(((uFun (q := q))⁻¹ : ↥(modularFunctionFieldBar (1 * q))) : ↥(modularFunctionFieldBar (1 * q)))}) (h : ↥(modularFunctionFieldBar (1 * q))) →
    ∀ a : A, (h : ↥(modularFunctionFieldBar (1 * q))) - algebraMap (AlgebraicClosure ℚ) _ (a : AlgebraicClosure ℚ)
        ∈ W.toValuationSubring.nonunits →
      R.R₁.residue h - algebraMap (ResidueField A) _ (IsLocalRing.residue A a) ∈ Q.toValuationSubring.nonunits

p2m_export "ModularCurve.PlaceSpecialization.LevelOneProlongationPair" "ReducesOnUInvChart"
set_option maxHeartbeats 16000000 in

private theorem _root_.ModularCurve.PlaceSpecialization.LevelOneProlongationPair.residue_sub_mem_nonunits_of_reducesOnUInvChart
    (hu : (uFun (q := q)) ∈ R.R₁.integers) (hu' : (uFun (q := q))⁻¹ ∈ R.R₁.integers)
    (hu0 : R.R₁.residue ⟨uFun, hu⟩ ≠ 0)
    (W : Place (AlgebraicClosure ℚ) ↥(modularFunctionFieldBar (1 * q)))
    (Q : Place (ResidueField A) ↥(modularFunctionFieldFullC (ResidueField A) 1))
    (hfin : UInvFinite (A := A) W) (hred : R.ReducesOnUInvChart W Q)
    (hūQ : Q.ord (R.R₁.residue ⟨uFun, hu⟩ : ↥(modularFunctionFieldFullC (ResidueField A) 1)) = 0)
    (h : ↥(modularFunctionFieldBar (1 * q))) (hh : h ∈ R.R₁.integers) (m : ℕ)
    (hint : IsIntegral (Algebra.adjoin (AlgebraicClosure ℚ)
      {(((uFun (q := q))⁻¹ : ↥(modularFunctionFieldBar (1 * q))) : ↥(modularFunctionFieldBar (1 * q)))})
      (h * ((uFun (q := q))⁻¹) ^ m))
    (c : A) (hc : h - algebraMap (AlgebraicClosure ℚ) _ (c : AlgebraicClosure ℚ) ∈ W.toValuationSubring.nonunits) :
    R.R₁.residue ⟨h, hh⟩ - algebraMap (ResidueField A) _ (IsLocalRing.residue A c) ∈ Q.toValuationSubring.nonunits := by
  classical
  obtain ⟨a₀, ha₀⟩ := hfin
  have hu_ne : (uFun (q := q) : ↥(modularFunctionFieldBar (1 * q))) ≠ 0 := by
    intro h0
    apply hu0
    have hz : (⟨uFun, hu⟩ : R.R₁.integers) = 0 := Subtype.ext h0
    rw [hz, map_zero]
  have hconst_eq : algebraMap (AlgebraicClosure ℚ) ↥(modularFunctionFieldBar (1 * q)) ((c * a₀ ^ m : A) : AlgebraicClosure ℚ)
      = algebraMap (AlgebraicClosure ℚ) ↥(modularFunctionFieldBar (1 * q)) (c : AlgebraicClosure ℚ)
        * (algebraMap (AlgebraicClosure ℚ) ↥(modularFunctionFieldBar (1 * q)) (a₀ : AlgebraicClosure ℚ)) ^ m := by
    rw [MulMemClass.coe_mul, SubmonoidClass.coe_pow, map_mul, map_pow]

  have hcW : algebraMap (AlgebraicClosure ℚ) ↥(modularFunctionFieldBar (1 * q)) (c : AlgebraicClosure ℚ) ∈ W.toValuationSubring :=
    W.algebraMap_mem' _
  have ha₀W : algebraMap (AlgebraicClosure ℚ) ↥(modularFunctionFieldBar (1 * q)) (a₀ : AlgebraicClosure ℚ) ∈ W.toValuationSubring :=
    W.algebraMap_mem' _
  obtain ⟨hhc_mem, hhc_max⟩ := ValuationSubring.mem_nonunits_iff_exists_mem_maximalIdeal.mp hc
  obtain ⟨hxa_mem, hxa_max⟩ := ValuationSubring.mem_nonunits_iff_exists_mem_maximalIdeal.mp ha₀
  have hhW : h ∈ W.toValuationSubring := by
    have := add_mem hhc_mem hcW
    simpa using this
  have hxW : (uFun (q := q))⁻¹ ∈ W.toValuationSubring := by
    have := add_mem hxa_mem ha₀W
    simpa using this
  have e1 : IsLocalRing.residue W.toValuationSubring ⟨h, hhW⟩
      = IsLocalRing.residue W.toValuationSubring ⟨_, hcW⟩ :=
    Ideal.Quotient.eq.mpr (by
      have ee : (⟨h, hhW⟩ - ⟨_, hcW⟩ : W.toValuationSubring) = ⟨_, hhc_mem⟩ := Subtype.ext rfl
      rw [ee]; exact hhc_max)
  have e2 : IsLocalRing.residue W.toValuationSubring ⟨(uFun (q := q))⁻¹, hxW⟩
      = IsLocalRing.residue W.toValuationSubring ⟨_, ha₀W⟩ :=
    Ideal.Quotient.eq.mpr (by
      have ee : (⟨(uFun (q := q))⁻¹, hxW⟩ - ⟨_, ha₀W⟩ : W.toValuationSubring) = ⟨_, hxa_mem⟩ := Subtype.ext rfl
      rw [ee]; exact hxa_max)
  have hprod_mem : h * ((uFun (q := q))⁻¹) ^ m ∈ W.toValuationSubring := mul_mem hhW (pow_mem hxW m)
  have hconst_mem : algebraMap (AlgebraicClosure ℚ) ↥(modularFunctionFieldBar (1 * q)) ((c * a₀ ^ m : A) : AlgebraicClosure ℚ)
      ∈ W.toValuationSubring := W.algebraMap_mem' _
  have hprodW : h * ((uFun (q := q))⁻¹) ^ m
      - algebraMap (AlgebraicClosure ℚ) ↥(modularFunctionFieldBar (1 * q)) ((c * a₀ ^ m : A) : AlgebraicClosure ℚ)
        ∈ W.toValuationSubring.nonunits := by
    rw [ValuationSubring.mem_nonunits_iff_exists_mem_maximalIdeal]
    refine ⟨sub_mem hprod_mem hconst_mem, ?_⟩
    rw [← Ideal.Quotient.eq_zero_iff_mem]
    have e3 : (⟨h * ((uFun (q := q))⁻¹) ^ m
        - algebraMap (AlgebraicClosure ℚ) ↥(modularFunctionFieldBar (1 * q)) ((c * a₀ ^ m : A) : AlgebraicClosure ℚ),
          sub_mem hprod_mem hconst_mem⟩ : W.toValuationSubring)
        = ⟨h, hhW⟩ * ⟨(uFun (q := q))⁻¹, hxW⟩ ^ m - ⟨_, hcW⟩ * ⟨_, ha₀W⟩ ^ m := by
      apply Subtype.ext
      simp [hconst_eq]
    show IsLocalRing.residue W.toValuationSubring _ = 0
    rw [e3, map_sub, map_mul, map_pow, map_mul, map_pow, e1, e2, sub_self]

  have hxint : IsIntegral (Algebra.adjoin (AlgebraicClosure ℚ) {((uFun (q := q))⁻¹ : ↥(modularFunctionFieldBar (1 * q)))})
      ((uFun (q := q))⁻¹ : ↥(modularFunctionFieldBar (1 * q))) := by
    have := @isIntegral_algebraMap (Algebra.adjoin (AlgebraicClosure ℚ) {((uFun (q := q))⁻¹ : ↥(modularFunctionFieldBar (1 * q)))}) ↥(modularFunctionFieldBar (1 * q)) _ _ _
      ⟨(uFun (q := q))⁻¹, Algebra.self_mem_adjoin_singleton _ _⟩
    simpa using this
  have hQx := hred ⟨(uFun (q := q))⁻¹, hu'⟩ hxint a₀ ha₀
  have hQp := hred ⟨h * ((uFun (q := q))⁻¹) ^ m, mul_mem hh (pow_mem hu' m)⟩ hint (c * a₀ ^ m) hprodW

  have hux : (⟨uFun, hu⟩ : R.R₁.integers) * ⟨(uFun (q := q))⁻¹, hu'⟩ = 1 := by
    apply Subtype.ext
    push_cast
    exact mul_inv_cancel₀ hu_ne
  have hρux : R.R₁.residue ⟨uFun, hu⟩ * R.R₁.residue ⟨(uFun (q := q))⁻¹, hu'⟩ = 1 := by
    rw [← map_mul, hux, map_one]
  have hρp : R.R₁.residue ⟨h * ((uFun (q := q))⁻¹) ^ m, mul_mem hh (pow_mem hu' m)⟩
      = R.R₁.residue ⟨h, hh⟩ * R.R₁.residue ⟨(uFun (q := q))⁻¹, hu'⟩ ^ m := by
    rw [← map_pow, ← map_mul]
    congr 1

  have hcQ : algebraMap (ResidueField A) ↥(modularFunctionFieldFullC (ResidueField A) 1) (IsLocalRing.residue A c) ∈ Q.toValuationSubring :=
    Q.algebraMap_mem' _
  have ha₀Q : algebraMap (ResidueField A) ↥(modularFunctionFieldFullC (ResidueField A) 1) (IsLocalRing.residue A a₀) ∈ Q.toValuationSubring :=
    Q.algebraMap_mem' _
  have hca₀Q : algebraMap (ResidueField A) ↥(modularFunctionFieldFullC (ResidueField A) 1) (IsLocalRing.residue A (c * a₀ ^ m)) ∈ Q.toValuationSubring :=
    Q.algebraMap_mem' _
  obtain ⟨hxq_mem, hxq_max⟩ := ValuationSubring.mem_nonunits_iff_exists_mem_maximalIdeal.mp hQx
  obtain ⟨hpq_mem, hpq_max⟩ := ValuationSubring.mem_nonunits_iff_exists_mem_maximalIdeal.mp hQp
  have hρxQ : R.R₁.residue ⟨(uFun (q := q))⁻¹, hu'⟩ ∈ Q.toValuationSubring := by
    have := add_mem hxq_mem ha₀Q
    simpa using this
  have hρpQ : R.R₁.residue ⟨h * ((uFun (q := q))⁻¹) ^ m, mul_mem hh (pow_mem hu' m)⟩ ∈ Q.toValuationSubring := by
    have := add_mem hpq_mem hca₀Q
    simpa using this
  obtain ⟨hρuQ, huunit⟩ := Q.exists_isUnit_of_ord_eq_zero hu0 hūQ
  have hxu_pow : ((uFun (q := q))⁻¹ : ↥(modularFunctionFieldBar (1 * q))) ^ m * (uFun (q := q) : ↥(modularFunctionFieldBar (1 * q))) ^ m = 1 := by
    rw [← mul_pow, inv_mul_cancel₀ hu_ne, one_pow]
  have key0 : (⟨h, hh⟩ : R.R₁.integers)
      = ⟨h * ((uFun (q := q))⁻¹) ^ m, mul_mem hh (pow_mem hu' m)⟩ * ⟨uFun, hu⟩ ^ m := by
    apply Subtype.ext
    push_cast
    rw [mul_assoc, hxu_pow, mul_one]
  have hρhQ : R.R₁.residue ⟨h, hh⟩ ∈ Q.toValuationSubring := by
    have key : R.R₁.residue ⟨h, hh⟩
        = R.R₁.residue ⟨h * ((uFun (q := q))⁻¹) ^ m, mul_mem hh (pow_mem hu' m)⟩
          * R.R₁.residue ⟨uFun, hu⟩ ^ m := by
      rw [← map_pow, ← map_mul, ← key0]
    rw [key]
    exact mul_mem hρpQ (pow_mem hρuQ m)

  have f1 : IsLocalRing.residue Q.toValuationSubring ⟨_, hρxQ⟩
      = IsLocalRing.residue Q.toValuationSubring ⟨_, ha₀Q⟩ :=
    Ideal.Quotient.eq.mpr (by
      have ee : (⟨_, hρxQ⟩ - ⟨_, ha₀Q⟩ : Q.toValuationSubring) = ⟨_, hxq_mem⟩ := Subtype.ext rfl
      rw [ee]; exact hxq_max)
  have f2 : IsLocalRing.residue Q.toValuationSubring ⟨_, hρpQ⟩
      = IsLocalRing.residue Q.toValuationSubring ⟨_, hca₀Q⟩ :=
    Ideal.Quotient.eq.mpr (by
      have ee : (⟨_, hρpQ⟩ - ⟨_, hca₀Q⟩ : Q.toValuationSubring) = ⟨_, hpq_mem⟩ := Subtype.ext rfl
      rw [ee]; exact hpq_max)

  have hxunit : IsUnit (⟨_, hρxQ⟩ : Q.toValuationSubring) := by
    refine isUnit_iff_exists_inv.mpr ⟨⟨_, hρuQ⟩, Subtype.ext ?_⟩
    push_cast
    rw [mul_comm]; exact hρux
  have hā₀ : IsLocalRing.residue Q.toValuationSubring ⟨_, ha₀Q⟩ ≠ 0 := by
    rw [← f1]
    exact (IsLocalRing.residue_ne_zero_iff_isUnit _).mpr hxunit

  have g1 : (⟨_, hρpQ⟩ : Q.toValuationSubring) = ⟨_, hρhQ⟩ * ⟨_, hρxQ⟩ ^ m := by
    apply Subtype.ext
    push_cast
    exact hρp
  have g2 : (⟨_, hca₀Q⟩ : Q.toValuationSubring) = ⟨_, hcQ⟩ * ⟨_, ha₀Q⟩ ^ m := by
    apply Subtype.ext
    push_cast
    rw [map_mul, map_pow, map_mul, map_pow]
  rw [g1, g2, map_mul, map_pow, map_mul, map_pow, f1] at f2
  have f3 : IsLocalRing.residue Q.toValuationSubring ⟨_, hρhQ⟩
      = IsLocalRing.residue Q.toValuationSubring ⟨_, hcQ⟩ :=
    mul_right_cancel₀ (pow_ne_zero m hā₀) f2

  rw [ValuationSubring.mem_nonunits_iff_exists_mem_maximalIdeal]
  refine ⟨sub_mem hρhQ hcQ, ?_⟩
  have ee : (⟨_, sub_mem hρhQ hcQ⟩ : Q.toValuationSubring) = ⟨_, hρhQ⟩ - ⟨_, hcQ⟩ := Subtype.ext rfl
  rw [ee]
  exact Ideal.Quotient.eq.mp f3

p2m_export "ModularCurve.PlaceSpecialization.LevelOneProlongationPair" "residue_sub_mem_nonunits_of_reducesOnUInvChart"

end ModularCurve.PlaceSpecialization.LevelOneProlongationPair

namespace ModularCurve
p2m_export "ModularCurve" "CharPReduction.modularLocalized coeffMap coeffMap_coeff coeffMap_single coeffMap_coeffMap coeffMap_congr algebraMap_laurentSeries_eq_single coeffEmb coeffEmb_mem_laurentBaseChange jqModC jqNModC jqModC_rat modularFunctionFieldC jqModC_mem qExpand qExpand_coeff_mul qExpand_coeff_of_not_dvd qExpand_one_apply eisenstein4 dedekindEtaUnit constantCoeff_dedekindEtaUnit dedekindEtaUnitInv dedekindEtaUnit_mul_inv jNum constantCoeff_jNum jq ofPowerSeries_coeff_of_neg ModularPolynomialData jq_mem jqd_mem_full modularFunctionField_le_full deltaSeries deltaSeriesN deltaSeriesN_ne_zero modularUnitSeries NodeLocalized.mem_modularLocalizedAtPoint_of_mem_modularLocalized_of_isIntegral qExpand_jqModC_eq_pow frobeniusGeomLevel frobeniusGeomLevel_jq frobOnPlacesGeomLevel mem_frobOnPlacesGeomLevel_iff frobOnPlacesGeomLevel_injective KroneckerCongruence NodeLocalized.exists_sub_algebraMap_mem_nonunits_of_mem_modularLocalizedAtPoint PlaceSpecialization.LevelOneProlongationPair modularFunctionFieldBar PlaceSpecialization heckeAlphaBar coe_heckeAlphaBar heckeBetaBar coe_heckeBetaBar HeckeAlphaBarIntegral HeckeBetaBarIntegral ratFuncEquivCharLOneC charLGeomPlaceEquiv charLGeomPlaceOfPoint charLGeomPlaceOfPoint_injective transcendental_jqModC ssJSet frickeInvolutionBar cuspZeroBar_def isFrickeAutFull_frickeInvolutionFull cuspInftyBar jq_mem_full IsCusp coeffMap_ofPowerSeries coeffMap_jqModC modularFunctionFieldFullC jqModC_mem_full modularFunctionFieldC_le_full coeffMap_qExpand isIntegral_adjoin_jq_modularUnitSeries isIntegral_adjoin_jq_modularUnitSeries_inv modularUnitSeries_mem_modularFunctionFieldFull frobOnPlacesGeomLevel_charLGeomPlaceEquiv_placeInfty eq_charLGeomPlaceOfPoint_of_ord_pos finrank_adjoin_coeffEmb_modularUnitSeries_inv hasPrincipalDivisors_modularFunctionFieldBar_unconditional isCusp_iff_ord_neg eq_cuspInftyBar_or_eq_cuspZeroBar isCusp_cuspInftyBar isCusp_cuspZeroBar ord_cuspInftyBar_coeffEmb_modularUnitSeries ord_cuspZeroBar_coeffEmb_modularUnitSeries ord_coeffEmb_modularUnitSeries_of_not_isCusp ord_cuspInftyBar_coeffEmb_jq ord_cuspInftyBar_coeffEmb_qExpand frickeInvolutionBar_frickeInvolutionBar frickeInvolutionBar_coeffEmb_qExpand exists_isFrickeAutFull_of_neZero jWidth jWidth_eq_one_or map_intCast_pow_char_eq_qExpand delta_pow_mul_prod_jqModC_sub_pow_eq_one zero_mem_ssJSet_of_lt_five ssJSet_finite pow_q_sq_eq_self_of_mem_ssJSet restrictAlong_heckeAlphaBar_frickeInvolutionBar_smul restrictAlong_heckeBetaBar_frickeInvolutionBar_smul frickeInvolutionBar_coeffEmb_modularUnitSeries"
p2m_open "ModularCurve~coeffMap_injective"

theorem pinN_G5 {k : Type*} [Field k] {q : ℕ} [Fact q.Prime] [CharP k q]
    (data : ModularPolynomialData q) (hKr : KroneckerCongruence q data) (a : k) :
    frobOnPlacesGeomLevel k 1 data hKr (charLGeomPlaceOfPoint k a) = charLGeomPlaceOfPoint k (a ^ q) := by
  letI := Classical.decEq (RatFunc k)
  haveI : CharP ↥(modularFunctionFieldC k 1) q :=
    charP_of_injective_algebraMap (algebraMap k ↥(modularFunctionFieldC k 1)).injective q
  set J : ↥(modularFunctionFieldC k 1) := ⟨jqModC k, jqModC_mem k 1⟩ with hJ

  have hord1 : (charLGeomPlaceOfPoint k a).ord (J - algebraMap k _ a) = 1 := by
    classical
    have e1 : (charLGeomPlaceOfPoint k a).ord (J - algebraMap k _ a)
        = (AlgebraicCurve.RationalFunctionField.placeOfPoint k a).ord
            (RatFunc.X - algebraMap k (RatFunc k) a) := by
      have hJX : (J - algebraMap k _ a) = ratFuncEquivCharLOneC k (RatFunc.X - algebraMap k (RatFunc k) a) := by
        rw [map_sub, ModularCurve.pinN_ratFuncEquivCharLOneC_X, AlgEquiv.commutes]
      rw [hJX, show charLGeomPlaceOfPoint k a
          = charLGeomPlaceEquiv k (AlgebraicCurve.RationalFunctionField.placeOfPoint k a) from rfl,
        ModularCurve.pinN_ord_charLGeomPlaceEquiv]
    rw [e1]
    have hXa : (RatFunc.X - algebraMap k (RatFunc k) a)
        = algebraMap (Polynomial k) (RatFunc k) (Polynomial.X - Polynomial.C a) := by
      rw [map_sub, RatFunc.algebraMap_X, RatFunc.algebraMap_C, RatFunc.algebraMap_eq_C]
    rw [hXa, AlgebraicCurve.RationalFunctionField.ord_X_sub_C k a, Finsupp.add_apply,
      Finsupp.single_eq_same, Finsupp.single_apply, if_neg]
    · rfl
    ·
      intro h
      have hX : (RatFunc.X : RatFunc k) ∈ (AlgebraicCurve.RationalFunctionField.placeOfPoint k a).toValuationSubring := by
        rw [AlgebraicCurve.RationalFunctionField.placeOfPoint_eq_ofHeightOneSpectrum]
        have := AlgebraicCurve.RationalFunctionField.algebraMap_mem_ofHeightOneSpectrum k
          (AlgebraicCurve.RationalFunctionField.heightOneSpectrumOfIrreducible k (Polynomial.irreducible_X_sub_C a))
          Polynomial.X
        rwa [RatFunc.algebraMap_X] at this
      rw [← h, AlgebraicCurve.RationalFunctionField.placeInfty_toValuationSubring,
        Valuation.mem_valuationSubring_iff, RatFunc.inftyValuation.X, ← WithZero.exp_zero,
        WithZero.exp_le_exp] at hX
      norm_num at hX

  have hfrob : frobeniusGeomLevel k 1 data hKr (J - algebraMap k _ (a ^ q))
      = (J - algebraMap k _ a) ^ q := by
    rw [map_sub, hJ, frobeniusGeomLevel_jq, AlgHom.commutes, sub_pow_char, ← map_pow]
  have hJa_mem : (J - algebraMap k _ a) ∈ (charLGeomPlaceOfPoint k a).toValuationSubring :=
    Place.mem_of_ord_nonneg _ (by intro h0; rw [h0, Place.ord_zero] at hord1; exact zero_ne_one hord1)
      (by rw [hord1]; exact zero_le_one)
  apply ModularCurve.eq_charLGeomPlaceOfPoint_of_ord_pos

  have hmem : (J - algebraMap k _ (a ^ q))
      ∈ (frobOnPlacesGeomLevel k 1 data hKr (charLGeomPlaceOfPoint k a)).toValuationSubring := by
    rw [mem_frobOnPlacesGeomLevel_iff, hfrob]
    exact pow_mem hJa_mem q
  have hne : (J - algebraMap k _ (a ^ q)) ≠ 0 := by
    intro h0
    have := congrArg (frobeniusGeomLevel k 1 data hKr) h0
    rw [hfrob, map_zero] at this
    have h1 := congrArg ((charLGeomPlaceOfPoint k a).ord) this
    rw [← zpow_natCast, Place.ord_zpow, hord1, Place.ord_zero] at h1
    simp at h1
    exact (Fact.out : q.Prime).ne_zero h1
  rcases (Place.ord_nonneg_of_mem _ hmem).lt_or_eq with hlt | heq
  · exact hlt
  · exfalso

    have hinv_mem : (J - algebraMap k _ (a ^ q))⁻¹
        ∈ (frobOnPlacesGeomLevel k 1 data hKr (charLGeomPlaceOfPoint k a)).toValuationSubring :=
      Place.mem_of_ord_nonneg _ (inv_ne_zero hne) (by rw [Place.ord_inv, ← heq, neg_zero])
    rw [mem_frobOnPlacesGeomLevel_iff, map_inv₀, hfrob] at hinv_mem
    have h2 := Place.ord_nonneg_of_mem _ hinv_mem
    rw [Place.ord_inv, ← zpow_natCast, Place.ord_zpow, hord1, mul_one] at h2
    have : (0 : ℤ) < q := by exact_mod_cast (Fact.out : q.Prime).pos
    omega

end ModularCurve

namespace ModularCurve
p2m_export "ModularCurve" "CharPReduction.modularLocalized coeffMap coeffMap_coeff coeffMap_single coeffMap_coeffMap coeffMap_congr algebraMap_laurentSeries_eq_single coeffEmb coeffEmb_mem_laurentBaseChange jqModC jqNModC jqModC_rat modularFunctionFieldC jqModC_mem qExpand qExpand_coeff_mul qExpand_coeff_of_not_dvd qExpand_one_apply eisenstein4 dedekindEtaUnit constantCoeff_dedekindEtaUnit dedekindEtaUnitInv dedekindEtaUnit_mul_inv jNum constantCoeff_jNum jq ofPowerSeries_coeff_of_neg ModularPolynomialData jq_mem jqd_mem_full modularFunctionField_le_full deltaSeries deltaSeriesN deltaSeriesN_ne_zero modularUnitSeries NodeLocalized.mem_modularLocalizedAtPoint_of_mem_modularLocalized_of_isIntegral qExpand_jqModC_eq_pow frobeniusGeomLevel frobeniusGeomLevel_jq frobOnPlacesGeomLevel mem_frobOnPlacesGeomLevel_iff frobOnPlacesGeomLevel_injective KroneckerCongruence NodeLocalized.exists_sub_algebraMap_mem_nonunits_of_mem_modularLocalizedAtPoint PlaceSpecialization.LevelOneProlongationPair modularFunctionFieldBar PlaceSpecialization heckeAlphaBar coe_heckeAlphaBar heckeBetaBar coe_heckeBetaBar HeckeAlphaBarIntegral HeckeBetaBarIntegral ratFuncEquivCharLOneC charLGeomPlaceEquiv charLGeomPlaceOfPoint charLGeomPlaceOfPoint_injective transcendental_jqModC ssJSet frickeInvolutionBar cuspZeroBar_def isFrickeAutFull_frickeInvolutionFull cuspInftyBar jq_mem_full IsCusp coeffMap_ofPowerSeries coeffMap_jqModC modularFunctionFieldFullC jqModC_mem_full modularFunctionFieldC_le_full coeffMap_qExpand isIntegral_adjoin_jq_modularUnitSeries isIntegral_adjoin_jq_modularUnitSeries_inv modularUnitSeries_mem_modularFunctionFieldFull frobOnPlacesGeomLevel_charLGeomPlaceEquiv_placeInfty eq_charLGeomPlaceOfPoint_of_ord_pos finrank_adjoin_coeffEmb_modularUnitSeries_inv hasPrincipalDivisors_modularFunctionFieldBar_unconditional isCusp_iff_ord_neg eq_cuspInftyBar_or_eq_cuspZeroBar isCusp_cuspInftyBar isCusp_cuspZeroBar ord_cuspInftyBar_coeffEmb_modularUnitSeries ord_cuspZeroBar_coeffEmb_modularUnitSeries ord_coeffEmb_modularUnitSeries_of_not_isCusp ord_cuspInftyBar_coeffEmb_jq ord_cuspInftyBar_coeffEmb_qExpand frickeInvolutionBar_frickeInvolutionBar frickeInvolutionBar_coeffEmb_qExpand exists_isFrickeAutFull_of_neZero jWidth jWidth_eq_one_or map_intCast_pow_char_eq_qExpand delta_pow_mul_prod_jqModC_sub_pow_eq_one zero_mem_ssJSet_of_lt_five ssJSet_finite pow_q_sq_eq_self_of_mem_ssJSet restrictAlong_heckeAlphaBar_frickeInvolutionBar_smul restrictAlong_heckeBetaBar_frickeInvolutionBar_smul frickeInvolutionBar_coeffEmb_modularUnitSeries"
namespace PlaceSpecialization
p2m_export "ModularCurve.PlaceSpecialization" "LevelOneProlongationPair jFun jqFun redFst redSnd IsStrictTypeOne IsStrictTypeTwo sp d0_jN d4 redFst_eq_charLGeomPlaceOfPoint_of_ord_pos redSnd_eq_charLGeomPlaceOfPoint_of_ord_pos redFst_eq_placeInfty_of_forall_ord_le_zero sp_eq_placeInfty_of_forall_ord_le_zero sp_eq_charLGeomPlaceOfPoint_of_ord_pos red_surjective"
namespace LevelOneProlongationPair
p2m_export "ModularCurve.PlaceSpecialization.LevelOneProlongationPair" "residue₁ residue₁_apply residue₁_coeffMap redBar ι_coe ι R₁ redBar_residue mem_integersFst_iff_coe_mem_modularLocalized residue_coeffEmb_modularUnitSeries_ne_zero"
p2m_open "ModularCurve.PlaceSpecialization.LevelOneProlongationPair ModularCurve.PlaceSpecialization ModularCurve~coeffMap_injective"

variable {q : ℕ} [Fact q.Prime] {A : ValuationSubring (AlgebraicClosure ℚ)}
  {k : Type*} [Field k] [CharP k q] {red : A →+* k}
  {data : ModularPolynomialData q} {hKr : KroneckerCongruence q data}
  {hα : HeckeAlphaBarIntegral (AlgebraicClosure ℚ) 1 q}
  {hβ : HeckeBetaBarIntegral (AlgebraicClosure ℚ) 1 q}
  {P : PlaceSpecialization A q 1 data hKr k red hα hβ} (R : LevelOneProlongationPair P)

theorem pinN_eq_zero_of_algebraMap_mem_maximalIdeal {K F : Type*} [Field K] [Field F] [Algebra K F]
    (v : Place K F) (e : K)
    (h : (⟨algebraMap K F e, v.algebraMap_mem' e⟩ : v.toValuationSubring) ∈ IsLocalRing.maximalIdeal _) :
    e = 0 := by
  by_contra he
  apply (IsLocalRing.mem_maximalIdeal _).mp h
  refine isUnit_iff_exists_inv.mpr ⟨⟨algebraMap K F e⁻¹, v.algebraMap_mem' _⟩, Subtype.ext ?_⟩
  show algebraMap K F e * algebraMap K F e⁻¹ = 1
  rw [← map_mul, mul_inv_cancel₀ he, map_one]

private theorem _root_.ModularCurve.PlaceSpecialization.LevelOneProlongationPair.pinN_exists_jFun_mem_integers₁ : ∃ h : jFun (q := q) ∈ R.R₁.integers,
    ((R.R₁.residue ⟨_, h⟩ : modularFunctionFieldFullC (ResidueField A) 1) : LaurentSeries (ResidueField A))
      = jqModC (ResidueField A) := by
  have hc : coeffMap A.subtype (jqModC A) = coeffEmb (AlgebraicClosure ℚ) jq := by
    rw [coeffMap_jqModC, coeffEmb, ← jqModC_rat, coeffMap_jqModC]
  have hy : coeffMap A.subtype (jqModC A) ∈ modularFunctionFieldBar (1 * q) := by
    rw [hc]; exact (jFun (q := q)).2
  obtain ⟨h, e⟩ := R.residue₁_coeffMap (jqModC A) hy
  have hj : (⟨coeffMap A.subtype (jqModC A), hy⟩ : modularFunctionFieldBar (1 * q)) = jFun (q := q) :=
    Subtype.ext hc
  have key : ∀ (z : modularFunctionFieldBar (1 * q)) (hz : z ∈ R.R₁.integers), z = jFun (q := q) →
      ((R.R₁.residue ⟨z, hz⟩ : modularFunctionFieldFullC (ResidueField A) 1) : LaurentSeries (ResidueField A))
        = coeffMap (IsLocalRing.residue A) (jqModC A) →
      ∃ h : jFun (q := q) ∈ R.R₁.integers,
        ((R.R₁.residue ⟨_, h⟩ : modularFunctionFieldFullC (ResidueField A) 1) : LaurentSeries (ResidueField A))
          = jqModC (ResidueField A) := by
    rintro z hz rfl e'
    exact ⟨hz, e'.trans (coeffMap_jqModC _)⟩
  exact key _ h hj e

p2m_export "ModularCurve.PlaceSpecialization.LevelOneProlongationPair" "pinN_exists_jFun_mem_integers₁"

private theorem _root_.ModularCurve.PlaceSpecialization.LevelOneProlongationPair.pinN_exists_jqFun_mem_integers₁ : ∃ h : jqFun (q := q) ∈ R.R₁.integers,
    ((R.R₁.residue ⟨_, h⟩ : modularFunctionFieldFullC (ResidueField A) 1) : LaurentSeries (ResidueField A))
      = qExpand (ResidueField A) (1 * q) (jqModC (ResidueField A)) := by
  have hc : coeffMap A.subtype (qExpand A (1 * q) (jqModC A))
      = coeffEmb (AlgebraicClosure ℚ) (qExpand ℚ (1 * q) jq) := by
    rw [ModularCurve.coeffMap_qExpand, coeffMap_jqModC, coeffEmb, ModularCurve.coeffMap_qExpand, ← jqModC_rat,
      coeffMap_jqModC]
  have hy : coeffMap A.subtype (qExpand A (1 * q) (jqModC A)) ∈ modularFunctionFieldBar (1 * q) := by
    rw [hc]; exact (jqFun (q := q)).2
  obtain ⟨h, e⟩ := R.residue₁_coeffMap (qExpand A (1 * q) (jqModC A)) hy
  have hj : (⟨coeffMap A.subtype (qExpand A (1 * q) (jqModC A)), hy⟩ : modularFunctionFieldBar (1 * q))
      = jqFun (q := q) :=
    Subtype.ext hc
  have key : ∀ (z : modularFunctionFieldBar (1 * q)) (hz : z ∈ R.R₁.integers), z = jqFun (q := q) →
      ((R.R₁.residue ⟨z, hz⟩ : modularFunctionFieldFullC (ResidueField A) 1) : LaurentSeries (ResidueField A))
        = coeffMap (IsLocalRing.residue A) (qExpand A (1 * q) (jqModC A)) →
      ∃ h : jqFun (q := q) ∈ R.R₁.integers,
        ((R.R₁.residue ⟨_, h⟩ : modularFunctionFieldFullC (ResidueField A) 1) : LaurentSeries (ResidueField A))
          = qExpand (ResidueField A) (1 * q) (jqModC (ResidueField A)) := by
    rintro z hz rfl e'
    refine ⟨hz, e'.trans ?_⟩
    rw [ModularCurve.coeffMap_qExpand, coeffMap_jqModC]
  exact key _ h hj e

p2m_export "ModularCurve.PlaceSpecialization.LevelOneProlongationPair" "pinN_exists_jqFun_mem_integers₁"
theorem exists_coords_of_isStrictTypeOne
    (W : Place (AlgebraicClosure ℚ) ↥(modularFunctionFieldBar (1 * q))) (hW : P.IsStrictTypeOne W) :
    ∃ x y : A,
      0 < W.ord ((jFun (q := q)) - algebraMap (AlgebraicClosure ℚ) _ (x : AlgebraicClosure ℚ)) ∧
      0 < W.ord ((jqFun (q := q)) - algebraMap (AlgebraicClosure ℚ) _ (y : AlgebraicClosure ℚ)) ∧
      P.redFst W = charLGeomPlaceOfPoint k (red x) ∧
      P.redSnd W = charLGeomPlaceOfPoint k (red y) ∧
      red y = red x ^ q ∧ red x ^ (q ^ 2) ≠ red x := by
  letI := Classical.decEq (RatFunc k)

  have hinf_fix := ModularCurve.frobOnPlacesGeomLevel_charLGeomPlaceEquiv_placeInfty k data hKr

  have hJα : heckeAlphaBar (AlgebraicClosure ℚ) 1 q (⟨coeffEmb (AlgebraicClosure ℚ) jq,
          coeffEmb_mem_laurentBaseChange (AlgebraicClosure ℚ)
            (modularFunctionField_le_full 1 (jq_mem 1))⟩ : modularFunctionFieldBar 1) = jFun (q := q) := Subtype.ext (coe_heckeAlphaBar 1 q _)
  have hJβ : heckeBetaBar (AlgebraicClosure ℚ) 1 q (⟨coeffEmb (AlgebraicClosure ℚ) jq,
          coeffEmb_mem_laurentBaseChange (AlgebraicClosure ℚ)
            (modularFunctionField_le_full 1 (jq_mem 1))⟩ : modularFunctionFieldBar 1) = jqFun (q := q) := by
    apply Subtype.ext
    rw [coe_heckeBetaBar]
    show qExpand (AlgebraicClosure ℚ) q (coeffEmb (AlgebraicClosure ℚ) jq) = coeffEmb (AlgebraicClosure ℚ) (qExpand ℚ (1 * q) jq)
    simp only [coeffEmb, ModularCurve.coeffMap_qExpand, one_mul]

  have hx : ∃ x : A, 0 < W.ord ((jFun (q := q))
      - algebraMap (AlgebraicClosure ℚ) ↥(modularFunctionFieldBar (1 * q)) (x : AlgebraicClosure ℚ)) := by
    by_contra hno
    push_neg at hno
    have h1 := P.redFst_eq_placeInfty_of_forall_ord_le_zero W hno
    exact hW.2 (by rw [h1, hinf_fix, hinf_fix])
  obtain ⟨x, hx⟩ := hx
  have hredFst : P.redFst W = charLGeomPlaceOfPoint k (red x) :=
    P.redFst_eq_charLGeomPlaceOfPoint_of_ord_pos W x (by rw [hJα]; exact hx)

  have hy : ∃ y : A, 0 < W.ord ((jqFun (q := q))
      - algebraMap (AlgebraicClosure ℚ) ↥(modularFunctionFieldBar (1 * q)) (y : AlgebraicClosure ℚ)) := by
    by_contra hno
    push_neg at hno
    have h2 : P.redSnd W = charLGeomPlaceEquiv k (AlgebraicCurve.RationalFunctionField.placeInfty k) := by
      refine P.sp_eq_placeInfty_of_forall_ord_le_zero _ fun b => ?_
      have h := hno b
      rw [← hJβ, ← (heckeBetaBar (AlgebraicClosure ℚ) 1 q).commutes (b : AlgebraicClosure ℚ), ← map_sub,
        Place.ord_restrictAlong _ hβ] at h
      have hepos : 0 < (Place.ramificationIndexAlong (heckeBetaBar (AlgebraicClosure ℚ) 1 q) W : ℤ) := by
        letI := algebraAlong (heckeBetaBar (AlgebraicClosure ℚ) 1 q)
        haveI := isScalarTower_along (heckeBetaBar (AlgebraicClosure ℚ) 1 q)
        haveI := isIntegral_along (heckeBetaBar (AlgebraicClosure ℚ) 1 q) hβ
        exact_mod_cast Place.ramificationIndex_pos (F := modularFunctionFieldBar 1) W
      by_contra hpos
      push_neg at hpos
      exact absurd h (not_le.mpr (mul_pos hepos hpos))
    have h3 : P.redFst W = charLGeomPlaceEquiv k (AlgebraicCurve.RationalFunctionField.placeInfty k) :=
      frobOnPlacesGeomLevel_injective k 1 data hKr (by rw [hinf_fix]; exact hW.1.trans h2)
    exact hW.2 (by rw [h3, hinf_fix, hinf_fix])
  obtain ⟨y, hy⟩ := hy
  have hredSnd : P.redSnd W = charLGeomPlaceOfPoint k (red y) :=
    P.redSnd_eq_charLGeomPlaceOfPoint_of_ord_pos W y (by rw [hJβ]; exact hy)

  have G5 : ∀ a : k, frobOnPlacesGeomLevel k 1 data hKr (charLGeomPlaceOfPoint k a)
      = charLGeomPlaceOfPoint k (a ^ q) := pinN_G5 (k := k) data hKr

  have hyx : red y = red x ^ q := by
    have h := hW.1
    rw [hredFst, hredSnd, G5] at h
    exact (charLGeomPlaceOfPoint_injective k h).symm
  have hfix : red x ^ (q ^ 2) ≠ red x := by
    intro he
    apply hW.2
    rw [hredFst, G5, G5, ← pow_mul, show q * q = q ^ 2 from (sq q).symm, he]
  exact ⟨x, y, hx, hy, hredFst, hredSnd, hyx, hfix⟩

end ModularCurve.PlaceSpecialization.LevelOneProlongationPair

namespace ModularCurve
p2m_export "ModularCurve" "CharPReduction.modularLocalized coeffMap coeffMap_coeff coeffMap_single coeffMap_coeffMap coeffMap_congr algebraMap_laurentSeries_eq_single coeffEmb coeffEmb_mem_laurentBaseChange jqModC jqNModC jqModC_rat modularFunctionFieldC jqModC_mem qExpand qExpand_coeff_mul qExpand_coeff_of_not_dvd qExpand_one_apply eisenstein4 dedekindEtaUnit constantCoeff_dedekindEtaUnit dedekindEtaUnitInv dedekindEtaUnit_mul_inv jNum constantCoeff_jNum jq ofPowerSeries_coeff_of_neg ModularPolynomialData jq_mem jqd_mem_full modularFunctionField_le_full deltaSeries deltaSeriesN deltaSeriesN_ne_zero modularUnitSeries NodeLocalized.mem_modularLocalizedAtPoint_of_mem_modularLocalized_of_isIntegral qExpand_jqModC_eq_pow frobeniusGeomLevel frobeniusGeomLevel_jq frobOnPlacesGeomLevel mem_frobOnPlacesGeomLevel_iff frobOnPlacesGeomLevel_injective KroneckerCongruence NodeLocalized.exists_sub_algebraMap_mem_nonunits_of_mem_modularLocalizedAtPoint PlaceSpecialization.LevelOneProlongationPair modularFunctionFieldBar PlaceSpecialization heckeAlphaBar coe_heckeAlphaBar heckeBetaBar coe_heckeBetaBar HeckeAlphaBarIntegral HeckeBetaBarIntegral ratFuncEquivCharLOneC charLGeomPlaceEquiv charLGeomPlaceOfPoint charLGeomPlaceOfPoint_injective transcendental_jqModC ssJSet frickeInvolutionBar cuspZeroBar_def isFrickeAutFull_frickeInvolutionFull cuspInftyBar jq_mem_full IsCusp coeffMap_ofPowerSeries coeffMap_jqModC modularFunctionFieldFullC jqModC_mem_full modularFunctionFieldC_le_full coeffMap_qExpand isIntegral_adjoin_jq_modularUnitSeries isIntegral_adjoin_jq_modularUnitSeries_inv modularUnitSeries_mem_modularFunctionFieldFull frobOnPlacesGeomLevel_charLGeomPlaceEquiv_placeInfty eq_charLGeomPlaceOfPoint_of_ord_pos finrank_adjoin_coeffEmb_modularUnitSeries_inv hasPrincipalDivisors_modularFunctionFieldBar_unconditional isCusp_iff_ord_neg eq_cuspInftyBar_or_eq_cuspZeroBar isCusp_cuspInftyBar isCusp_cuspZeroBar ord_cuspInftyBar_coeffEmb_modularUnitSeries ord_cuspZeroBar_coeffEmb_modularUnitSeries ord_coeffEmb_modularUnitSeries_of_not_isCusp ord_cuspInftyBar_coeffEmb_jq ord_cuspInftyBar_coeffEmb_qExpand frickeInvolutionBar_frickeInvolutionBar frickeInvolutionBar_coeffEmb_qExpand exists_isFrickeAutFull_of_neZero jWidth jWidth_eq_one_or map_intCast_pow_char_eq_qExpand delta_pow_mul_prod_jqModC_sub_pow_eq_one zero_mem_ssJSet_of_lt_five ssJSet_finite pow_q_sq_eq_self_of_mem_ssJSet restrictAlong_heckeAlphaBar_frickeInvolutionBar_smul restrictAlong_heckeBetaBar_frickeInvolutionBar_smul frickeInvolutionBar_coeffEmb_modularUnitSeries"
p2m_open "ModularCurve~coeffMap_injective"

end ModularCurve

namespace ModularCurve
p2m_export "ModularCurve" "CharPReduction.modularLocalized coeffMap coeffMap_coeff coeffMap_single coeffMap_coeffMap coeffMap_congr algebraMap_laurentSeries_eq_single coeffEmb coeffEmb_mem_laurentBaseChange jqModC jqNModC jqModC_rat modularFunctionFieldC jqModC_mem qExpand qExpand_coeff_mul qExpand_coeff_of_not_dvd qExpand_one_apply eisenstein4 dedekindEtaUnit constantCoeff_dedekindEtaUnit dedekindEtaUnitInv dedekindEtaUnit_mul_inv jNum constantCoeff_jNum jq ofPowerSeries_coeff_of_neg ModularPolynomialData jq_mem jqd_mem_full modularFunctionField_le_full deltaSeries deltaSeriesN deltaSeriesN_ne_zero modularUnitSeries NodeLocalized.mem_modularLocalizedAtPoint_of_mem_modularLocalized_of_isIntegral qExpand_jqModC_eq_pow frobeniusGeomLevel frobeniusGeomLevel_jq frobOnPlacesGeomLevel mem_frobOnPlacesGeomLevel_iff frobOnPlacesGeomLevel_injective KroneckerCongruence NodeLocalized.exists_sub_algebraMap_mem_nonunits_of_mem_modularLocalizedAtPoint PlaceSpecialization.LevelOneProlongationPair modularFunctionFieldBar PlaceSpecialization heckeAlphaBar coe_heckeAlphaBar heckeBetaBar coe_heckeBetaBar HeckeAlphaBarIntegral HeckeBetaBarIntegral ratFuncEquivCharLOneC charLGeomPlaceEquiv charLGeomPlaceOfPoint charLGeomPlaceOfPoint_injective transcendental_jqModC ssJSet frickeInvolutionBar cuspZeroBar_def isFrickeAutFull_frickeInvolutionFull cuspInftyBar jq_mem_full IsCusp coeffMap_ofPowerSeries coeffMap_jqModC modularFunctionFieldFullC jqModC_mem_full modularFunctionFieldC_le_full coeffMap_qExpand isIntegral_adjoin_jq_modularUnitSeries isIntegral_adjoin_jq_modularUnitSeries_inv modularUnitSeries_mem_modularFunctionFieldFull frobOnPlacesGeomLevel_charLGeomPlaceEquiv_placeInfty eq_charLGeomPlaceOfPoint_of_ord_pos finrank_adjoin_coeffEmb_modularUnitSeries_inv hasPrincipalDivisors_modularFunctionFieldBar_unconditional isCusp_iff_ord_neg eq_cuspInftyBar_or_eq_cuspZeroBar isCusp_cuspInftyBar isCusp_cuspZeroBar ord_cuspInftyBar_coeffEmb_modularUnitSeries ord_cuspZeroBar_coeffEmb_modularUnitSeries ord_coeffEmb_modularUnitSeries_of_not_isCusp ord_cuspInftyBar_coeffEmb_jq ord_cuspInftyBar_coeffEmb_qExpand frickeInvolutionBar_frickeInvolutionBar frickeInvolutionBar_coeffEmb_qExpand exists_isFrickeAutFull_of_neZero jWidth jWidth_eq_one_or map_intCast_pow_char_eq_qExpand delta_pow_mul_prod_jqModC_sub_pow_eq_one zero_mem_ssJSet_of_lt_five ssJSet_finite pow_q_sq_eq_self_of_mem_ssJSet restrictAlong_heckeAlphaBar_frickeInvolutionBar_smul restrictAlong_heckeBetaBar_frickeInvolutionBar_smul frickeInvolutionBar_coeffEmb_modularUnitSeries"
namespace PlaceSpecialization
p2m_export "ModularCurve.PlaceSpecialization" "LevelOneProlongationPair jFun jqFun redFst redSnd IsStrictTypeOne IsStrictTypeTwo sp d0_jN d4 redFst_eq_charLGeomPlaceOfPoint_of_ord_pos redSnd_eq_charLGeomPlaceOfPoint_of_ord_pos redFst_eq_placeInfty_of_forall_ord_le_zero sp_eq_placeInfty_of_forall_ord_le_zero sp_eq_charLGeomPlaceOfPoint_of_ord_pos red_surjective"
namespace LevelOneProlongationPair
p2m_export "ModularCurve.PlaceSpecialization.LevelOneProlongationPair" "residue₁ residue₁_apply residue₁_coeffMap redBar ι_coe ι R₁ redBar_residue mem_integersFst_iff_coe_mem_modularLocalized residue_coeffEmb_modularUnitSeries_ne_zero"
p2m_open "ModularCurve.PlaceSpecialization.LevelOneProlongationPair ModularCurve.PlaceSpecialization ModularCurve~coeffMap_injective"

open Polynomial

variable {q : ℕ} [Fact q.Prime] {A : ValuationSubring (AlgebraicClosure ℚ)}
  {k : Type*} [Field k] [CharP k q] {red : A →+* k}
  {data : ModularPolynomialData q} {hKr : KroneckerCongruence q data}
  {hα : HeckeAlphaBarIntegral (AlgebraicClosure ℚ) 1 q}
  {hβ : HeckeBetaBarIntegral (AlgebraicClosure ℚ) 1 q}
  {P : PlaceSpecialization A q 1 data hKr k red hα hβ} (R : LevelOneProlongationPair P)

private noncomputable def _root_.ModularCurve.PlaceSpecialization.LevelOneProlongationPair.n1N_constHom : A →+* R.R₁.integers :=
  RingHom.codRestrict ((algebraMap (AlgebraicClosure ℚ) ↥(modularFunctionFieldBar (1 * q))).comp A.subtype)
    R.R₁.integers (fun a => (R.R₁.algebraMap_mem_iff (a : AlgebraicClosure ℚ)).mpr a.2)

p2m_export "ModularCurve.PlaceSpecialization.LevelOneProlongationPair" "n1N_constHom"
end ModularCurve.PlaceSpecialization.LevelOneProlongationPair

namespace ModularCurve
p2m_export "ModularCurve" "CharPReduction.modularLocalized coeffMap coeffMap_coeff coeffMap_single coeffMap_coeffMap coeffMap_congr algebraMap_laurentSeries_eq_single coeffEmb coeffEmb_mem_laurentBaseChange jqModC jqNModC jqModC_rat modularFunctionFieldC jqModC_mem qExpand qExpand_coeff_mul qExpand_coeff_of_not_dvd qExpand_one_apply eisenstein4 dedekindEtaUnit constantCoeff_dedekindEtaUnit dedekindEtaUnitInv dedekindEtaUnit_mul_inv jNum constantCoeff_jNum jq ofPowerSeries_coeff_of_neg ModularPolynomialData jq_mem jqd_mem_full modularFunctionField_le_full deltaSeries deltaSeriesN deltaSeriesN_ne_zero modularUnitSeries NodeLocalized.mem_modularLocalizedAtPoint_of_mem_modularLocalized_of_isIntegral qExpand_jqModC_eq_pow frobeniusGeomLevel frobeniusGeomLevel_jq frobOnPlacesGeomLevel mem_frobOnPlacesGeomLevel_iff frobOnPlacesGeomLevel_injective KroneckerCongruence NodeLocalized.exists_sub_algebraMap_mem_nonunits_of_mem_modularLocalizedAtPoint PlaceSpecialization.LevelOneProlongationPair modularFunctionFieldBar PlaceSpecialization heckeAlphaBar coe_heckeAlphaBar heckeBetaBar coe_heckeBetaBar HeckeAlphaBarIntegral HeckeBetaBarIntegral ratFuncEquivCharLOneC charLGeomPlaceEquiv charLGeomPlaceOfPoint charLGeomPlaceOfPoint_injective transcendental_jqModC ssJSet frickeInvolutionBar cuspZeroBar_def isFrickeAutFull_frickeInvolutionFull cuspInftyBar jq_mem_full IsCusp coeffMap_ofPowerSeries coeffMap_jqModC modularFunctionFieldFullC jqModC_mem_full modularFunctionFieldC_le_full coeffMap_qExpand isIntegral_adjoin_jq_modularUnitSeries isIntegral_adjoin_jq_modularUnitSeries_inv modularUnitSeries_mem_modularFunctionFieldFull frobOnPlacesGeomLevel_charLGeomPlaceEquiv_placeInfty eq_charLGeomPlaceOfPoint_of_ord_pos finrank_adjoin_coeffEmb_modularUnitSeries_inv hasPrincipalDivisors_modularFunctionFieldBar_unconditional isCusp_iff_ord_neg eq_cuspInftyBar_or_eq_cuspZeroBar isCusp_cuspInftyBar isCusp_cuspZeroBar ord_cuspInftyBar_coeffEmb_modularUnitSeries ord_cuspZeroBar_coeffEmb_modularUnitSeries ord_coeffEmb_modularUnitSeries_of_not_isCusp ord_cuspInftyBar_coeffEmb_jq ord_cuspInftyBar_coeffEmb_qExpand frickeInvolutionBar_frickeInvolutionBar frickeInvolutionBar_coeffEmb_qExpand exists_isFrickeAutFull_of_neZero jWidth jWidth_eq_one_or map_intCast_pow_char_eq_qExpand delta_pow_mul_prod_jqModC_sub_pow_eq_one zero_mem_ssJSet_of_lt_five ssJSet_finite pow_q_sq_eq_self_of_mem_ssJSet restrictAlong_heckeAlphaBar_frickeInvolutionBar_smul restrictAlong_heckeBetaBar_frickeInvolutionBar_smul frickeInvolutionBar_coeffEmb_modularUnitSeries"
namespace PlaceSpecialization
p2m_export "ModularCurve.PlaceSpecialization" "LevelOneProlongationPair jFun jqFun redFst redSnd IsStrictTypeOne IsStrictTypeTwo sp d0_jN d4 redFst_eq_charLGeomPlaceOfPoint_of_ord_pos redSnd_eq_charLGeomPlaceOfPoint_of_ord_pos redFst_eq_placeInfty_of_forall_ord_le_zero sp_eq_placeInfty_of_forall_ord_le_zero sp_eq_charLGeomPlaceOfPoint_of_ord_pos red_surjective"
namespace LevelOneProlongationPair
p2m_export "ModularCurve.PlaceSpecialization.LevelOneProlongationPair" "residue₁ residue₁_apply residue₁_coeffMap redBar ι_coe ι R₁ redBar_residue mem_integersFst_iff_coe_mem_modularLocalized residue_coeffEmb_modularUnitSeries_ne_zero"
p2m_open "ModularCurve.PlaceSpecialization.LevelOneProlongationPair ModularCurve.PlaceSpecialization ModularCurve~coeffMap_injective"

variable {q : ℕ} [Fact q.Prime] {A : ValuationSubring (AlgebraicClosure ℚ)}
  {k : Type*} [Field k] [CharP k q] {red : A →+* k}
  {data : ModularPolynomialData q} {hKr : KroneckerCongruence q data}
  {hα : HeckeAlphaBarIntegral (AlgebraicClosure ℚ) 1 q}
  {hβ : HeckeBetaBarIntegral (AlgebraicClosure ℚ) 1 q}
  {P : PlaceSpecialization A q 1 data hKr k red hα hβ} (R : LevelOneProlongationPair P)

end ModularCurve.PlaceSpecialization.LevelOneProlongationPair

namespace ModularCurve
p2m_export "ModularCurve" "CharPReduction.modularLocalized coeffMap coeffMap_coeff coeffMap_single coeffMap_coeffMap coeffMap_congr algebraMap_laurentSeries_eq_single coeffEmb coeffEmb_mem_laurentBaseChange jqModC jqNModC jqModC_rat modularFunctionFieldC jqModC_mem qExpand qExpand_coeff_mul qExpand_coeff_of_not_dvd qExpand_one_apply eisenstein4 dedekindEtaUnit constantCoeff_dedekindEtaUnit dedekindEtaUnitInv dedekindEtaUnit_mul_inv jNum constantCoeff_jNum jq ofPowerSeries_coeff_of_neg ModularPolynomialData jq_mem jqd_mem_full modularFunctionField_le_full deltaSeries deltaSeriesN deltaSeriesN_ne_zero modularUnitSeries NodeLocalized.mem_modularLocalizedAtPoint_of_mem_modularLocalized_of_isIntegral qExpand_jqModC_eq_pow frobeniusGeomLevel frobeniusGeomLevel_jq frobOnPlacesGeomLevel mem_frobOnPlacesGeomLevel_iff frobOnPlacesGeomLevel_injective KroneckerCongruence NodeLocalized.exists_sub_algebraMap_mem_nonunits_of_mem_modularLocalizedAtPoint PlaceSpecialization.LevelOneProlongationPair modularFunctionFieldBar PlaceSpecialization heckeAlphaBar coe_heckeAlphaBar heckeBetaBar coe_heckeBetaBar HeckeAlphaBarIntegral HeckeBetaBarIntegral ratFuncEquivCharLOneC charLGeomPlaceEquiv charLGeomPlaceOfPoint charLGeomPlaceOfPoint_injective transcendental_jqModC ssJSet frickeInvolutionBar cuspZeroBar_def isFrickeAutFull_frickeInvolutionFull cuspInftyBar jq_mem_full IsCusp coeffMap_ofPowerSeries coeffMap_jqModC modularFunctionFieldFullC jqModC_mem_full modularFunctionFieldC_le_full coeffMap_qExpand isIntegral_adjoin_jq_modularUnitSeries isIntegral_adjoin_jq_modularUnitSeries_inv modularUnitSeries_mem_modularFunctionFieldFull frobOnPlacesGeomLevel_charLGeomPlaceEquiv_placeInfty eq_charLGeomPlaceOfPoint_of_ord_pos finrank_adjoin_coeffEmb_modularUnitSeries_inv hasPrincipalDivisors_modularFunctionFieldBar_unconditional isCusp_iff_ord_neg eq_cuspInftyBar_or_eq_cuspZeroBar isCusp_cuspInftyBar isCusp_cuspZeroBar ord_cuspInftyBar_coeffEmb_modularUnitSeries ord_cuspZeroBar_coeffEmb_modularUnitSeries ord_coeffEmb_modularUnitSeries_of_not_isCusp ord_cuspInftyBar_coeffEmb_jq ord_cuspInftyBar_coeffEmb_qExpand frickeInvolutionBar_frickeInvolutionBar frickeInvolutionBar_coeffEmb_qExpand exists_isFrickeAutFull_of_neZero jWidth jWidth_eq_one_or map_intCast_pow_char_eq_qExpand delta_pow_mul_prod_jqModC_sub_pow_eq_one zero_mem_ssJSet_of_lt_five ssJSet_finite pow_q_sq_eq_self_of_mem_ssJSet restrictAlong_heckeAlphaBar_frickeInvolutionBar_smul restrictAlong_heckeBetaBar_frickeInvolutionBar_smul frickeInvolutionBar_coeffEmb_modularUnitSeries"
p2m_open "ModularCurve~coeffMap_injective"

namespace PlaceSpecialization
p2m_export "ModularCurve.PlaceSpecialization" "LevelOneProlongationPair jFun jqFun redFst redSnd IsStrictTypeOne IsStrictTypeTwo sp d0_jN d4 redFst_eq_charLGeomPlaceOfPoint_of_ord_pos redSnd_eq_charLGeomPlaceOfPoint_of_ord_pos redFst_eq_placeInfty_of_forall_ord_le_zero sp_eq_placeInfty_of_forall_ord_le_zero sp_eq_charLGeomPlaceOfPoint_of_ord_pos red_surjective"
p2m_open "ModularCurve.PlaceSpecialization"

variable {q : ℕ} [Fact q.Prime] {A : ValuationSubring (AlgebraicClosure ℚ)}
  {k : Type*} [Field k] [CharP k q] {red : A →+* k}
  {data : ModularPolynomialData q} {hKr : KroneckerCongruence q data}
  {hα : HeckeAlphaBarIntegral (AlgebraicClosure ℚ) 1 q}
  {hβ : HeckeBetaBarIntegral (AlgebraicClosure ℚ) 1 q}
  (P : PlaceSpecialization A q 1 data hKr k red hα hβ)

theorem n1N_redFst_frickeInvolutionBar_smul
    (W : Place (AlgebraicClosure ℚ) (modularFunctionFieldBar (1 * q))) :
    P.redFst (frickeInvolutionBar (1 * q) • W) = P.redSnd W := by
  show P.sp _ = P.sp _
  rw [restrictAlong_heckeAlphaBar_frickeInvolutionBar_smul q hα hβ]

theorem n1N_redSnd_frickeInvolutionBar_smul
    (W : Place (AlgebraicClosure ℚ) (modularFunctionFieldBar (1 * q))) :
    P.redSnd (frickeInvolutionBar (1 * q) • W) = P.redFst W := by
  show P.sp _ = P.sp _
  rw [restrictAlong_heckeBetaBar_frickeInvolutionBar_smul q hα hβ]

private theorem _root_.ModularCurve.PlaceSpecialization.n1N_isStrictTypeOne_frickeInvolutionBar_smul_iff
    (W : Place (AlgebraicClosure ℚ) (modularFunctionFieldBar (1 * q))) :
    P.IsStrictTypeOne (frickeInvolutionBar (1 * q) • W) ↔ P.IsStrictTypeTwo W := by
  rw [IsStrictTypeOne, IsStrictTypeTwo, n1N_redFst_frickeInvolutionBar_smul, n1N_redSnd_frickeInvolutionBar_smul]
  exact and_congr eq_comm Iff.rfl

p2m_export "ModularCurve.PlaceSpecialization" "n1N_isStrictTypeOne_frickeInvolutionBar_smul_iff"
end PlaceSpecialization

end ModularCurve

namespace ModularCurve
p2m_export "ModularCurve" "CharPReduction.modularLocalized coeffMap coeffMap_coeff coeffMap_single coeffMap_coeffMap coeffMap_congr algebraMap_laurentSeries_eq_single coeffEmb coeffEmb_mem_laurentBaseChange jqModC jqNModC jqModC_rat modularFunctionFieldC jqModC_mem qExpand qExpand_coeff_mul qExpand_coeff_of_not_dvd qExpand_one_apply eisenstein4 dedekindEtaUnit constantCoeff_dedekindEtaUnit dedekindEtaUnitInv dedekindEtaUnit_mul_inv jNum constantCoeff_jNum jq ofPowerSeries_coeff_of_neg ModularPolynomialData jq_mem jqd_mem_full modularFunctionField_le_full deltaSeries deltaSeriesN deltaSeriesN_ne_zero modularUnitSeries NodeLocalized.mem_modularLocalizedAtPoint_of_mem_modularLocalized_of_isIntegral qExpand_jqModC_eq_pow frobeniusGeomLevel frobeniusGeomLevel_jq frobOnPlacesGeomLevel mem_frobOnPlacesGeomLevel_iff frobOnPlacesGeomLevel_injective KroneckerCongruence NodeLocalized.exists_sub_algebraMap_mem_nonunits_of_mem_modularLocalizedAtPoint PlaceSpecialization.LevelOneProlongationPair modularFunctionFieldBar PlaceSpecialization heckeAlphaBar coe_heckeAlphaBar heckeBetaBar coe_heckeBetaBar HeckeAlphaBarIntegral HeckeBetaBarIntegral ratFuncEquivCharLOneC charLGeomPlaceEquiv charLGeomPlaceOfPoint charLGeomPlaceOfPoint_injective transcendental_jqModC ssJSet frickeInvolutionBar cuspZeroBar_def isFrickeAutFull_frickeInvolutionFull cuspInftyBar jq_mem_full IsCusp coeffMap_ofPowerSeries coeffMap_jqModC modularFunctionFieldFullC jqModC_mem_full modularFunctionFieldC_le_full coeffMap_qExpand isIntegral_adjoin_jq_modularUnitSeries isIntegral_adjoin_jq_modularUnitSeries_inv modularUnitSeries_mem_modularFunctionFieldFull frobOnPlacesGeomLevel_charLGeomPlaceEquiv_placeInfty eq_charLGeomPlaceOfPoint_of_ord_pos finrank_adjoin_coeffEmb_modularUnitSeries_inv hasPrincipalDivisors_modularFunctionFieldBar_unconditional isCusp_iff_ord_neg eq_cuspInftyBar_or_eq_cuspZeroBar isCusp_cuspInftyBar isCusp_cuspZeroBar ord_cuspInftyBar_coeffEmb_modularUnitSeries ord_cuspZeroBar_coeffEmb_modularUnitSeries ord_coeffEmb_modularUnitSeries_of_not_isCusp ord_cuspInftyBar_coeffEmb_jq ord_cuspInftyBar_coeffEmb_qExpand frickeInvolutionBar_frickeInvolutionBar frickeInvolutionBar_coeffEmb_qExpand exists_isFrickeAutFull_of_neZero jWidth jWidth_eq_one_or map_intCast_pow_char_eq_qExpand delta_pow_mul_prod_jqModC_sub_pow_eq_one zero_mem_ssJSet_of_lt_five ssJSet_finite pow_q_sq_eq_self_of_mem_ssJSet restrictAlong_heckeAlphaBar_frickeInvolutionBar_smul restrictAlong_heckeBetaBar_frickeInvolutionBar_smul frickeInvolutionBar_coeffEmb_modularUnitSeries"
namespace PlaceSpecialization
p2m_export "ModularCurve.PlaceSpecialization" "LevelOneProlongationPair jFun jqFun redFst redSnd IsStrictTypeOne IsStrictTypeTwo sp d0_jN d4 redFst_eq_charLGeomPlaceOfPoint_of_ord_pos redSnd_eq_charLGeomPlaceOfPoint_of_ord_pos redFst_eq_placeInfty_of_forall_ord_le_zero sp_eq_placeInfty_of_forall_ord_le_zero sp_eq_charLGeomPlaceOfPoint_of_ord_pos red_surjective"
namespace LevelOneProlongationPair
p2m_export "ModularCurve.PlaceSpecialization.LevelOneProlongationPair" "residue₁ residue₁_apply residue₁_coeffMap redBar ι_coe ι R₁ redBar_residue mem_integersFst_iff_coe_mem_modularLocalized residue_coeffEmb_modularUnitSeries_ne_zero"
p2m_open "ModularCurve.PlaceSpecialization.LevelOneProlongationPair ModularCurve.PlaceSpecialization ModularCurve~coeffMap_injective"

open Polynomial

variable {q : ℕ} [Fact q.Prime] {A : ValuationSubring (AlgebraicClosure ℚ)}
  {k : Type*} [Field k] [CharP k q] {red : A →+* k}
  {data : ModularPolynomialData q} {hKr : KroneckerCongruence q data}
  {hα : HeckeAlphaBarIntegral (AlgebraicClosure ℚ) 1 q}
  {hβ : HeckeBetaBarIntegral (AlgebraicClosure ℚ) 1 q}
  {P : PlaceSpecialization A q 1 data hKr k red hα hβ} (R : LevelOneProlongationPair P)

theorem n1N_uInv_mem (hu : (uFun (q := q)) ∈ R.R₁.integers) (hu0 : R.R₁.residue ⟨uFun, hu⟩ ≠ 0) :
    ((uFun (q := q))⁻¹ : ↥(modularFunctionFieldBar (1 * q))) ∈ R.R₁.integers := by
  obtain ⟨b, hb⟩ := (R.R₁.isUnit_of_residue_ne_zero hu0).exists_right_inv
  have hb' : (uFun (q := q) : ↥(modularFunctionFieldBar (1 * q))) * (b : ↥(modularFunctionFieldBar (1 * q))) = 1 := by
    have := congrArg Subtype.val hb
    exact this
  rw [← eq_inv_of_mul_eq_one_right hb']
  exact b.2

end ModularCurve.PlaceSpecialization.LevelOneProlongationPair

namespace ModularCurve
p2m_export "ModularCurve" "CharPReduction.modularLocalized coeffMap coeffMap_coeff coeffMap_single coeffMap_coeffMap coeffMap_congr algebraMap_laurentSeries_eq_single coeffEmb coeffEmb_mem_laurentBaseChange jqModC jqNModC jqModC_rat modularFunctionFieldC jqModC_mem qExpand qExpand_coeff_mul qExpand_coeff_of_not_dvd qExpand_one_apply eisenstein4 dedekindEtaUnit constantCoeff_dedekindEtaUnit dedekindEtaUnitInv dedekindEtaUnit_mul_inv jNum constantCoeff_jNum jq ofPowerSeries_coeff_of_neg ModularPolynomialData jq_mem jqd_mem_full modularFunctionField_le_full deltaSeries deltaSeriesN deltaSeriesN_ne_zero modularUnitSeries NodeLocalized.mem_modularLocalizedAtPoint_of_mem_modularLocalized_of_isIntegral qExpand_jqModC_eq_pow frobeniusGeomLevel frobeniusGeomLevel_jq frobOnPlacesGeomLevel mem_frobOnPlacesGeomLevel_iff frobOnPlacesGeomLevel_injective KroneckerCongruence NodeLocalized.exists_sub_algebraMap_mem_nonunits_of_mem_modularLocalizedAtPoint PlaceSpecialization.LevelOneProlongationPair modularFunctionFieldBar PlaceSpecialization heckeAlphaBar coe_heckeAlphaBar heckeBetaBar coe_heckeBetaBar HeckeAlphaBarIntegral HeckeBetaBarIntegral ratFuncEquivCharLOneC charLGeomPlaceEquiv charLGeomPlaceOfPoint charLGeomPlaceOfPoint_injective transcendental_jqModC ssJSet frickeInvolutionBar cuspZeroBar_def isFrickeAutFull_frickeInvolutionFull cuspInftyBar jq_mem_full IsCusp coeffMap_ofPowerSeries coeffMap_jqModC modularFunctionFieldFullC jqModC_mem_full modularFunctionFieldC_le_full coeffMap_qExpand isIntegral_adjoin_jq_modularUnitSeries isIntegral_adjoin_jq_modularUnitSeries_inv modularUnitSeries_mem_modularFunctionFieldFull frobOnPlacesGeomLevel_charLGeomPlaceEquiv_placeInfty eq_charLGeomPlaceOfPoint_of_ord_pos finrank_adjoin_coeffEmb_modularUnitSeries_inv hasPrincipalDivisors_modularFunctionFieldBar_unconditional isCusp_iff_ord_neg eq_cuspInftyBar_or_eq_cuspZeroBar isCusp_cuspInftyBar isCusp_cuspZeroBar ord_cuspInftyBar_coeffEmb_modularUnitSeries ord_cuspZeroBar_coeffEmb_modularUnitSeries ord_coeffEmb_modularUnitSeries_of_not_isCusp ord_cuspInftyBar_coeffEmb_jq ord_cuspInftyBar_coeffEmb_qExpand frickeInvolutionBar_frickeInvolutionBar frickeInvolutionBar_coeffEmb_qExpand exists_isFrickeAutFull_of_neZero jWidth jWidth_eq_one_or map_intCast_pow_char_eq_qExpand delta_pow_mul_prod_jqModC_sub_pow_eq_one zero_mem_ssJSet_of_lt_five ssJSet_finite pow_q_sq_eq_self_of_mem_ssJSet restrictAlong_heckeAlphaBar_frickeInvolutionBar_smul restrictAlong_heckeBetaBar_frickeInvolutionBar_smul frickeInvolutionBar_coeffEmb_modularUnitSeries"
p2m_open "ModularCurve~coeffMap_injective"
namespace ValA

theorem isIntegral_adjoin_jqModC_coeffEmb (K : Type*) [Field K] [Algebra ℚ K]
    (x : LaurentSeries ℚ) (hx : IsIntegral ↥(Algebra.adjoin ℚ {jq}) x) :
    IsIntegral ↥(Algebra.adjoin K {jqModC K}) (coeffEmb K x) := by

  have hfj : coeffEmb K jq = jqModC K := by
    rw [← jqModC_rat, coeffEmb, coeffMap_jqModC]
  have hfc : ∀ c : ℚ, coeffEmb K (algebraMap ℚ (LaurentSeries ℚ) c) = algebraMap K (LaurentSeries K) (algebraMap ℚ K c) := by
    intro c
    rw [algebraMap_laurentSeries_eq_single, algebraMap_laurentSeries_eq_single, coeffEmb, coeffMap_single]

  have hmem : ∀ r : ↥(Algebra.adjoin ℚ {jq}), coeffEmb K (r : LaurentSeries ℚ) ∈ Algebra.adjoin K {jqModC K} := by
    intro r
    refine Algebra.adjoin_induction (p := fun y _ => coeffEmb K y ∈ Algebra.adjoin K {jqModC K}) ?_ ?_ ?_ ?_ r.2
    · intro y hy
      rw [Set.mem_singleton_iff.mp hy, hfj]
      exact Algebra.subset_adjoin (Set.mem_singleton _)
    · intro c
      rw [hfc]
      exact Subalgebra.algebraMap_mem _ _
    · intro y z _ _ hy hz
      rw [map_add]; exact add_mem hy hz
    · intro y z _ _ hy hz
      rw [map_mul]; exact mul_mem hy hz
  let φ : ↥(Algebra.adjoin ℚ {jq}) →+* ↥(Algebra.adjoin K {jqModC K}) :=
    ((coeffEmb K).comp (Algebra.adjoin ℚ {jq}).val.toRingHom).codRestrict (Algebra.adjoin K {jqModC K}).toSubring hmem
  refine IsIntegral.map_of_comp_eq φ (coeffEmb K) ?_ hx
  ext r
  rfl

theorem isIntegral_adjoin_jqModC_coeffEmb_modularUnitSeries (K : Type*) [Field K] [Algebra ℚ K]
    (ℓ : ℕ) [Fact ℓ.Prime] :
    IsIntegral ↥(Algebra.adjoin K {jqModC K}) (coeffEmb K (modularUnitSeries ℓ)) :=
  isIntegral_adjoin_jqModC_coeffEmb K _ (ModularCurve.isIntegral_adjoin_jq_modularUnitSeries ℓ)

theorem isIntegral_adjoin_jqModC_coeffEmb_modularUnitSeries_inv (K : Type*) [Field K] [Algebra ℚ K]
    (ℓ : ℕ) [Fact ℓ.Prime] :
    IsIntegral ↥(Algebra.adjoin K {jqModC K}) (coeffEmb K (modularUnitSeries ℓ))⁻¹ := by
  rw [← map_inv₀]
  exact isIntegral_adjoin_jqModC_coeffEmb K _ (ModularCurve.isIntegral_adjoin_jq_modularUnitSeries_inv ℓ)

end ValA
end ModularCurve

namespace ModularCurve
p2m_export "ModularCurve" "CharPReduction.modularLocalized coeffMap coeffMap_coeff coeffMap_single coeffMap_coeffMap coeffMap_congr algebraMap_laurentSeries_eq_single coeffEmb coeffEmb_mem_laurentBaseChange jqModC jqNModC jqModC_rat modularFunctionFieldC jqModC_mem qExpand qExpand_coeff_mul qExpand_coeff_of_not_dvd qExpand_one_apply eisenstein4 dedekindEtaUnit constantCoeff_dedekindEtaUnit dedekindEtaUnitInv dedekindEtaUnit_mul_inv jNum constantCoeff_jNum jq ofPowerSeries_coeff_of_neg ModularPolynomialData jq_mem jqd_mem_full modularFunctionField_le_full deltaSeries deltaSeriesN deltaSeriesN_ne_zero modularUnitSeries NodeLocalized.mem_modularLocalizedAtPoint_of_mem_modularLocalized_of_isIntegral qExpand_jqModC_eq_pow frobeniusGeomLevel frobeniusGeomLevel_jq frobOnPlacesGeomLevel mem_frobOnPlacesGeomLevel_iff frobOnPlacesGeomLevel_injective KroneckerCongruence NodeLocalized.exists_sub_algebraMap_mem_nonunits_of_mem_modularLocalizedAtPoint PlaceSpecialization.LevelOneProlongationPair modularFunctionFieldBar PlaceSpecialization heckeAlphaBar coe_heckeAlphaBar heckeBetaBar coe_heckeBetaBar HeckeAlphaBarIntegral HeckeBetaBarIntegral ratFuncEquivCharLOneC charLGeomPlaceEquiv charLGeomPlaceOfPoint charLGeomPlaceOfPoint_injective transcendental_jqModC ssJSet frickeInvolutionBar cuspZeroBar_def isFrickeAutFull_frickeInvolutionFull cuspInftyBar jq_mem_full IsCusp coeffMap_ofPowerSeries coeffMap_jqModC modularFunctionFieldFullC jqModC_mem_full modularFunctionFieldC_le_full coeffMap_qExpand isIntegral_adjoin_jq_modularUnitSeries isIntegral_adjoin_jq_modularUnitSeries_inv modularUnitSeries_mem_modularFunctionFieldFull frobOnPlacesGeomLevel_charLGeomPlaceEquiv_placeInfty eq_charLGeomPlaceOfPoint_of_ord_pos finrank_adjoin_coeffEmb_modularUnitSeries_inv hasPrincipalDivisors_modularFunctionFieldBar_unconditional isCusp_iff_ord_neg eq_cuspInftyBar_or_eq_cuspZeroBar isCusp_cuspInftyBar isCusp_cuspZeroBar ord_cuspInftyBar_coeffEmb_modularUnitSeries ord_cuspZeroBar_coeffEmb_modularUnitSeries ord_coeffEmb_modularUnitSeries_of_not_isCusp ord_cuspInftyBar_coeffEmb_jq ord_cuspInftyBar_coeffEmb_qExpand frickeInvolutionBar_frickeInvolutionBar frickeInvolutionBar_coeffEmb_qExpand exists_isFrickeAutFull_of_neZero jWidth jWidth_eq_one_or map_intCast_pow_char_eq_qExpand delta_pow_mul_prod_jqModC_sub_pow_eq_one zero_mem_ssJSet_of_lt_five ssJSet_finite pow_q_sq_eq_self_of_mem_ssJSet restrictAlong_heckeAlphaBar_frickeInvolutionBar_smul restrictAlong_heckeBetaBar_frickeInvolutionBar_smul frickeInvolutionBar_coeffEmb_modularUnitSeries"
namespace ValA
p2m_open "ModularCurve~coeffMap_injective"

theorem red_eq_zero_of_mem_maximalIdeal {A : ValuationSubring (AlgebraicClosure ℚ)} {k : Type*} [Field k]
    (red : A →+* k) (q : ℕ) [Fact q.Prime] [CharP k q] (τ : A) (hτ : τ ∈ IsLocalRing.maximalIdeal A) : red τ = 0 := by
  have hq : ((q : ℕ) : AlgebraicClosure ℚ) ∈ A := natCast_mem A q
  have hA : A.LiesOverPrime q := by
    rw [ValuationSubring.LiesOverPrime, ValuationSubring.mem_nonunits_iff]
    have hnu : ¬ IsUnit (⟨(q : AlgebraicClosure ℚ), hq⟩ : A) := by
      intro hu
      have h1 := hu.map red
      have h0 : red ⟨(q : AlgebraicClosure ℚ), hq⟩ = 0 := by
        have : (⟨(q : AlgebraicClosure ℚ), hq⟩ : A) = (q : A) := Subtype.ext (by push_cast; rfl)
        rw [this, map_natCast, CharP.cast_eq_zero]
      rw [h0] at h1
      exact not_isUnit_zero h1
    exact (ValuationSubring.valuation_lt_one_iff A ⟨(q : AlgebraicClosure ℚ), hq⟩).mp
      ((IsLocalRing.mem_maximalIdeal _).mpr hnu)
  exact ValuationSubring.map_eq_zero_of_valuation_lt_one_of_charP A q hA red τ
    ((ValuationSubring.valuation_lt_one_iff A τ).mp hτ)

theorem red_eq_zero_iff {A : ValuationSubring (AlgebraicClosure ℚ)} {k : Type*} [Field k]
    (red : A →+* k) (q : ℕ) [Fact q.Prime] [CharP k q] (τ : A) : red τ = 0 ↔ τ ∈ IsLocalRing.maximalIdeal A := by
  constructor
  · intro h
    rw [IsLocalRing.mem_maximalIdeal, mem_nonunits_iff]
    intro hu
    have := hu.map red
    rw [h] at this
    exact not_isUnit_zero this
  · exact red_eq_zero_of_mem_maximalIdeal red q τ

end ModularCurve.ValA

p2m_open "ModularCurve~coeffMap_injective" in open _root_.P2MW.S_ModularCurve_PlaceSpecialization_LevelOneProlongationPair_exists_red_ne_zero_and_coeffEmb_modularUnitSeries_inv_sub_algebraMap_mem_nonunits_of_isStrictTypeOne.ModularCurve _root_.ModularCurve.PlaceSpecialization _root_.P2MW.S_ModularCurve_PlaceSpecialization_LevelOneProlongationPair_exists_red_ne_zero_and_coeffEmb_modularUnitSeries_inv_sub_algebraMap_mem_nonunits_of_isStrictTypeOne.ModularCurve.PlaceSpecialization _root_.ModularCurve.PlaceSpecialization.LevelOneProlongationPair _root_.P2MW.S_ModularCurve_PlaceSpecialization_LevelOneProlongationPair_exists_red_ne_zero_and_coeffEmb_modularUnitSeries_inv_sub_algebraMap_mem_nonunits_of_isStrictTypeOne.ModularCurve.PlaceSpecialization.LevelOneProlongationPair AlgebraicCurve IsLocalRing Polynomial in

set_option maxHeartbeats 16000000 in

theorem solution
    {q : ℕ} [Fact q.Prime] {A : ValuationSubring (AlgebraicClosure ℚ)}
    {k : Type*} [Field k] [CharP k q] {red : A →+* k}
    {data : ModularPolynomialData q} {hKr : KroneckerCongruence q data}
    {hα : HeckeAlphaBarIntegral (AlgebraicClosure ℚ) 1 q} {hβ : HeckeBetaBarIntegral (AlgebraicClosure ℚ) 1 q}
    {P : PlaceSpecialization A q 1 data hKr k red hα hβ} (R : P.LevelOneProlongationPair)
    (hu : (⟨coeffEmb (AlgebraicClosure ℚ) (modularUnitSeries (1 * q)),
        coeffEmb_mem_laurentBaseChange (AlgebraicClosure ℚ) (modularUnitSeries_mem_modularFunctionFieldFull (1 * q))⟩ :
        ↥(modularFunctionFieldBar (1 * q))) ∈ R.R₁.integers)
    (W : Place (AlgebraicClosure ℚ) ↥(modularFunctionFieldBar (1 * q))) (hW : P.IsStrictTypeOne W)
    (hū : (P.redFst W).ord (R.residue₁ ⟨_, hu⟩) = 0) :
    ∃ a : A, red a ≠ 0 ∧
      ((⟨coeffEmb (AlgebraicClosure ℚ) (modularUnitSeries (1 * q)),
        coeffEmb_mem_laurentBaseChange (AlgebraicClosure ℚ) (modularUnitSeries_mem_modularFunctionFieldFull (1 * q))⟩ :
        ↥(modularFunctionFieldBar (1 * q)))⁻¹
        - algebraMap (AlgebraicClosure ℚ) ↥(modularFunctionFieldBar (1 * q)) (a : AlgebraicClosure ℚ))
          ∈ W.toValuationSubring.nonunits := by
  classical
  change (uFun (q := q)) ∈ R.R₁.integers at hu

  obtain ⟨x, y, hx, hy, -, -, hredy, hfix⟩ := exists_coords_of_isStrictTypeOne W hW
  have hker : ∀ a : A, red a = 0 ↔ a ∈ IsLocalRing.maximalIdeal A := fun a => ModularCurve.ValA.red_eq_zero_iff red q a

  have hu0 : R.R₁.residue ⟨uFun, hu⟩ ≠ 0 := residue_coeffEmb_modularUnitSeries_ne_zero R hu
  have hu' : ((uFun (q := q))⁻¹ : ↥(modularFunctionFieldBar (1 * q))) ∈ R.R₁.integers := n1N_uInv_mem R hu hu0
  haveI : Fact (1 * q).Prime := ⟨by rw [one_mul]; exact Fact.out⟩
  have hgu : ((uFun (q := q) : ↥(modularFunctionFieldBar (1 * q))) : LaurentSeries (AlgebraicClosure ℚ))
      ∈ CharPReduction.modularLocalized (1 * q) A.toSubring red :=
    (mem_integersFst_iff_coe_mem_modularLocalized R _).mp hu
  have hgui : ((((uFun (q := q))⁻¹ : ↥(modularFunctionFieldBar (1 * q)))) : LaurentSeries (AlgebraicClosure ℚ))
      ∈ CharPReduction.modularLocalized (1 * q) A.toSubring red :=
    (mem_integersFst_iff_coe_mem_modularLocalized R _).mp hu'

  have hint_u : IsIntegral ↥(Algebra.adjoin (AlgebraicClosure ℚ) {jqModC (AlgebraicClosure ℚ)})
      ((uFun (q := q) : ↥(modularFunctionFieldBar (1 * q))) : LaurentSeries (AlgebraicClosure ℚ)) :=
    ModularCurve.ValA.isIntegral_adjoin_jqModC_coeffEmb_modularUnitSeries (AlgebraicClosure ℚ) (1 * q)
  have hint_ui : IsIntegral ↥(Algebra.adjoin (AlgebraicClosure ℚ) {jqModC (AlgebraicClosure ℚ)})
      ((((uFun (q := q))⁻¹ : ↥(modularFunctionFieldBar (1 * q)))) : LaurentSeries (AlgebraicClosure ℚ)) :=
    ModularCurve.ValA.isIntegral_adjoin_jqModC_coeffEmb_modularUnitSeries_inv (AlgebraicClosure ℚ) (1 * q)

  have hmu := ModularCurve.NodeLocalized.mem_modularLocalizedAtPoint_of_mem_modularLocalized_of_isIntegral red hker data hKr _ hgu hint_u x hfix
  have hmui := ModularCurve.NodeLocalized.mem_modularLocalizedAtPoint_of_mem_modularLocalized_of_isIntegral red hker data hKr _ hgui hint_ui x hfix
  rw [← hredy] at hmu hmui
  obtain ⟨a, ha⟩ := ModularCurve.NodeLocalized.exists_sub_algebraMap_mem_nonunits_of_mem_modularLocalizedAtPoint red hker W x y hx hy _ hmui
  obtain ⟨a', ha'⟩ := ModularCurve.NodeLocalized.exists_sub_algebraMap_mem_nonunits_of_mem_modularLocalizedAtPoint red hker W x y hx hy _ hmu
  refine ⟨a, ?_, ha⟩

  obtain ⟨hm1, hx1⟩ := ValuationSubring.mem_nonunits_iff_exists_mem_maximalIdeal.mp ha
  obtain ⟨hm2, hx2⟩ := ValuationSubring.mem_nonunits_iff_exists_mem_maximalIdeal.mp ha'
  have haW : algebraMap (AlgebraicClosure ℚ) ↥(modularFunctionFieldBar (1 * q)) (a : AlgebraicClosure ℚ) ∈ W.toValuationSubring := W.algebraMap_mem' _
  have ha'W : algebraMap (AlgebraicClosure ℚ) ↥(modularFunctionFieldBar (1 * q)) (a' : AlgebraicClosure ℚ) ∈ W.toValuationSubring := W.algebraMap_mem' _
  have huiW : ((uFun (q := q))⁻¹ : ↥(modularFunctionFieldBar (1 * q))) ∈ W.toValuationSubring := by
    have := add_mem hm1 haW
    rwa [sub_add_cancel] at this
  have hkey : (⟨_, huiW⟩ * ⟨_, hm2⟩ + ⟨_, ha'W⟩ * ⟨_, hm1⟩ : W.toValuationSubring) ∈ IsLocalRing.maximalIdeal W.toValuationSubring :=
    Ideal.add_mem _ (Ideal.mul_mem_left _ _ hx2) (Ideal.mul_mem_left _ _ hx1)
  have hu1 : ((uFun (q := q))⁻¹ : ↥(modularFunctionFieldBar (1 * q))) * (uFun (q := q)) = 1 := by
    refine inv_mul_cancel₀ ?_
    intro h0
    apply hu0
    have : (⟨uFun, hu⟩ : R.R₁.integers) = 0 := Subtype.ext h0
    rw [this, map_zero]
  have hval : (((⟨_, huiW⟩ * ⟨_, hm2⟩ + ⟨_, ha'W⟩ * ⟨_, hm1⟩ : W.toValuationSubring)) : ↥(modularFunctionFieldBar (1 * q)))
      = algebraMap (AlgebraicClosure ℚ) ↥(modularFunctionFieldBar (1 * q)) (1 - (a : AlgebraicClosure ℚ) * a') := by
    show ((uFun (q := q))⁻¹ : ↥(modularFunctionFieldBar (1 * q))) * ((uFun (q := q)) - algebraMap (AlgebraicClosure ℚ) _ (a' : AlgebraicClosure ℚ))
        + algebraMap (AlgebraicClosure ℚ) _ (a' : AlgebraicClosure ℚ) * (((uFun (q := q))⁻¹ : ↥(modularFunctionFieldBar (1 * q))) - algebraMap (AlgebraicClosure ℚ) _ (a : AlgebraicClosure ℚ))
        = algebraMap (AlgebraicClosure ℚ) ↥(modularFunctionFieldBar (1 * q)) (1 - (a : AlgebraicClosure ℚ) * a')
    rw [map_sub, map_one, map_mul]
    linear_combination hu1
  have hm : (⟨algebraMap (AlgebraicClosure ℚ) ↥(modularFunctionFieldBar (1 * q)) (1 - (a : AlgebraicClosure ℚ) * a'), W.algebraMap_mem' _⟩ : W.toValuationSubring)
      ∈ IsLocalRing.maximalIdeal W.toValuationSubring := by
    have e2 : (⟨algebraMap (AlgebraicClosure ℚ) ↥(modularFunctionFieldBar (1 * q)) (1 - (a : AlgebraicClosure ℚ) * a'), W.algebraMap_mem' _⟩ : W.toValuationSubring)
        = ⟨_, huiW⟩ * ⟨_, hm2⟩ + ⟨_, ha'W⟩ * ⟨_, hm1⟩ := Subtype.ext hval.symm
    rw [e2]; exact hkey
  have hzero := pinN_eq_zero_of_algebraMap_mem_maximalIdeal W _ hm
  rw [sub_eq_zero] at hzero
  intro hra
  have h1 : red (a * a') = 1 := by
    have : a * a' = 1 := Subtype.ext (by push_cast; exact hzero.symm)
    rw [this, map_one]
  rw [map_mul, hra, zero_mul] at h1
  exact zero_ne_one h1

end
