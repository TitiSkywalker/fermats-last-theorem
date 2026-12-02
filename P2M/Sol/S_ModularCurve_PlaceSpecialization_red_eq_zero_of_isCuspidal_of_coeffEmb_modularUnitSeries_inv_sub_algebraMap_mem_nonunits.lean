import Mathlib
import Definitions.Def_ModularCurve_NodeLocalized
import Definitions.Def_ModularCurve_ModularUnit
import Theorems.Thm_ModularCurve_NodeLocalized_mem_modularLocalizedAtPoint_of_mem_modularLocalized_of_isIntegral
import Theorems.Thm_ModularCurve_NodeLocalized_exists_sub_algebraMap_mem_nonunits_of_mem_modularLocalizedAtPoint
import Theorems.Thm_ModularCurve_PlaceSpecialization_LevelOneProlongationPair_mem_integersFst_iff_coe_mem_modularLocalized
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
namespace P2MW.S_ModularCurve_PlaceSpecialization_red_eq_zero_of_isCuspidal_of_coeffEmb_modularUnitSeries_inv_sub_algebraMap_mem_nonunits
attribute [-instance] ModularCurve.PhiGen.instNeZeroPhiGenCosetA AlgebraicCurve.Place.instIsPrimeCenter AlgebraicCurve.Place.instIsFractionRingIntegralClosureAt AlgebraicCurve.Place.instIsTorsionFreeSubtypeMemValuationSubringToValuationSubringIntegralClosureAt AlgebraicCurve.Place.instIsDedekindDomainIntegralClosureAt AlgebraicCurve.Place.instFiniteSubtypeMemValuationSubringToValuationSubringIntegralClosureAt ModularCurve.NodeLocalized.isLocalization_nodeDenominators ModularCurve.NodeLocalized.algebraEvalRange ModularCurve.NodeLocalized.isLocalRing_modularLocalizedAtPoint AlgebraicCurve.RationalFunctionField.instNontrivialSubtypeUnitsWithZeroMultiplicativeIntMemSubgroupValueGroupRatFuncValuationInftyValuation_definitions ModularCurve.instIsElliptic_tateLaurent ModularCurve.instIsElliptic_tateBase WeierstrassCurve.instIsEllipticBaseChange WeierstrassCurve.Univ.Affine.instAddGroupPointFieldBaseChangeMvPolynomialCoeffIntCurve WeierstrassCurve.Univ.instIsEllipticFieldPointedCurve WeierstrassCurve.Univ.instCommRingPoly
attribute [-simp] ModularCurve.evalAtJqN_X ModularCurve.qTwistFun_coeff ModularCurve.swapBivar_C_X ModularCurve.PhiGen.cosetA_succ ModularCurve.qTwist_coeff ModularCurve.PhiGen.cosetB_zero ModularCurve.PhiGen.cosetA_zero ModularCurve.qTwist_single ModularCurve.swapBivar_X ModularCurve.aeval_toRingHom_X ModularCurve.PhiGen.cosetB_succ ModularForm.val_heckeDiagMatrix ModularForm.heckeU_zero ModularForm.heckeU_zero_left ModularForm.heckeT_zero ModularForm.val_heckeMatrix ModularForm.heckeMatrix_zero ModularForm.heckeT_zero_left ModularForm.heckeDiagMatrix_zero ModularForm.val_upperTriangularGL AlgebraicCurve.Place.placeOfPrime_toValuationSubring AlgebraicCurve.Place.mem_fiberOver AlgebraicCurve.Place.fiberEquiv_symm_apply AlgebraicCurve.Place.fiberEquiv_apply AlgebraicCurve.Place.centerHeightOneSpectrum_asIdeal ModularCurve.coe_towerInclBar ModularCurve.coe_towerSubstBar ModularCurve.NodeLocalized.coe_modularEvalAt ModularCurve.reductionDivAlong_apply ModularCurve.coe_reductionDegZeroAlong AlgebraicCurve.RationalFunctionField.placeEquivOption_placeInfty AlgebraicCurve.RationalFunctionField.placeEquivOption_symm_some AlgebraicCurve.RationalFunctionField.placeEquivOption_placeOfPoint AlgebraicCurve.RationalFunctionField.placeEquivOption_symm_none AlgebraicCurve.mulAdele_apply AlgebraicCurve.residuePairing_apply_coe AlgebraicCurve.mem_adeleBdd AlgebraicCurve.weilSmul_one AlgebraicCurve.diagonalHom_apply AlgebraicCurve.weilSmul_apply
attribute [-simp] AlgebraicCurve.adeleSpaceMul_coe AlgebraicCurve.mulAdele_one AlgebraicCurve.TranscendenceTower.mk.sizeOf_spec AlgebraicCurve.IntegralBasisInLSpace.mk.injEq AlgebraicCurve.TranscendenceTower.mk.injEq AlgebraicCurve.PoleDivisorPackage.mk.sizeOf_spec AlgebraicCurve.IntegralBasisInLSpace.mk.sizeOf_spec AlgebraicCurve.PoleDivisorPackage.mk.injEq ModularCurve.tateLaurent_a₆ ModularCurve.tatePowerSeries_a₄ ModularCurve.tatePowerSeries_a₆ ModularCurve.tateLaurent_a₄ ModularCurve.tatePowerSeries_a₁ ModularCurve.tatePowerSeries_a₂ ModularCurve.tatePowerSeries_a₃ ModularCurve.tateUnivCurve_a₂ ModularCurve.tateUnivCurve_a₃ ModularCurve.tateUnivCurve_a₆ ModularCurve.nonToricPoint_fst ModularCurve.toricPoint_snd ModularCurve.tateUnivCurve_a₁ ModularCurve.nonToricPoint_snd ModularCurve.tateUnivCurve_a₄ ModularCurve.toricPoint_fst TateCurve.curve_a₂ TateCurve.b_one TateCurve.curve_a₁ TateCurve.term_zero TateCurve.curve_a₆ TateCurve.curve_a₄ TateCurve.curve_a₃ TateCurve.yfun_zero TateCurve.xfun_zero TateCurve.yTerm_zero TateCurve.xTerm_zero TateCurve.xCoeffFull_succ TateCurve.a₆Coeff_zero TateCurve.a₄Coeff_succ TateCurve.a₄Coeff_zero TateCurve.cauchyMul_zero
attribute [-simp] TateCurve.a₆Coeff_succ TateCurve.yCoeffFull_succ TateCurve.xCoeffFull_zero TateCurve.yCoeffFull_zero TateCurve.cauchyMulInt_zero TateCurve.cauchyMulInt3_zero TateCurve.tent_one TateCurve.Gz_zero TateCurve.cauchyMulInt_one TateCurve.tent_zero TateCurve.Fz_zero FLT.DivisorConvolution.sigma_zero_right FLT.DivisorConvolution.sigma_one_right FLT.DivisorConvolution.sigmaConv_one FLT.DivisorConvolution.sigmaConv_zero compl₂EDSAux_neg_two compl₂EDSAux_zero WeierstrassCurve.ωe_zero WeierstrassCurve.Univ.pointedCurve_a₁ WeierstrassCurve.Univ.polyToField_polynomial WeierstrassCurve.Coeff.A₁.sizeOf_spec compl₂EDS_zero compl₂EDS_one WeierstrassCurve.Univ.Affine.smulY_zero Param.C.sizeOf_spec EllSequence.redInvarDenom_zero compl₂EDSAux_two compl₂EDSAux_neg_one compl₂EDSAux_one WeierstrassCurve.Coeff.A₆.sizeOf_spec WeierstrassCurve.ψc_neg WeierstrassCurve.Univ.Affine.smulY_one WeierstrassCurve.Univ.Affine.smulX_one WeierstrassCurve.Coeff.A₂.sizeOf_spec WeierstrassCurve.Univ.pointedCurve_a₄ compl₂EDS_neg WeierstrassCurve.Univ.pointedCurve_a₃ EllSequence.redInvarDenom_two WeierstrassCurve.Univ.pointedCurve_a₆ Param.D.sizeOf_spec
attribute [-simp] WeierstrassCurve.ωe_one WeierstrassCurve.Univ.Affine.smulX_zero WeierstrassCurve.Coeff.A₃.sizeOf_spec EllSequence.redInvarDenom_one WeierstrassCurve.Coeff.A₄.sizeOf_spec WeierstrassCurve.Univ.pointedCurve_a₂ Param.B.sizeOf_spec compl₂EDS_two ModularCurve.coe_frobeniusModL ModularCurve.coe_frobeniusDegZeroPullbackModL ModularCurve.coe_frobeniusDegZeroPushforwardModL

set_option autoImplicit false
set_option synthInstance.maxHeartbeats 1600000
set_option maxHeartbeats 3200000

p2m_open "HahnSeries ModularCurve~coeffMap_injective P2MW.S_ModularCurve_PlaceSpecialization_red_eq_zero_of_isCuspidal_of_coeffEmb_modularUnitSeries_inv_sub_algebraMap_mem_nonunits.ModularCurve"

noncomputable section

namespace ModularCurve
p2m_export "ModularCurve" "coeffMap coeffMap_coeff coeffMap_single coeffMap_coeffMap coeffMap_congr algebraMap_laurentSeries_eq_single coeffEmb coeffEmb_mem_laurentBaseChange jqModC jqNModC jqModC_rat modularFunctionFieldC jqModC_mem qExpand qExpand_coeff_mul qExpand_coeff_of_not_dvd qExpand_one_apply eisenstein4 dedekindEtaUnit constantCoeff_dedekindEtaUnit dedekindEtaUnitInv dedekindEtaUnit_mul_inv jNum constantCoeff_jNum jq ofPowerSeries_coeff_of_neg ModularPolynomialData jq_mem jqd_mem_full modularFunctionField_le_full deltaSeries deltaSeriesN deltaSeriesN_ne_zero modularUnitSeries qExpand_jqModC_eq_pow frobeniusGeomLevel frobeniusGeomLevel_jq frobOnPlacesGeomLevel mem_frobOnPlacesGeomLevel_iff frobOnPlacesGeomLevel_injective KroneckerCongruence PlaceSpecialization.LevelOneProlongationPair modularFunctionFieldBar PlaceSpecialization heckeAlphaBar coe_heckeAlphaBar heckeBetaBar coe_heckeBetaBar HeckeAlphaBarIntegral HeckeBetaBarIntegral ratFuncEquivCharLOneC charLGeomPlaceEquiv charLGeomPlaceOfPoint charLGeomPlaceOfPoint_injective transcendental_jqModC ssJSet frickeInvolutionBar cuspZeroBar_def isFrickeAutFull_frickeInvolutionFull cuspInftyBar jq_mem_full IsCusp coeffMap_ofPowerSeries coeffMap_jqModC modularFunctionFieldFullC jqModC_mem_full modularFunctionFieldC_le_full coeffMap_qExpand modularUnitSeries_mem_modularFunctionFieldFull frobOnPlacesGeomLevel_charLGeomPlaceEquiv_placeInfty eq_charLGeomPlaceOfPoint_of_ord_pos finrank_adjoin_coeffEmb_modularUnitSeries_inv hasPrincipalDivisors_modularFunctionFieldBar_unconditional isCusp_iff_ord_neg eq_cuspInftyBar_or_eq_cuspZeroBar isCusp_cuspInftyBar isCusp_cuspZeroBar ord_cuspInftyBar_coeffEmb_modularUnitSeries ord_cuspZeroBar_coeffEmb_modularUnitSeries ord_coeffEmb_modularUnitSeries_of_not_isCusp ord_cuspInftyBar_coeffEmb_jq ord_cuspInftyBar_coeffEmb_qExpand frickeInvolutionBar_frickeInvolutionBar frickeInvolutionBar_coeffEmb_qExpand exists_isFrickeAutFull_of_neZero jWidth jWidth_eq_one_or map_intCast_pow_char_eq_qExpand delta_pow_mul_prod_jqModC_sub_pow_eq_one zero_mem_ssJSet_of_lt_five ssJSet_finite pow_q_sq_eq_self_of_mem_ssJSet restrictAlong_heckeAlphaBar_frickeInvolutionBar_smul restrictAlong_heckeBetaBar_frickeInvolutionBar_smul frickeInvolutionBar_coeffEmb_modularUnitSeries isCurveOver_modularFunctionFieldBar isCurveOver_modularFunctionFieldFullC"
namespace N1Glue
p2m_open "ModularCurve~coeffMap_injective"

theorem coeffMap_qExpand' {R S : Type*} [CommRing R] [CommRing S] (f : R →+* S) (N : ℕ) [NeZero N]
    (x : LaurentSeries R) : coeffMap f (qExpand R N x) = qExpand S N (coeffMap f x) := by
  ext n
  rw [coeffMap_coeff]
  by_cases hdvd : (N : ℤ) ∣ n
  · obtain ⟨k, rfl⟩ := hdvd
    rw [qExpand_coeff_mul, qExpand_coeff_mul, coeffMap_coeff]
  · rw [qExpand_coeff_of_not_dvd N _ hdvd, qExpand_coeff_of_not_dvd N _ hdvd, map_zero]

theorem coeffMap_ofPowerSeries {R S : Type*} [CommRing R] [CommRing S] (f : R →+* S) (u : PowerSeries R) :
    coeffMap f (ofPowerSeries ℤ R u) = ofPowerSeries ℤ S (PowerSeries.map f u) := by
  ext n
  rw [coeffMap_coeff]
  rcases lt_or_ge n 0 with hn | hn
  · rw [ofPowerSeries_coeff_of_neg _ hn, ofPowerSeries_coeff_of_neg _ hn, map_zero]
  · obtain ⟨k, hk⟩ := Int.le.dest hn
    rw [show n = (k : ℤ) by omega, HahnSeries.ofPowerSeries_apply_coeff, HahnSeries.ofPowerSeries_apply_coeff,
      PowerSeries.coeff_map]

def deltaSeriesZ : LaurentSeries ℤ :=
  HahnSeries.single (1 : ℤ) 1 * HahnSeries.ofPowerSeries ℤ ℤ dedekindEtaUnit

def deltaSeriesZInv : LaurentSeries ℤ :=
  HahnSeries.single (-1 : ℤ) 1 * HahnSeries.ofPowerSeries ℤ ℤ dedekindEtaUnitInv

theorem deltaSeriesZ_mul_inv : deltaSeriesZ * deltaSeriesZInv = 1 := by
  have hη : HahnSeries.ofPowerSeries ℤ ℤ dedekindEtaUnit *
      HahnSeries.ofPowerSeries ℤ ℤ dedekindEtaUnitInv = 1 := by
    rw [← map_mul, dedekindEtaUnit_mul_inv]; exact map_one _
  have hs : (HahnSeries.single (1 : ℤ) 1 * HahnSeries.single (-1 : ℤ) 1 : LaurentSeries ℤ) = 1 := by
    rw [HahnSeries.single_mul_single, add_neg_cancel, one_mul]; rfl
  unfold deltaSeriesZ deltaSeriesZInv
  rw [mul_mul_mul_comm, hs, hη, one_mul]

def modularUnitSeriesZ (p : ℕ) [NeZero p] : LaurentSeries ℤ :=
  deltaSeriesZ * qExpand ℤ p deltaSeriesZInv

theorem coeffMap_rat_deltaSeriesZ : coeffMap (Int.castRingHom ℚ) deltaSeriesZ = deltaSeries := by
  rw [deltaSeriesZ, map_mul, coeffMap_single, map_one, coeffMap_ofPowerSeries]
  rfl

theorem coeffMap_rat_modularUnitSeriesZ (p : ℕ) [NeZero p] :
    coeffMap (Int.castRingHom ℚ) (modularUnitSeriesZ p) = modularUnitSeries p := by
  have h1 : coeffMap (Int.castRingHom ℚ) (qExpand ℤ p deltaSeriesZ) = deltaSeriesN p := by
    rw [coeffMap_qExpand', coeffMap_rat_deltaSeriesZ]; rfl
  have hinv : coeffMap (Int.castRingHom ℚ) (qExpand ℤ p deltaSeriesZInv) * deltaSeriesN p = 1 := by
    rw [← h1, ← map_mul, ← map_mul, mul_comm, deltaSeriesZ_mul_inv, map_one, map_one]
  rw [modularUnitSeriesZ, map_mul, coeffMap_rat_deltaSeriesZ, modularUnitSeries,
    ← one_mul (deltaSeriesN p)⁻¹, ← hinv, mul_assoc,
    mul_inv_cancel₀ (deltaSeriesN_ne_zero p), mul_one, mul_comm]

theorem coeffEmb_modularUnitSeries_eq (L : Type*) [Field L] [Algebra ℚ L] (p : ℕ) [NeZero p] :
    coeffEmb L (modularUnitSeries p) = coeffMap (Int.castRingHom L) (modularUnitSeriesZ p) := by
  rw [← coeffMap_rat_modularUnitSeriesZ, coeffEmb, coeffMap_coeffMap]
  exact coeffMap_congr (RingHom.ext_int _ _) _

theorem coeffMap_deltaSeriesZ (K : Type*) [CommRing K] :
    coeffMap (Int.castRingHom K) deltaSeriesZ
      = ofPowerSeries ℤ K (PowerSeries.map (Int.castRingHom K) (PowerSeries.X * dedekindEtaUnit)) := by
  rw [deltaSeriesZ, map_mul, coeffMap_single, map_one, coeffMap_ofPowerSeries, map_mul, PowerSeries.map_X, map_mul,
    HahnSeries.ofPowerSeries_X]

theorem deltaBar_ne_zero (K : Type*) [CommRing K] [Nontrivial K] :
    ofPowerSeries ℤ K (PowerSeries.map (Int.castRingHom K) (PowerSeries.X * dedekindEtaUnit)) ≠ 0 := by
  rw [← coeffMap_deltaSeriesZ]
  intro h
  have h1 := congrArg (fun s : LaurentSeries K => s.coeff 1) h
  simp only [coeffMap_coeff, deltaSeriesZ, HahnSeries.coeff_single_mul, one_mul, sub_self,
    HahnSeries.coeff_zero] at h1
  rw [show (0 : ℤ) = ((0 : ℕ) : ℤ) from rfl, HahnSeries.ofPowerSeries_apply_coeff,
    PowerSeries.coeff_zero_eq_constantCoeff, constantCoeff_dedekindEtaUnit, map_one] at h1
  exact one_ne_zero h1

theorem coeffMap_intCast_modularUnitSeriesZ (K : Type*) [Field K] (p ℓ : ℕ) [NeZero p] [Fact ℓ.Prime] [CharP K ℓ]
    (hp : p = ℓ) :
    coeffMap (Int.castRingHom K) (modularUnitSeriesZ p)
      = ((ofPowerSeries ℤ K (PowerSeries.map (Int.castRingHom K) (PowerSeries.X * dedekindEtaUnit))) ^ (ℓ - 1))⁻¹ := by
  subst hp
  set Δ := ofPowerSeries ℤ K (PowerSeries.map (Int.castRingHom K) (PowerSeries.X * dedekindEtaUnit)) with hΔdef
  have hΔ : coeffMap (Int.castRingHom K) deltaSeriesZ = Δ := coeffMap_deltaSeriesZ K
  have hΔ0 : Δ ≠ 0 := deltaBar_ne_zero K
  have hinv : coeffMap (Int.castRingHom K) deltaSeriesZInv = Δ⁻¹ := by
    have h1 : Δ * coeffMap (Int.castRingHom K) deltaSeriesZInv = 1 := by
      rw [← hΔ, ← map_mul, deltaSeriesZ_mul_inv, map_one]
    exact eq_inv_of_mul_eq_one_right h1
  have hfrob : qExpand K p Δ = Δ ^ p := by
    rw [← hΔ]
    exact (map_intCast_pow_char_eq_qExpand p deltaSeriesZ).symm
  have hpow : Δ ^ p = Δ * Δ ^ (p - 1) := by
    rw [← pow_succ', Nat.sub_add_cancel (Fact.out : p.Prime).one_lt.le]
  rw [modularUnitSeriesZ, map_mul, hΔ, coeffMap_qExpand', hinv, map_inv₀, hfrob, hpow, mul_inv, ← mul_assoc,
    mul_inv_cancel₀ hΔ0, one_mul]

end ModularCurve.N1Glue

namespace ModularCurve
p2m_export "ModularCurve" "coeffMap coeffMap_coeff coeffMap_single coeffMap_coeffMap coeffMap_congr algebraMap_laurentSeries_eq_single coeffEmb coeffEmb_mem_laurentBaseChange jqModC jqNModC jqModC_rat modularFunctionFieldC jqModC_mem qExpand qExpand_coeff_mul qExpand_coeff_of_not_dvd qExpand_one_apply eisenstein4 dedekindEtaUnit constantCoeff_dedekindEtaUnit dedekindEtaUnitInv dedekindEtaUnit_mul_inv jNum constantCoeff_jNum jq ofPowerSeries_coeff_of_neg ModularPolynomialData jq_mem jqd_mem_full modularFunctionField_le_full deltaSeries deltaSeriesN deltaSeriesN_ne_zero modularUnitSeries qExpand_jqModC_eq_pow frobeniusGeomLevel frobeniusGeomLevel_jq frobOnPlacesGeomLevel mem_frobOnPlacesGeomLevel_iff frobOnPlacesGeomLevel_injective KroneckerCongruence PlaceSpecialization.LevelOneProlongationPair modularFunctionFieldBar PlaceSpecialization heckeAlphaBar coe_heckeAlphaBar heckeBetaBar coe_heckeBetaBar HeckeAlphaBarIntegral HeckeBetaBarIntegral ratFuncEquivCharLOneC charLGeomPlaceEquiv charLGeomPlaceOfPoint charLGeomPlaceOfPoint_injective transcendental_jqModC ssJSet frickeInvolutionBar cuspZeroBar_def isFrickeAutFull_frickeInvolutionFull cuspInftyBar jq_mem_full IsCusp coeffMap_ofPowerSeries coeffMap_jqModC modularFunctionFieldFullC jqModC_mem_full modularFunctionFieldC_le_full coeffMap_qExpand modularUnitSeries_mem_modularFunctionFieldFull frobOnPlacesGeomLevel_charLGeomPlaceEquiv_placeInfty eq_charLGeomPlaceOfPoint_of_ord_pos finrank_adjoin_coeffEmb_modularUnitSeries_inv hasPrincipalDivisors_modularFunctionFieldBar_unconditional isCusp_iff_ord_neg eq_cuspInftyBar_or_eq_cuspZeroBar isCusp_cuspInftyBar isCusp_cuspZeroBar ord_cuspInftyBar_coeffEmb_modularUnitSeries ord_cuspZeroBar_coeffEmb_modularUnitSeries ord_coeffEmb_modularUnitSeries_of_not_isCusp ord_cuspInftyBar_coeffEmb_jq ord_cuspInftyBar_coeffEmb_qExpand frickeInvolutionBar_frickeInvolutionBar frickeInvolutionBar_coeffEmb_qExpand exists_isFrickeAutFull_of_neZero jWidth jWidth_eq_one_or map_intCast_pow_char_eq_qExpand delta_pow_mul_prod_jqModC_sub_pow_eq_one zero_mem_ssJSet_of_lt_five ssJSet_finite pow_q_sq_eq_self_of_mem_ssJSet restrictAlong_heckeAlphaBar_frickeInvolutionBar_smul restrictAlong_heckeBetaBar_frickeInvolutionBar_smul frickeInvolutionBar_coeffEmb_modularUnitSeries isCurveOver_modularFunctionFieldBar isCurveOver_modularFunctionFieldFullC"
namespace N1Glue
p2m_open "ModularCurve~coeffMap_injective"

open Polynomial

theorem coeffMap_deltaSeriesZInv (K : Type*) [Field K] :
    coeffMap (Int.castRingHom K) deltaSeriesZInv
      = (ofPowerSeries ℤ K (PowerSeries.map (Int.castRingHom K) (PowerSeries.X * dedekindEtaUnit)))⁻¹ := by
  have h1 : ofPowerSeries ℤ K (PowerSeries.map (Int.castRingHom K) (PowerSeries.X * dedekindEtaUnit)) *
      coeffMap (Int.castRingHom K) deltaSeriesZInv = 1 := by
    rw [← coeffMap_deltaSeriesZ, ← map_mul, deltaSeriesZ_mul_inv, map_one]
  exact (eq_inv_of_mul_eq_one_right h1)

theorem map_eisenstein4_eq_one (K : Type*) [CommRing K] (h240 : ((240 : ℤ) : K) = 0) :
    PowerSeries.map (Int.castRingHom K) eisenstein4 = 1 := by
  ext n
  rw [PowerSeries.coeff_map, eisenstein4, PowerSeries.coeff_mk, PowerSeries.coeff_one]
  split_ifs with hn
  · exact map_one _
  · rw [map_mul, eq_intCast, h240, zero_mul]

theorem jqModC_eq_deltaBar_inv (K : Type*) [Field K] (h240 : ((240 : ℤ) : K) = 0) :
    jqModC K = (ofPowerSeries ℤ K (PowerSeries.map (Int.castRingHom K) (PowerSeries.X * dedekindEtaUnit)))⁻¹ := by
  rw [← coeffMap_deltaSeriesZInv, deltaSeriesZInv, map_mul, coeffMap_single, map_one, coeffMap_ofPowerSeries,
    jqModC, jNum, map_mul, map_pow, map_eisenstein4_eq_one K h240, one_pow, one_mul]

section JqModCPow
variable (K : Type*) [CommRing K]

end JqModCPow

theorem exists_monic_deltaBar_pow_inv_eq_aeval (q : ℕ) [Fact q.Prime] (K : Type*) [Field K] [CharP K q]
    [IsAlgClosed K] [DecidableEq K] :
    ∃ P : K[X], P.Monic ∧ (∀ b : K, P.IsRoot b → b ∈ ssJSet q K) ∧
      ((ofPowerSeries ℤ K (PowerSeries.map (Int.castRingHom K) (PowerSeries.X * dedekindEtaUnit))) ^ (q - 1))⁻¹
        = aeval (jqModC K) P := by
  by_cases hq : 5 ≤ q
  · obtain ⟨S₀, hS₀⟩ : ∃ S₀ : Finset K, ∀ a, a ∈ S₀ ↔ a ∈ ssJSet q K :=
      ⟨(ssJSet_finite q K).toFinset, fun a => Set.Finite.mem_toFinset _⟩
    have hid := delta_pow_mul_prod_jqModC_sub_pow_eq_one q hq K S₀ hS₀
    refine ⟨∏ a ∈ S₀, (X - Polynomial.C a) ^ (12 / jWidth a), ?_, ?_, ?_⟩
    · exact monic_prod_of_monic _ _ fun a _ => (monic_X_sub_C a).pow _
    · intro b hb
      rw [IsRoot.def, eval_prod, Finset.prod_eq_zero_iff] at hb
      obtain ⟨a, ha, h0⟩ := hb
      rw [eval_pow, eval_sub, eval_X, eval_C] at h0
      have hn : 12 / jWidth a ≠ 0 := by
        rcases jWidth_eq_one_or a with h | h | h <;> simp [h]
      have hba : b = a := sub_eq_zero.mp ((pow_eq_zero_iff hn).mp h0)
      rw [hba]; exact (hS₀ a).mp ha
    · have e : aeval (jqModC K) (∏ a ∈ S₀, (X - Polynomial.C a) ^ (12 / jWidth a))
          = ∏ a ∈ S₀, (jqModC K - HahnSeries.C a) ^ (12 / jWidth a) := by
        rw [map_prod]
        refine Finset.prod_congr rfl fun a _ => ?_
        rw [map_pow, map_sub, aeval_X, aeval_C, algebraMap_laurentSeries_eq_single]
        rfl
      rw [e]
      exact (eq_inv_of_mul_eq_one_right hid).symm
  · have hq2 := (Fact.out : q.Prime).two_le
    have hlt : q < 5 := not_le.mp hq
    have hdvd : q ∣ 240 := by interval_cases q <;> norm_num
    have h240 : ((240 : ℤ) : K) = 0 := by exact_mod_cast (CharP.cast_eq_zero_iff K q 240).mpr hdvd
    refine ⟨X ^ (q - 1), monic_X_pow _, ?_, ?_⟩
    · intro b hb
      rw [IsRoot.def, eval_pow, eval_X] at hb
      rw [(pow_eq_zero_iff (by omega)).mp hb]
      exact zero_mem_ssJSet_of_lt_five hlt
    · rw [map_pow, aeval_X, jqModC_eq_deltaBar_inv K h240, inv_pow]

end ModularCurve.N1Glue

p2m_open "AlgebraicCurve ModularCurve~coeffMap_injective P2MW.S_ModularCurve_PlaceSpecialization_red_eq_zero_of_isCuspidal_of_coeffEmb_modularUnitSeries_inv_sub_algebraMap_mem_nonunits.ModularCurve IsLocalRing"

namespace ModularCurve
p2m_export "ModularCurve" "coeffMap coeffMap_coeff coeffMap_single coeffMap_coeffMap coeffMap_congr algebraMap_laurentSeries_eq_single coeffEmb coeffEmb_mem_laurentBaseChange jqModC jqNModC jqModC_rat modularFunctionFieldC jqModC_mem qExpand qExpand_coeff_mul qExpand_coeff_of_not_dvd qExpand_one_apply eisenstein4 dedekindEtaUnit constantCoeff_dedekindEtaUnit dedekindEtaUnitInv dedekindEtaUnit_mul_inv jNum constantCoeff_jNum jq ofPowerSeries_coeff_of_neg ModularPolynomialData jq_mem jqd_mem_full modularFunctionField_le_full deltaSeries deltaSeriesN deltaSeriesN_ne_zero modularUnitSeries qExpand_jqModC_eq_pow frobeniusGeomLevel frobeniusGeomLevel_jq frobOnPlacesGeomLevel mem_frobOnPlacesGeomLevel_iff frobOnPlacesGeomLevel_injective KroneckerCongruence PlaceSpecialization.LevelOneProlongationPair modularFunctionFieldBar PlaceSpecialization heckeAlphaBar coe_heckeAlphaBar heckeBetaBar coe_heckeBetaBar HeckeAlphaBarIntegral HeckeBetaBarIntegral ratFuncEquivCharLOneC charLGeomPlaceEquiv charLGeomPlaceOfPoint charLGeomPlaceOfPoint_injective transcendental_jqModC ssJSet frickeInvolutionBar cuspZeroBar_def isFrickeAutFull_frickeInvolutionFull cuspInftyBar jq_mem_full IsCusp coeffMap_ofPowerSeries coeffMap_jqModC modularFunctionFieldFullC jqModC_mem_full modularFunctionFieldC_le_full coeffMap_qExpand modularUnitSeries_mem_modularFunctionFieldFull frobOnPlacesGeomLevel_charLGeomPlaceEquiv_placeInfty eq_charLGeomPlaceOfPoint_of_ord_pos finrank_adjoin_coeffEmb_modularUnitSeries_inv hasPrincipalDivisors_modularFunctionFieldBar_unconditional isCusp_iff_ord_neg eq_cuspInftyBar_or_eq_cuspZeroBar isCusp_cuspInftyBar isCusp_cuspZeroBar ord_cuspInftyBar_coeffEmb_modularUnitSeries ord_cuspZeroBar_coeffEmb_modularUnitSeries ord_coeffEmb_modularUnitSeries_of_not_isCusp ord_cuspInftyBar_coeffEmb_jq ord_cuspInftyBar_coeffEmb_qExpand frickeInvolutionBar_frickeInvolutionBar frickeInvolutionBar_coeffEmb_qExpand exists_isFrickeAutFull_of_neZero jWidth jWidth_eq_one_or map_intCast_pow_char_eq_qExpand delta_pow_mul_prod_jqModC_sub_pow_eq_one zero_mem_ssJSet_of_lt_five ssJSet_finite pow_q_sq_eq_self_of_mem_ssJSet restrictAlong_heckeAlphaBar_frickeInvolutionBar_smul restrictAlong_heckeBetaBar_frickeInvolutionBar_smul frickeInvolutionBar_coeffEmb_modularUnitSeries isCurveOver_modularFunctionFieldBar isCurveOver_modularFunctionFieldFullC"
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
p2m_export "ModularCurve" "coeffMap coeffMap_coeff coeffMap_single coeffMap_coeffMap coeffMap_congr algebraMap_laurentSeries_eq_single coeffEmb coeffEmb_mem_laurentBaseChange jqModC jqNModC jqModC_rat modularFunctionFieldC jqModC_mem qExpand qExpand_coeff_mul qExpand_coeff_of_not_dvd qExpand_one_apply eisenstein4 dedekindEtaUnit constantCoeff_dedekindEtaUnit dedekindEtaUnitInv dedekindEtaUnit_mul_inv jNum constantCoeff_jNum jq ofPowerSeries_coeff_of_neg ModularPolynomialData jq_mem jqd_mem_full modularFunctionField_le_full deltaSeries deltaSeriesN deltaSeriesN_ne_zero modularUnitSeries qExpand_jqModC_eq_pow frobeniusGeomLevel frobeniusGeomLevel_jq frobOnPlacesGeomLevel mem_frobOnPlacesGeomLevel_iff frobOnPlacesGeomLevel_injective KroneckerCongruence PlaceSpecialization.LevelOneProlongationPair modularFunctionFieldBar PlaceSpecialization heckeAlphaBar coe_heckeAlphaBar heckeBetaBar coe_heckeBetaBar HeckeAlphaBarIntegral HeckeBetaBarIntegral ratFuncEquivCharLOneC charLGeomPlaceEquiv charLGeomPlaceOfPoint charLGeomPlaceOfPoint_injective transcendental_jqModC ssJSet frickeInvolutionBar cuspZeroBar_def isFrickeAutFull_frickeInvolutionFull cuspInftyBar jq_mem_full IsCusp coeffMap_ofPowerSeries coeffMap_jqModC modularFunctionFieldFullC jqModC_mem_full modularFunctionFieldC_le_full coeffMap_qExpand modularUnitSeries_mem_modularFunctionFieldFull frobOnPlacesGeomLevel_charLGeomPlaceEquiv_placeInfty eq_charLGeomPlaceOfPoint_of_ord_pos finrank_adjoin_coeffEmb_modularUnitSeries_inv hasPrincipalDivisors_modularFunctionFieldBar_unconditional isCusp_iff_ord_neg eq_cuspInftyBar_or_eq_cuspZeroBar isCusp_cuspInftyBar isCusp_cuspZeroBar ord_cuspInftyBar_coeffEmb_modularUnitSeries ord_cuspZeroBar_coeffEmb_modularUnitSeries ord_coeffEmb_modularUnitSeries_of_not_isCusp ord_cuspInftyBar_coeffEmb_jq ord_cuspInftyBar_coeffEmb_qExpand frickeInvolutionBar_frickeInvolutionBar frickeInvolutionBar_coeffEmb_qExpand exists_isFrickeAutFull_of_neZero jWidth jWidth_eq_one_or map_intCast_pow_char_eq_qExpand delta_pow_mul_prod_jqModC_sub_pow_eq_one zero_mem_ssJSet_of_lt_five ssJSet_finite pow_q_sq_eq_self_of_mem_ssJSet restrictAlong_heckeAlphaBar_frickeInvolutionBar_smul restrictAlong_heckeBetaBar_frickeInvolutionBar_smul frickeInvolutionBar_coeffEmb_modularUnitSeries isCurveOver_modularFunctionFieldBar isCurveOver_modularFunctionFieldFullC"
namespace PlaceSpecialization
p2m_export "ModularCurve.PlaceSpecialization" "LevelOneProlongationPair jFun jqFun IsCuspidal redFst redSnd IsStrictTypeOne IsStrictTypeTwo sp d0_jN d4 redFst_eq_charLGeomPlaceOfPoint_of_ord_pos redSnd_eq_charLGeomPlaceOfPoint_of_ord_pos redFst_eq_placeInfty_of_forall_ord_le_zero sp_eq_placeInfty_of_forall_ord_le_zero exists_levelOneProlongationPair sp_eq_charLGeomPlaceOfPoint_of_ord_pos red_surjective isAlgClosed"
namespace LevelOneProlongationPair
p2m_export "ModularCurve.PlaceSpecialization.LevelOneProlongationPair" "residue₁ residue₁_apply residue₁_coeffMap redBar ι_coe ι R₁ redBar_residue coeffEmb_modularUnitSeries_mem_integersFst residue_coeffEmb_modularUnitSeries_ne_zero finrank_adjoin_residue_coeffEmb_modularUnitSeries_inv exists_isIntegral_and_residue_eq_of_isIntegral_adjoin_residue_modularUnitSeries_inv"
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

theorem pinN_uInv_regular_cases (v : Place (AlgebraicClosure ℚ) ↥(modularFunctionFieldBar (1 * q))) (hv : 0 ≤ v.ord ((uFun (q := q))⁻¹ : ↥(modularFunctionFieldBar (1 * q)))) :
    (¬ IsCusp (⟨coeffEmb (AlgebraicClosure ℚ) jq,
        coeffEmb_mem_laurentBaseChange (AlgebraicClosure ℚ) (jq_mem_full (1 * q))⟩ : ↥(modularFunctionFieldBar (1 * q))) v ∧ v.ord ((uFun (q := q))⁻¹ : ↥(modularFunctionFieldBar (1 * q))) = 0)
      ∨ (v = cuspInftyBar (1 * q) ∧ v.ord ((uFun (q := q))⁻¹ : ↥(modularFunctionFieldBar (1 * q))) = ((1 * q : ℕ) : ℤ) - 1) := by
  haveI : Fact (1 * q).Prime := ⟨by rw [one_mul]; exact Fact.out⟩
  by_cases hc : IsCusp (⟨coeffEmb (AlgebraicClosure ℚ) jq,
        coeffEmb_mem_laurentBaseChange (AlgebraicClosure ℚ) (jq_mem_full (1 * q))⟩ : ↥(modularFunctionFieldBar (1 * q))) v
  · right
    rcases ModularCurve.eq_cuspInftyBar_or_eq_cuspZeroBar (1 * q) v hc with rfl | rfl
    · refine ⟨rfl, ?_⟩
      rw [Place.ord_inv, show (uFun (q := q) : ↥(modularFunctionFieldBar (1 * q))) = (⟨coeffEmb (AlgebraicClosure ℚ) (modularUnitSeries (1 * q)),
          coeffEmb_mem_laurentBaseChange (AlgebraicClosure ℚ)
            (modularUnitSeries_mem_modularFunctionFieldFull (1 * q))⟩ : ↥(modularFunctionFieldBar (1 * q))) from rfl,
        ModularCurve.ord_cuspInftyBar_coeffEmb_modularUnitSeries (1 * q) (modularUnitSeries_mem_modularFunctionFieldFull (1 * q))]
      ring
    · exfalso
      rw [Place.ord_inv, show (uFun (q := q) : ↥(modularFunctionFieldBar (1 * q))) = (⟨coeffEmb (AlgebraicClosure ℚ) (modularUnitSeries (1 * q)),
          coeffEmb_mem_laurentBaseChange (AlgebraicClosure ℚ)
            (modularUnitSeries_mem_modularFunctionFieldFull (1 * q))⟩ : ↥(modularFunctionFieldBar (1 * q))) from rfl,
        ModularCurve.ord_cuspZeroBar_coeffEmb_modularUnitSeries (1 * q) (modularUnitSeries_mem_modularFunctionFieldFull (1 * q))] at hv
      have h2 : (2 : ℤ) ≤ ((1 * q : ℕ) : ℤ) := by
        have := (Fact.out : q.Prime).two_le
        push_cast; omega
      omega
  · left
    refine ⟨hc, ?_⟩
    rw [Place.ord_inv, show (uFun (q := q) : ↥(modularFunctionFieldBar (1 * q))) = (⟨coeffEmb (AlgebraicClosure ℚ) (modularUnitSeries (1 * q)),
          coeffEmb_mem_laurentBaseChange (AlgebraicClosure ℚ)
            (modularUnitSeries_mem_modularFunctionFieldFull (1 * q))⟩ : ↥(modularFunctionFieldBar (1 * q))) from rfl,
      ModularCurve.ord_coeffEmb_modularUnitSeries_of_not_isCusp (1 * q) (modularUnitSeries_mem_modularFunctionFieldFull (1 * q)) v hc, neg_zero]

theorem pinN_uInv_ne_zero : ((uFun (q := q))⁻¹ : ↥(modularFunctionFieldBar (1 * q))) ≠ 0 := by
  intro h0
  have h := ModularCurve.ord_cuspInftyBar_coeffEmb_modularUnitSeries (1 * q) (modularUnitSeries_mem_modularFunctionFieldFull (1 * q))
  change (cuspInftyBar (1 * q)).ord (uFun (q := q) : ↥(modularFunctionFieldBar (1 * q))) = _ at h
  rw [← inv_inv (uFun (q := q) : ↥(modularFunctionFieldBar (1 * q))), h0, inv_zero, Place.ord_zero] at h
  have := (Fact.out : q.Prime).two_le
  push_cast at h
  omega

theorem pinN_jFun_ne_zero : (jFun (q := q) : ↥(modularFunctionFieldBar (1 * q))) ≠ 0 := by
  intro h0
  have h := ModularCurve.ord_cuspInftyBar_coeffEmb_jq (1 * q)
  change (cuspInftyBar (1 * q)).ord (jFun (q := q) : ↥(modularFunctionFieldBar (1 * q))) = _ at h
  rw [h0, Place.ord_zero] at h
  omega

theorem pinN_transcendental_uInv : Transcendental (AlgebraicClosure ℚ) ((uFun (q := q))⁻¹ : ↥(modularFunctionFieldBar (1 * q))) := by
  refine Place.transcendental_of_ord_ne_zero (cuspInftyBar (1 * q)) ?_
  rw [Place.ord_inv, show (uFun (q := q) : ↥(modularFunctionFieldBar (1 * q))) = (⟨coeffEmb (AlgebraicClosure ℚ) (modularUnitSeries (1 * q)),
          coeffEmb_mem_laurentBaseChange (AlgebraicClosure ℚ)
            (modularUnitSeries_mem_modularFunctionFieldFull (1 * q))⟩ : ↥(modularFunctionFieldBar (1 * q))) from rfl,
    ModularCurve.ord_cuspInftyBar_coeffEmb_modularUnitSeries (1 * q) (modularUnitSeries_mem_modularFunctionFieldFull (1 * q))]
  have := (Fact.out : q.Prime).two_le
  push_cast
  omega

theorem pinN_finiteDimensional_adjoin_uInv :
    FiniteDimensional (IntermediateField.adjoin (AlgebraicClosure ℚ) ({((uFun (q := q))⁻¹ : ↥(modularFunctionFieldBar (1 * q)))} : Set ↥(modularFunctionFieldBar (1 * q)))) ↥(modularFunctionFieldBar (1 * q)) := by
  apply Module.finite_of_finrank_pos
  rw [show (uFun (q := q) : ↥(modularFunctionFieldBar (1 * q))) = (⟨coeffEmb (AlgebraicClosure ℚ) (modularUnitSeries (1 * q)),
          coeffEmb_mem_laurentBaseChange (AlgebraicClosure ℚ)
            (modularUnitSeries_mem_modularFunctionFieldFull (1 * q))⟩ : ↥(modularFunctionFieldBar (1 * q))) from rfl, ModularCurve.finrank_adjoin_coeffEmb_modularUnitSeries_inv (q := q)]
  have := (Fact.out : q.Prime).two_le
  omega

theorem isIntegral_adjoin_uInv_jFun_mul :
    IsIntegral (Algebra.adjoin (AlgebraicClosure ℚ)
      {(((uFun (q := q))⁻¹ : ↥(modularFunctionFieldBar (1 * q))) : ↥(modularFunctionFieldBar (1 * q)))})
      ((jFun (q := q)) * ((uFun (q := q))⁻¹) ^ 1) := by
  haveI := ModularCurve.hasPrincipalDivisors_modularFunctionFieldBar_unconditional (1 * q)
  haveI := pinN_finiteDimensional_adjoin_uInv (q := q)
  refine AlgebraicCurve.isIntegral_adjoin_of_forall_ord_nonneg _ (pinN_transcendental_uInv (q := q)) _ fun v hv => ?_
  have hmul : v.ord (((uFun (q := q))⁻¹ : ↥(modularFunctionFieldBar (1 * q))) * (jFun (q := q) : ↥(modularFunctionFieldBar (1 * q))))
      = v.ord ((uFun (q := q))⁻¹ : ↥(modularFunctionFieldBar (1 * q))) + v.ord (jFun (q := q) : ↥(modularFunctionFieldBar (1 * q))) := by
    first
    | exact Place.ord_mul v (pinN_uInv_ne_zero (q := q)) (pinN_jFun_ne_zero (q := q))
    | exact (Place.ord_mul v (pinN_jFun_ne_zero (q := q)) (pinN_uInv_ne_zero (q := q))).trans (add_comm _ _)
  rw [pow_one, mul_comm (jFun (q := q)) ((uFun (q := q))⁻¹), hmul]
  rcases pinN_uInv_regular_cases (q := q) v hv with ⟨hc, h0⟩ | ⟨rfl, h1⟩
  · rw [h0]
    simp only [add_zero, zero_add]
    exact not_lt.mp fun hlt => hc ((ModularCurve.isCusp_iff_ord_neg _ _).mpr hlt)
  · rw [h1, show (jFun (q := q) : ↥(modularFunctionFieldBar (1 * q))) = (⟨coeffEmb (AlgebraicClosure ℚ) jq,
          coeffEmb_mem_laurentBaseChange (AlgebraicClosure ℚ) (jq_mem_full (1 * q))⟩ : ↥(modularFunctionFieldBar (1 * q))) from rfl, ModularCurve.ord_cuspInftyBar_coeffEmb_jq (1 * q)]
    have := (Fact.out : q.Prime).two_le
    push_cast
    omega

end ModularCurve.PlaceSpecialization.LevelOneProlongationPair

namespace ModularCurve
p2m_export "ModularCurve" "coeffMap coeffMap_coeff coeffMap_single coeffMap_coeffMap coeffMap_congr algebraMap_laurentSeries_eq_single coeffEmb coeffEmb_mem_laurentBaseChange jqModC jqNModC jqModC_rat modularFunctionFieldC jqModC_mem qExpand qExpand_coeff_mul qExpand_coeff_of_not_dvd qExpand_one_apply eisenstein4 dedekindEtaUnit constantCoeff_dedekindEtaUnit dedekindEtaUnitInv dedekindEtaUnit_mul_inv jNum constantCoeff_jNum jq ofPowerSeries_coeff_of_neg ModularPolynomialData jq_mem jqd_mem_full modularFunctionField_le_full deltaSeries deltaSeriesN deltaSeriesN_ne_zero modularUnitSeries qExpand_jqModC_eq_pow frobeniusGeomLevel frobeniusGeomLevel_jq frobOnPlacesGeomLevel mem_frobOnPlacesGeomLevel_iff frobOnPlacesGeomLevel_injective KroneckerCongruence PlaceSpecialization.LevelOneProlongationPair modularFunctionFieldBar PlaceSpecialization heckeAlphaBar coe_heckeAlphaBar heckeBetaBar coe_heckeBetaBar HeckeAlphaBarIntegral HeckeBetaBarIntegral ratFuncEquivCharLOneC charLGeomPlaceEquiv charLGeomPlaceOfPoint charLGeomPlaceOfPoint_injective transcendental_jqModC ssJSet frickeInvolutionBar cuspZeroBar_def isFrickeAutFull_frickeInvolutionFull cuspInftyBar jq_mem_full IsCusp coeffMap_ofPowerSeries coeffMap_jqModC modularFunctionFieldFullC jqModC_mem_full modularFunctionFieldC_le_full coeffMap_qExpand modularUnitSeries_mem_modularFunctionFieldFull frobOnPlacesGeomLevel_charLGeomPlaceEquiv_placeInfty eq_charLGeomPlaceOfPoint_of_ord_pos finrank_adjoin_coeffEmb_modularUnitSeries_inv hasPrincipalDivisors_modularFunctionFieldBar_unconditional isCusp_iff_ord_neg eq_cuspInftyBar_or_eq_cuspZeroBar isCusp_cuspInftyBar isCusp_cuspZeroBar ord_cuspInftyBar_coeffEmb_modularUnitSeries ord_cuspZeroBar_coeffEmb_modularUnitSeries ord_coeffEmb_modularUnitSeries_of_not_isCusp ord_cuspInftyBar_coeffEmb_jq ord_cuspInftyBar_coeffEmb_qExpand frickeInvolutionBar_frickeInvolutionBar frickeInvolutionBar_coeffEmb_qExpand exists_isFrickeAutFull_of_neZero jWidth jWidth_eq_one_or map_intCast_pow_char_eq_qExpand delta_pow_mul_prod_jqModC_sub_pow_eq_one zero_mem_ssJSet_of_lt_five ssJSet_finite pow_q_sq_eq_self_of_mem_ssJSet restrictAlong_heckeAlphaBar_frickeInvolutionBar_smul restrictAlong_heckeBetaBar_frickeInvolutionBar_smul frickeInvolutionBar_coeffEmb_modularUnitSeries isCurveOver_modularFunctionFieldBar isCurveOver_modularFunctionFieldFullC"
p2m_open "ModularCurve~coeffMap_injective"

end ModularCurve

namespace ModularCurve
p2m_export "ModularCurve" "coeffMap coeffMap_coeff coeffMap_single coeffMap_coeffMap coeffMap_congr algebraMap_laurentSeries_eq_single coeffEmb coeffEmb_mem_laurentBaseChange jqModC jqNModC jqModC_rat modularFunctionFieldC jqModC_mem qExpand qExpand_coeff_mul qExpand_coeff_of_not_dvd qExpand_one_apply eisenstein4 dedekindEtaUnit constantCoeff_dedekindEtaUnit dedekindEtaUnitInv dedekindEtaUnit_mul_inv jNum constantCoeff_jNum jq ofPowerSeries_coeff_of_neg ModularPolynomialData jq_mem jqd_mem_full modularFunctionField_le_full deltaSeries deltaSeriesN deltaSeriesN_ne_zero modularUnitSeries qExpand_jqModC_eq_pow frobeniusGeomLevel frobeniusGeomLevel_jq frobOnPlacesGeomLevel mem_frobOnPlacesGeomLevel_iff frobOnPlacesGeomLevel_injective KroneckerCongruence PlaceSpecialization.LevelOneProlongationPair modularFunctionFieldBar PlaceSpecialization heckeAlphaBar coe_heckeAlphaBar heckeBetaBar coe_heckeBetaBar HeckeAlphaBarIntegral HeckeBetaBarIntegral ratFuncEquivCharLOneC charLGeomPlaceEquiv charLGeomPlaceOfPoint charLGeomPlaceOfPoint_injective transcendental_jqModC ssJSet frickeInvolutionBar cuspZeroBar_def isFrickeAutFull_frickeInvolutionFull cuspInftyBar jq_mem_full IsCusp coeffMap_ofPowerSeries coeffMap_jqModC modularFunctionFieldFullC jqModC_mem_full modularFunctionFieldC_le_full coeffMap_qExpand modularUnitSeries_mem_modularFunctionFieldFull frobOnPlacesGeomLevel_charLGeomPlaceEquiv_placeInfty eq_charLGeomPlaceOfPoint_of_ord_pos finrank_adjoin_coeffEmb_modularUnitSeries_inv hasPrincipalDivisors_modularFunctionFieldBar_unconditional isCusp_iff_ord_neg eq_cuspInftyBar_or_eq_cuspZeroBar isCusp_cuspInftyBar isCusp_cuspZeroBar ord_cuspInftyBar_coeffEmb_modularUnitSeries ord_cuspZeroBar_coeffEmb_modularUnitSeries ord_coeffEmb_modularUnitSeries_of_not_isCusp ord_cuspInftyBar_coeffEmb_jq ord_cuspInftyBar_coeffEmb_qExpand frickeInvolutionBar_frickeInvolutionBar frickeInvolutionBar_coeffEmb_qExpand exists_isFrickeAutFull_of_neZero jWidth jWidth_eq_one_or map_intCast_pow_char_eq_qExpand delta_pow_mul_prod_jqModC_sub_pow_eq_one zero_mem_ssJSet_of_lt_five ssJSet_finite pow_q_sq_eq_self_of_mem_ssJSet restrictAlong_heckeAlphaBar_frickeInvolutionBar_smul restrictAlong_heckeBetaBar_frickeInvolutionBar_smul frickeInvolutionBar_coeffEmb_modularUnitSeries isCurveOver_modularFunctionFieldBar isCurveOver_modularFunctionFieldFullC"
namespace PlaceSpecialization
p2m_export "ModularCurve.PlaceSpecialization" "LevelOneProlongationPair jFun jqFun IsCuspidal redFst redSnd IsStrictTypeOne IsStrictTypeTwo sp d0_jN d4 redFst_eq_charLGeomPlaceOfPoint_of_ord_pos redSnd_eq_charLGeomPlaceOfPoint_of_ord_pos redFst_eq_placeInfty_of_forall_ord_le_zero sp_eq_placeInfty_of_forall_ord_le_zero exists_levelOneProlongationPair sp_eq_charLGeomPlaceOfPoint_of_ord_pos red_surjective isAlgClosed"
namespace LevelOneProlongationPair
p2m_export "ModularCurve.PlaceSpecialization.LevelOneProlongationPair" "residue₁ residue₁_apply residue₁_coeffMap redBar ι_coe ι R₁ redBar_residue coeffEmb_modularUnitSeries_mem_integersFst residue_coeffEmb_modularUnitSeries_ne_zero finrank_adjoin_residue_coeffEmb_modularUnitSeries_inv exists_isIntegral_and_residue_eq_of_isIntegral_adjoin_residue_modularUnitSeries_inv"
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
end ModularCurve.PlaceSpecialization.LevelOneProlongationPair

namespace ModularCurve
p2m_export "ModularCurve" "coeffMap coeffMap_coeff coeffMap_single coeffMap_coeffMap coeffMap_congr algebraMap_laurentSeries_eq_single coeffEmb coeffEmb_mem_laurentBaseChange jqModC jqNModC jqModC_rat modularFunctionFieldC jqModC_mem qExpand qExpand_coeff_mul qExpand_coeff_of_not_dvd qExpand_one_apply eisenstein4 dedekindEtaUnit constantCoeff_dedekindEtaUnit dedekindEtaUnitInv dedekindEtaUnit_mul_inv jNum constantCoeff_jNum jq ofPowerSeries_coeff_of_neg ModularPolynomialData jq_mem jqd_mem_full modularFunctionField_le_full deltaSeries deltaSeriesN deltaSeriesN_ne_zero modularUnitSeries qExpand_jqModC_eq_pow frobeniusGeomLevel frobeniusGeomLevel_jq frobOnPlacesGeomLevel mem_frobOnPlacesGeomLevel_iff frobOnPlacesGeomLevel_injective KroneckerCongruence PlaceSpecialization.LevelOneProlongationPair modularFunctionFieldBar PlaceSpecialization heckeAlphaBar coe_heckeAlphaBar heckeBetaBar coe_heckeBetaBar HeckeAlphaBarIntegral HeckeBetaBarIntegral ratFuncEquivCharLOneC charLGeomPlaceEquiv charLGeomPlaceOfPoint charLGeomPlaceOfPoint_injective transcendental_jqModC ssJSet frickeInvolutionBar cuspZeroBar_def isFrickeAutFull_frickeInvolutionFull cuspInftyBar jq_mem_full IsCusp coeffMap_ofPowerSeries coeffMap_jqModC modularFunctionFieldFullC jqModC_mem_full modularFunctionFieldC_le_full coeffMap_qExpand modularUnitSeries_mem_modularFunctionFieldFull frobOnPlacesGeomLevel_charLGeomPlaceEquiv_placeInfty eq_charLGeomPlaceOfPoint_of_ord_pos finrank_adjoin_coeffEmb_modularUnitSeries_inv hasPrincipalDivisors_modularFunctionFieldBar_unconditional isCusp_iff_ord_neg eq_cuspInftyBar_or_eq_cuspZeroBar isCusp_cuspInftyBar isCusp_cuspZeroBar ord_cuspInftyBar_coeffEmb_modularUnitSeries ord_cuspZeroBar_coeffEmb_modularUnitSeries ord_coeffEmb_modularUnitSeries_of_not_isCusp ord_cuspInftyBar_coeffEmb_jq ord_cuspInftyBar_coeffEmb_qExpand frickeInvolutionBar_frickeInvolutionBar frickeInvolutionBar_coeffEmb_qExpand exists_isFrickeAutFull_of_neZero jWidth jWidth_eq_one_or map_intCast_pow_char_eq_qExpand delta_pow_mul_prod_jqModC_sub_pow_eq_one zero_mem_ssJSet_of_lt_five ssJSet_finite pow_q_sq_eq_self_of_mem_ssJSet restrictAlong_heckeAlphaBar_frickeInvolutionBar_smul restrictAlong_heckeBetaBar_frickeInvolutionBar_smul frickeInvolutionBar_coeffEmb_modularUnitSeries isCurveOver_modularFunctionFieldBar isCurveOver_modularFunctionFieldFullC"
p2m_open "ModularCurve~coeffMap_injective"

theorem n1N_ratFuncEquivCharLOneC_X (K : Type*) [Field K] :
    ratFuncEquivCharLOneC K RatFunc.X = ⟨jqModC K, jqModC_mem K 1⟩ := by
  apply Subtype.ext
  simp only [ratFuncEquivCharLOneC, AlgEquiv.trans_apply]
  exact RatFunc.algEquivOfTranscendental_X (f := jqModC K) (h := transcendental_jqModC K)

end ModularCurve

namespace ModularCurve
p2m_export "ModularCurve" "coeffMap coeffMap_coeff coeffMap_single coeffMap_coeffMap coeffMap_congr algebraMap_laurentSeries_eq_single coeffEmb coeffEmb_mem_laurentBaseChange jqModC jqNModC jqModC_rat modularFunctionFieldC jqModC_mem qExpand qExpand_coeff_mul qExpand_coeff_of_not_dvd qExpand_one_apply eisenstein4 dedekindEtaUnit constantCoeff_dedekindEtaUnit dedekindEtaUnitInv dedekindEtaUnit_mul_inv jNum constantCoeff_jNum jq ofPowerSeries_coeff_of_neg ModularPolynomialData jq_mem jqd_mem_full modularFunctionField_le_full deltaSeries deltaSeriesN deltaSeriesN_ne_zero modularUnitSeries qExpand_jqModC_eq_pow frobeniusGeomLevel frobeniusGeomLevel_jq frobOnPlacesGeomLevel mem_frobOnPlacesGeomLevel_iff frobOnPlacesGeomLevel_injective KroneckerCongruence PlaceSpecialization.LevelOneProlongationPair modularFunctionFieldBar PlaceSpecialization heckeAlphaBar coe_heckeAlphaBar heckeBetaBar coe_heckeBetaBar HeckeAlphaBarIntegral HeckeBetaBarIntegral ratFuncEquivCharLOneC charLGeomPlaceEquiv charLGeomPlaceOfPoint charLGeomPlaceOfPoint_injective transcendental_jqModC ssJSet frickeInvolutionBar cuspZeroBar_def isFrickeAutFull_frickeInvolutionFull cuspInftyBar jq_mem_full IsCusp coeffMap_ofPowerSeries coeffMap_jqModC modularFunctionFieldFullC jqModC_mem_full modularFunctionFieldC_le_full coeffMap_qExpand modularUnitSeries_mem_modularFunctionFieldFull frobOnPlacesGeomLevel_charLGeomPlaceEquiv_placeInfty eq_charLGeomPlaceOfPoint_of_ord_pos finrank_adjoin_coeffEmb_modularUnitSeries_inv hasPrincipalDivisors_modularFunctionFieldBar_unconditional isCusp_iff_ord_neg eq_cuspInftyBar_or_eq_cuspZeroBar isCusp_cuspInftyBar isCusp_cuspZeroBar ord_cuspInftyBar_coeffEmb_modularUnitSeries ord_cuspZeroBar_coeffEmb_modularUnitSeries ord_coeffEmb_modularUnitSeries_of_not_isCusp ord_cuspInftyBar_coeffEmb_jq ord_cuspInftyBar_coeffEmb_qExpand frickeInvolutionBar_frickeInvolutionBar frickeInvolutionBar_coeffEmb_qExpand exists_isFrickeAutFull_of_neZero jWidth jWidth_eq_one_or map_intCast_pow_char_eq_qExpand delta_pow_mul_prod_jqModC_sub_pow_eq_one zero_mem_ssJSet_of_lt_five ssJSet_finite pow_q_sq_eq_self_of_mem_ssJSet restrictAlong_heckeAlphaBar_frickeInvolutionBar_smul restrictAlong_heckeBetaBar_frickeInvolutionBar_smul frickeInvolutionBar_coeffEmb_modularUnitSeries isCurveOver_modularFunctionFieldBar isCurveOver_modularFunctionFieldFullC"
namespace PlaceSpecialization
p2m_export "ModularCurve.PlaceSpecialization" "LevelOneProlongationPair jFun jqFun IsCuspidal redFst redSnd IsStrictTypeOne IsStrictTypeTwo sp d0_jN d4 redFst_eq_charLGeomPlaceOfPoint_of_ord_pos redSnd_eq_charLGeomPlaceOfPoint_of_ord_pos redFst_eq_placeInfty_of_forall_ord_le_zero sp_eq_placeInfty_of_forall_ord_le_zero exists_levelOneProlongationPair sp_eq_charLGeomPlaceOfPoint_of_ord_pos red_surjective isAlgClosed"
namespace LevelOneProlongationPair
p2m_export "ModularCurve.PlaceSpecialization.LevelOneProlongationPair" "residue₁ residue₁_apply residue₁_coeffMap redBar ι_coe ι R₁ redBar_residue coeffEmb_modularUnitSeries_mem_integersFst residue_coeffEmb_modularUnitSeries_ne_zero finrank_adjoin_residue_coeffEmb_modularUnitSeries_inv exists_isIntegral_and_residue_eq_of_isIntegral_adjoin_residue_modularUnitSeries_inv"
p2m_open "ModularCurve.PlaceSpecialization.LevelOneProlongationPair ModularCurve.PlaceSpecialization ModularCurve~coeffMap_injective"

open Polynomial

variable {q : ℕ} [Fact q.Prime] {A : ValuationSubring (AlgebraicClosure ℚ)}
  {k : Type*} [Field k] [CharP k q] {red : A →+* k}
  {data : ModularPolynomialData q} {hKr : KroneckerCongruence q data}
  {hα : HeckeAlphaBarIntegral (AlgebraicClosure ℚ) 1 q}
  {hβ : HeckeBetaBarIntegral (AlgebraicClosure ℚ) 1 q}
  {P : PlaceSpecialization A q 1 data hKr k red hα hβ} (R : LevelOneProlongationPair P)

include R in
theorem n1N_charP_residueField : CharP (ResidueField A) q :=
  (RingHom.charP_iff_charP R.redBar q).mpr inferInstance

theorem n1N_coeffMap_subtype_modularUnitSeriesZ :
    coeffMap A.subtype (coeffMap (Int.castRingHom A) (N1Glue.modularUnitSeriesZ (1 * q)))
      = coeffEmb (AlgebraicClosure ℚ) (modularUnitSeries (1 * q)) := by
  rw [coeffMap_coeffMap, N1Glue.coeffEmb_modularUnitSeries_eq]
  exact coeffMap_congr (RingHom.ext_int _ _) _

theorem n1N_residue_uFun_coe (hu : (uFun (q := q)) ∈ R.R₁.integers) :
    ((R.R₁.residue ⟨uFun, hu⟩ : ↥(modularFunctionFieldFullC (ResidueField A) 1)) : LaurentSeries (ResidueField A))
      = ((HahnSeries.ofPowerSeries ℤ (ResidueField A)
          (PowerSeries.map (Int.castRingHom (ResidueField A)) (PowerSeries.X * dedekindEtaUnit))) ^ (q - 1))⁻¹ := by
  haveI : CharP (ResidueField A) q := n1N_charP_residueField R
  have hy : coeffMap A.subtype (coeffMap (Int.castRingHom A) (N1Glue.modularUnitSeriesZ (1 * q)))
      ∈ modularFunctionFieldBar (1 * q) := by
    rw [n1N_coeffMap_subtype_modularUnitSeriesZ]
    exact (uFun (q := q)).2
  obtain ⟨h, hh⟩ := R.residue₁_coeffMap _ hy
  have e : (⟨⟨_, hy⟩, h⟩ : R.R₁.integers) = ⟨uFun, hu⟩ :=
    Subtype.ext (Subtype.ext (n1N_coeffMap_subtype_modularUnitSeriesZ (q := q)))
  rw [← e, hh, coeffMap_coeffMap, coeffMap_congr (RingHom.ext_int _ (Int.castRingHom (ResidueField A))),
    N1Glue.coeffMap_intCast_modularUnitSeriesZ (ResidueField A) (1 * q) q (one_mul q)]

theorem n1N_residue₁_uFun_coe (hu : (uFun (q := q)) ∈ R.R₁.integers) :
    ((R.residue₁ ⟨uFun, hu⟩ : ↥(modularFunctionFieldC k 1)) : LaurentSeries k)
      = ((HahnSeries.ofPowerSeries ℤ k (PowerSeries.map (Int.castRingHom k) (PowerSeries.X * dedekindEtaUnit))) ^ (q - 1))⁻¹ := by
  rw [residue₁_apply, R.ι_coe, n1N_residue_uFun_coe, map_inv₀, map_pow, ← N1Glue.coeffMap_deltaSeriesZ, coeffMap_coeffMap,
    coeffMap_congr (RingHom.ext_int _ (Int.castRingHom k)), N1Glue.coeffMap_deltaSeriesZ]

theorem n1N_uFun_ne_zero : (uFun (q := q) : ↥(modularFunctionFieldBar (1 * q))) ≠ 0 :=
  fun h0 => pinN_uInv_ne_zero (q := q) (by rw [h0, inv_zero])

theorem n1N_residue_uInv (hu : (uFun (q := q)) ∈ R.R₁.integers) (hx : (uFun (q := q))⁻¹ ∈ R.R₁.integers) :
    R.R₁.residue ⟨(uFun (q := q))⁻¹, hx⟩ = (R.R₁.residue ⟨uFun, hu⟩)⁻¹ := by
  have h1 : (⟨(uFun (q := q))⁻¹, hx⟩ : R.R₁.integers) * ⟨uFun, hu⟩ = 1 :=
    Subtype.ext (inv_mul_cancel₀ (n1N_uFun_ne_zero (q := q)))
  have h2 := congrArg R.R₁.residue h1
  rw [map_mul, map_one] at h2
  exact eq_inv_of_mul_eq_one_left h2

private noncomputable def _root_.ModularCurve.PlaceSpecialization.LevelOneProlongationPair.n1N_constHom : A →+* R.R₁.integers :=
  RingHom.codRestrict ((algebraMap (AlgebraicClosure ℚ) ↥(modularFunctionFieldBar (1 * q))).comp A.subtype)
    R.R₁.integers (fun a => (R.R₁.algebraMap_mem_iff (a : AlgebraicClosure ℚ)).mpr a.2)

p2m_export "ModularCurve.PlaceSpecialization.LevelOneProlongationPair" "n1N_constHom"
theorem n1N_residue_constHom (a : A) :
    R.R₁.residue (R.n1N_constHom a) = algebraMap (ResidueField A) _ (IsLocalRing.residue A a) := by
  have h := R.R₁.residue_algebraMap a
  exact h

end ModularCurve.PlaceSpecialization.LevelOneProlongationPair

namespace ModularCurve
p2m_export "ModularCurve" "coeffMap coeffMap_coeff coeffMap_single coeffMap_coeffMap coeffMap_congr algebraMap_laurentSeries_eq_single coeffEmb coeffEmb_mem_laurentBaseChange jqModC jqNModC jqModC_rat modularFunctionFieldC jqModC_mem qExpand qExpand_coeff_mul qExpand_coeff_of_not_dvd qExpand_one_apply eisenstein4 dedekindEtaUnit constantCoeff_dedekindEtaUnit dedekindEtaUnitInv dedekindEtaUnit_mul_inv jNum constantCoeff_jNum jq ofPowerSeries_coeff_of_neg ModularPolynomialData jq_mem jqd_mem_full modularFunctionField_le_full deltaSeries deltaSeriesN deltaSeriesN_ne_zero modularUnitSeries qExpand_jqModC_eq_pow frobeniusGeomLevel frobeniusGeomLevel_jq frobOnPlacesGeomLevel mem_frobOnPlacesGeomLevel_iff frobOnPlacesGeomLevel_injective KroneckerCongruence PlaceSpecialization.LevelOneProlongationPair modularFunctionFieldBar PlaceSpecialization heckeAlphaBar coe_heckeAlphaBar heckeBetaBar coe_heckeBetaBar HeckeAlphaBarIntegral HeckeBetaBarIntegral ratFuncEquivCharLOneC charLGeomPlaceEquiv charLGeomPlaceOfPoint charLGeomPlaceOfPoint_injective transcendental_jqModC ssJSet frickeInvolutionBar cuspZeroBar_def isFrickeAutFull_frickeInvolutionFull cuspInftyBar jq_mem_full IsCusp coeffMap_ofPowerSeries coeffMap_jqModC modularFunctionFieldFullC jqModC_mem_full modularFunctionFieldC_le_full coeffMap_qExpand modularUnitSeries_mem_modularFunctionFieldFull frobOnPlacesGeomLevel_charLGeomPlaceEquiv_placeInfty eq_charLGeomPlaceOfPoint_of_ord_pos finrank_adjoin_coeffEmb_modularUnitSeries_inv hasPrincipalDivisors_modularFunctionFieldBar_unconditional isCusp_iff_ord_neg eq_cuspInftyBar_or_eq_cuspZeroBar isCusp_cuspInftyBar isCusp_cuspZeroBar ord_cuspInftyBar_coeffEmb_modularUnitSeries ord_cuspZeroBar_coeffEmb_modularUnitSeries ord_coeffEmb_modularUnitSeries_of_not_isCusp ord_cuspInftyBar_coeffEmb_jq ord_cuspInftyBar_coeffEmb_qExpand frickeInvolutionBar_frickeInvolutionBar frickeInvolutionBar_coeffEmb_qExpand exists_isFrickeAutFull_of_neZero jWidth jWidth_eq_one_or map_intCast_pow_char_eq_qExpand delta_pow_mul_prod_jqModC_sub_pow_eq_one zero_mem_ssJSet_of_lt_five ssJSet_finite pow_q_sq_eq_self_of_mem_ssJSet restrictAlong_heckeAlphaBar_frickeInvolutionBar_smul restrictAlong_heckeBetaBar_frickeInvolutionBar_smul frickeInvolutionBar_coeffEmb_modularUnitSeries isCurveOver_modularFunctionFieldBar isCurveOver_modularFunctionFieldFullC"
namespace PlaceSpecialization
p2m_export "ModularCurve.PlaceSpecialization" "LevelOneProlongationPair jFun jqFun IsCuspidal redFst redSnd IsStrictTypeOne IsStrictTypeTwo sp d0_jN d4 redFst_eq_charLGeomPlaceOfPoint_of_ord_pos redSnd_eq_charLGeomPlaceOfPoint_of_ord_pos redFst_eq_placeInfty_of_forall_ord_le_zero sp_eq_placeInfty_of_forall_ord_le_zero exists_levelOneProlongationPair sp_eq_charLGeomPlaceOfPoint_of_ord_pos red_surjective isAlgClosed"
namespace LevelOneProlongationPair
p2m_export "ModularCurve.PlaceSpecialization.LevelOneProlongationPair" "residue₁ residue₁_apply residue₁_coeffMap redBar ι_coe ι R₁ redBar_residue coeffEmb_modularUnitSeries_mem_integersFst residue_coeffEmb_modularUnitSeries_ne_zero finrank_adjoin_residue_coeffEmb_modularUnitSeries_inv exists_isIntegral_and_residue_eq_of_isIntegral_adjoin_residue_modularUnitSeries_inv"
p2m_open "ModularCurve.PlaceSpecialization.LevelOneProlongationPair ModularCurve.PlaceSpecialization ModularCurve~coeffMap_injective"

variable {q : ℕ} [Fact q.Prime] {A : ValuationSubring (AlgebraicClosure ℚ)}
  {k : Type*} [Field k] [CharP k q] {red : A →+* k}
  {data : ModularPolynomialData q} {hKr : KroneckerCongruence q data}
  {hα : HeckeAlphaBarIntegral (AlgebraicClosure ℚ) 1 q}
  {hβ : HeckeBetaBarIntegral (AlgebraicClosure ℚ) 1 q}
  {P : PlaceSpecialization A q 1 data hKr k red hα hβ} (R : LevelOneProlongationPair P)

theorem asmN_redBar_surjective : Function.Surjective R.redBar := fun y => by
  obtain ⟨a, rfl⟩ := P.red_surjective y
  exact ⟨IsLocalRing.residue A a, R.redBar_residue a⟩

theorem asmN_iota_algebraMap (c : ResidueField A) :
    R.ι (algebraMap (ResidueField A) ↥(modularFunctionFieldFullC (ResidueField A) 1) c) = algebraMap k ↥(modularFunctionFieldC k 1) (R.redBar c) := by
  apply Subtype.ext
  rw [R.ι_coe]
  show coeffMap R.redBar (algebraMap (ResidueField A) (LaurentSeries (ResidueField A)) c)
    = algebraMap k (LaurentSeries k) (R.redBar c)
  rw [algebraMap_laurentSeries_eq_single, algebraMap_laurentSeries_eq_single, coeffMap_single]

theorem asmN_iota_surjective : Function.Surjective R.ι := by
  intro y
  suffices key : ∀ (z : LaurentSeries k) (hz : z ∈ modularFunctionFieldC k 1),
      (⟨z, hz⟩ : ↥(modularFunctionFieldC k 1)) ∈ R.ι.fieldRange by
    obtain ⟨x, hx⟩ := (RingHom.mem_fieldRange).mp (key y.1 y.2)
    exact ⟨x, hx⟩
  intro z hz
  induction hz using IntermediateField.adjoin_induction with
  | mem x hx =>
      rcases hx with rfl | hx
      · refine (RingHom.mem_fieldRange).mpr ⟨⟨jqModC (ResidueField A), jqModC_mem_full (ResidueField A) 1⟩, ?_⟩
        apply Subtype.ext
        rw [R.ι_coe]
        exact coeffMap_jqModC _
      · rw [Set.mem_singleton_iff] at hx
        subst hx
        refine (RingHom.mem_fieldRange).mpr ⟨⟨jqModC (ResidueField A), jqModC_mem_full (ResidueField A) 1⟩, ?_⟩
        apply Subtype.ext
        rw [R.ι_coe]
        show coeffMap R.redBar (jqModC (ResidueField A)) = jqNModC k 1
        rw [coeffMap_jqModC, jqNModC, qExpand_one_apply]
  | algebraMap c =>
      obtain ⟨c₀, rfl⟩ := asmN_redBar_surjective R c
      refine (RingHom.mem_fieldRange).mpr ⟨algebraMap _ _ c₀, ?_⟩
      rw [asmN_iota_algebraMap]
      rfl
  | add x y hx hy ihx ihy =>
      have e : (⟨x + y, add_mem hx hy⟩ : ↥(modularFunctionFieldC k 1)) = ⟨x, hx⟩ + ⟨y, hy⟩ := rfl
      rw [e]; exact R.ι.fieldRange.add_mem ihx ihy
  | inv x hx ihx =>
      have e : (⟨x⁻¹, inv_mem hx⟩ : ↥(modularFunctionFieldC k 1)) = (⟨x, hx⟩ : ↥(modularFunctionFieldC k 1))⁻¹ := rfl
      rw [e]; exact R.ι.fieldRange.inv_mem ihx
  | mul x y hx hy ihx ihy =>
      have e : (⟨x * y, mul_mem hx hy⟩ : ↥(modularFunctionFieldC k 1)) = ⟨x, hx⟩ * ⟨y, hy⟩ := rfl
      rw [e]; exact R.ι.fieldRange.mul_mem ihx ihy

theorem asmN_exists_place_comap_iota (v' : Place k ↥(modularFunctionFieldC k 1)) :
    ∃ Q : Place (ResidueField A) ↥(modularFunctionFieldFullC (ResidueField A) 1),
      (∀ g, g ∈ Q.toValuationSubring ↔ R.ι g ∈ v'.toValuationSubring) ∧
      (∀ g, Q.ord g = v'.ord (R.ι g)) := by
  letI : Algebra (ResidueField A) ↥(modularFunctionFieldC k 1) := ((algebraMap k ↥(modularFunctionFieldC k 1)).comp R.redBar).toAlgebra
  let v₀ : Place (ResidueField A) ↥(modularFunctionFieldC k 1) :=
    { toValuationSubring := v'.toValuationSubring
      algebraMap_mem' := fun c => v'.algebraMap_mem' (R.redBar c)
      ne_top' := v'.ne_top'
      isPrincipalIdealRing' := v'.isPrincipalIdealRing' }
  let ιe : ↥(modularFunctionFieldFullC (ResidueField A) 1) ≃+* ↥(modularFunctionFieldC k 1) := RingEquiv.ofBijective R.ι ⟨R.ι.injective, asmN_iota_surjective R⟩
  have he : ∀ c, ιe.symm (algebraMap (ResidueField A) ↥(modularFunctionFieldC k 1) c) = algebraMap (ResidueField A) ↥(modularFunctionFieldFullC (ResidueField A) 1) c := by
    intro c
    apply ιe.injective
    rw [RingEquiv.apply_symm_apply]
    show algebraMap k ↥(modularFunctionFieldC k 1) (R.redBar c) = R.ι (algebraMap _ _ c)
    rw [asmN_iota_algebraMap]
  refine ⟨Place.congrRingEquiv ιe.symm he v₀, fun g => ?_, fun g => ?_⟩
  · rw [Place.congrRingEquiv_toValuationSubring, ValuationSubring.mem_comap]
    show ιe.symm.symm g ∈ v'.toValuationSubring ↔ _
    rw [RingEquiv.symm_symm]
    rfl
  · have h := Place.ord_congrRingEquiv ιe.symm he v₀ (R.ι g)
    have e : ιe.symm (R.ι g) = g := ιe.symm_apply_apply g
    rw [e] at h
    exact h

end ModularCurve.PlaceSpecialization.LevelOneProlongationPair

namespace ModularCurve
p2m_export "ModularCurve" "coeffMap coeffMap_coeff coeffMap_single coeffMap_coeffMap coeffMap_congr algebraMap_laurentSeries_eq_single coeffEmb coeffEmb_mem_laurentBaseChange jqModC jqNModC jqModC_rat modularFunctionFieldC jqModC_mem qExpand qExpand_coeff_mul qExpand_coeff_of_not_dvd qExpand_one_apply eisenstein4 dedekindEtaUnit constantCoeff_dedekindEtaUnit dedekindEtaUnitInv dedekindEtaUnit_mul_inv jNum constantCoeff_jNum jq ofPowerSeries_coeff_of_neg ModularPolynomialData jq_mem jqd_mem_full modularFunctionField_le_full deltaSeries deltaSeriesN deltaSeriesN_ne_zero modularUnitSeries qExpand_jqModC_eq_pow frobeniusGeomLevel frobeniusGeomLevel_jq frobOnPlacesGeomLevel mem_frobOnPlacesGeomLevel_iff frobOnPlacesGeomLevel_injective KroneckerCongruence PlaceSpecialization.LevelOneProlongationPair modularFunctionFieldBar PlaceSpecialization heckeAlphaBar coe_heckeAlphaBar heckeBetaBar coe_heckeBetaBar HeckeAlphaBarIntegral HeckeBetaBarIntegral ratFuncEquivCharLOneC charLGeomPlaceEquiv charLGeomPlaceOfPoint charLGeomPlaceOfPoint_injective transcendental_jqModC ssJSet frickeInvolutionBar cuspZeroBar_def isFrickeAutFull_frickeInvolutionFull cuspInftyBar jq_mem_full IsCusp coeffMap_ofPowerSeries coeffMap_jqModC modularFunctionFieldFullC jqModC_mem_full modularFunctionFieldC_le_full coeffMap_qExpand modularUnitSeries_mem_modularFunctionFieldFull frobOnPlacesGeomLevel_charLGeomPlaceEquiv_placeInfty eq_charLGeomPlaceOfPoint_of_ord_pos finrank_adjoin_coeffEmb_modularUnitSeries_inv hasPrincipalDivisors_modularFunctionFieldBar_unconditional isCusp_iff_ord_neg eq_cuspInftyBar_or_eq_cuspZeroBar isCusp_cuspInftyBar isCusp_cuspZeroBar ord_cuspInftyBar_coeffEmb_modularUnitSeries ord_cuspZeroBar_coeffEmb_modularUnitSeries ord_coeffEmb_modularUnitSeries_of_not_isCusp ord_cuspInftyBar_coeffEmb_jq ord_cuspInftyBar_coeffEmb_qExpand frickeInvolutionBar_frickeInvolutionBar frickeInvolutionBar_coeffEmb_qExpand exists_isFrickeAutFull_of_neZero jWidth jWidth_eq_one_or map_intCast_pow_char_eq_qExpand delta_pow_mul_prod_jqModC_sub_pow_eq_one zero_mem_ssJSet_of_lt_five ssJSet_finite pow_q_sq_eq_self_of_mem_ssJSet restrictAlong_heckeAlphaBar_frickeInvolutionBar_smul restrictAlong_heckeBetaBar_frickeInvolutionBar_smul frickeInvolutionBar_coeffEmb_modularUnitSeries isCurveOver_modularFunctionFieldBar isCurveOver_modularFunctionFieldFullC"
p2m_open "ModularCurve~coeffMap_injective"

theorem n1N_ratFuncEquivCharLOneC_algebraMap (K : Type*) [Field K] (p : Polynomial K) :
    ratFuncEquivCharLOneC K (algebraMap (Polynomial K) (RatFunc K) p)
      = Polynomial.aeval (⟨jqModC K, jqModC_mem K 1⟩ : ↥(modularFunctionFieldC K 1)) p := by
  have h1 : algebraMap (Polynomial K) (RatFunc K) p = Polynomial.aeval (RatFunc.X : RatFunc K) p := by
    rw [← RatFunc.algebraMap_X, Polynomial.aeval_algebraMap_apply, Polynomial.aeval_X_left_apply]
  rw [h1]
  change (ratFuncEquivCharLOneC K : RatFunc K →ₐ[K] ↥(modularFunctionFieldC K 1)) (Polynomial.aeval RatFunc.X p) = _
  rw [← Polynomial.aeval_algHom_apply]
  have h2 : (ratFuncEquivCharLOneC K : RatFunc K →ₐ[K] ↥(modularFunctionFieldC K 1)) RatFunc.X = ⟨jqModC K, jqModC_mem K 1⟩ :=
    n1N_ratFuncEquivCharLOneC_X K
  rw [h2]

theorem n1N_coe_aeval_jC (K : Type*) [Field K] (p : Polynomial K) :
    ((Polynomial.aeval (⟨jqModC K, jqModC_mem K 1⟩ : ↥(modularFunctionFieldC K 1)) p :
        ↥(modularFunctionFieldC K 1)) : LaurentSeries K) = Polynomial.aeval (jqModC K) p :=
  (Polynomial.aeval_algHom_apply (modularFunctionFieldC K 1).val
    (⟨jqModC K, jqModC_mem K 1⟩ : ↥(modularFunctionFieldC K 1)) p).symm

theorem n1N_liesOverPrime_of_ringHom {q : ℕ} [Fact q.Prime] {A : ValuationSubring (AlgebraicClosure ℚ)}
    {k : Type*} [Field k] [CharP k q] (red : A →+* k) : A.LiesOverPrime q := by
  have hq : (q : A) ∈ IsLocalRing.maximalIdeal A := by
    rw [IsLocalRing.mem_maximalIdeal, mem_nonunits_iff]
    intro hunit
    have h := hunit.map red
    rw [map_natCast, CharP.cast_eq_zero] at h
    exact not_isUnit_zero h
  have h := (ValuationSubring.coe_mem_nonunits_iff (A := A)).mpr hq
  have e : (((q : A) : AlgebraicClosure ℚ)) = (q : AlgebraicClosure ℚ) := by norm_cast
  rw [e] at h
  exact h

namespace PlaceSpecialization
p2m_export "ModularCurve.PlaceSpecialization" "LevelOneProlongationPair jFun jqFun IsCuspidal redFst redSnd IsStrictTypeOne IsStrictTypeTwo sp d0_jN d4 redFst_eq_charLGeomPlaceOfPoint_of_ord_pos redSnd_eq_charLGeomPlaceOfPoint_of_ord_pos redFst_eq_placeInfty_of_forall_ord_le_zero sp_eq_placeInfty_of_forall_ord_le_zero exists_levelOneProlongationPair sp_eq_charLGeomPlaceOfPoint_of_ord_pos red_surjective isAlgClosed"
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
p2m_export "ModularCurve" "coeffMap coeffMap_coeff coeffMap_single coeffMap_coeffMap coeffMap_congr algebraMap_laurentSeries_eq_single coeffEmb coeffEmb_mem_laurentBaseChange jqModC jqNModC jqModC_rat modularFunctionFieldC jqModC_mem qExpand qExpand_coeff_mul qExpand_coeff_of_not_dvd qExpand_one_apply eisenstein4 dedekindEtaUnit constantCoeff_dedekindEtaUnit dedekindEtaUnitInv dedekindEtaUnit_mul_inv jNum constantCoeff_jNum jq ofPowerSeries_coeff_of_neg ModularPolynomialData jq_mem jqd_mem_full modularFunctionField_le_full deltaSeries deltaSeriesN deltaSeriesN_ne_zero modularUnitSeries qExpand_jqModC_eq_pow frobeniusGeomLevel frobeniusGeomLevel_jq frobOnPlacesGeomLevel mem_frobOnPlacesGeomLevel_iff frobOnPlacesGeomLevel_injective KroneckerCongruence PlaceSpecialization.LevelOneProlongationPair modularFunctionFieldBar PlaceSpecialization heckeAlphaBar coe_heckeAlphaBar heckeBetaBar coe_heckeBetaBar HeckeAlphaBarIntegral HeckeBetaBarIntegral ratFuncEquivCharLOneC charLGeomPlaceEquiv charLGeomPlaceOfPoint charLGeomPlaceOfPoint_injective transcendental_jqModC ssJSet frickeInvolutionBar cuspZeroBar_def isFrickeAutFull_frickeInvolutionFull cuspInftyBar jq_mem_full IsCusp coeffMap_ofPowerSeries coeffMap_jqModC modularFunctionFieldFullC jqModC_mem_full modularFunctionFieldC_le_full coeffMap_qExpand modularUnitSeries_mem_modularFunctionFieldFull frobOnPlacesGeomLevel_charLGeomPlaceEquiv_placeInfty eq_charLGeomPlaceOfPoint_of_ord_pos finrank_adjoin_coeffEmb_modularUnitSeries_inv hasPrincipalDivisors_modularFunctionFieldBar_unconditional isCusp_iff_ord_neg eq_cuspInftyBar_or_eq_cuspZeroBar isCusp_cuspInftyBar isCusp_cuspZeroBar ord_cuspInftyBar_coeffEmb_modularUnitSeries ord_cuspZeroBar_coeffEmb_modularUnitSeries ord_coeffEmb_modularUnitSeries_of_not_isCusp ord_cuspInftyBar_coeffEmb_jq ord_cuspInftyBar_coeffEmb_qExpand frickeInvolutionBar_frickeInvolutionBar frickeInvolutionBar_coeffEmb_qExpand exists_isFrickeAutFull_of_neZero jWidth jWidth_eq_one_or map_intCast_pow_char_eq_qExpand delta_pow_mul_prod_jqModC_sub_pow_eq_one zero_mem_ssJSet_of_lt_five ssJSet_finite pow_q_sq_eq_self_of_mem_ssJSet restrictAlong_heckeAlphaBar_frickeInvolutionBar_smul restrictAlong_heckeBetaBar_frickeInvolutionBar_smul frickeInvolutionBar_coeffEmb_modularUnitSeries isCurveOver_modularFunctionFieldBar isCurveOver_modularFunctionFieldFullC"
namespace PlaceSpecialization
p2m_export "ModularCurve.PlaceSpecialization" "LevelOneProlongationPair jFun jqFun IsCuspidal redFst redSnd IsStrictTypeOne IsStrictTypeTwo sp d0_jN d4 redFst_eq_charLGeomPlaceOfPoint_of_ord_pos redSnd_eq_charLGeomPlaceOfPoint_of_ord_pos redFst_eq_placeInfty_of_forall_ord_le_zero sp_eq_placeInfty_of_forall_ord_le_zero exists_levelOneProlongationPair sp_eq_charLGeomPlaceOfPoint_of_ord_pos red_surjective isAlgClosed"
namespace LevelOneProlongationPair
p2m_export "ModularCurve.PlaceSpecialization.LevelOneProlongationPair" "residue₁ residue₁_apply residue₁_coeffMap redBar ι_coe ι R₁ redBar_residue coeffEmb_modularUnitSeries_mem_integersFst residue_coeffEmb_modularUnitSeries_ne_zero finrank_adjoin_residue_coeffEmb_modularUnitSeries_inv exists_isIntegral_and_residue_eq_of_isIntegral_adjoin_residue_modularUnitSeries_inv"
p2m_open "ModularCurve.PlaceSpecialization.LevelOneProlongationPair ModularCurve.PlaceSpecialization ModularCurve~coeffMap_injective"

open Polynomial

variable {q : ℕ} [Fact q.Prime] {A : ValuationSubring (AlgebraicClosure ℚ)}
  {k : Type*} [Field k] [CharP k q] {red : A →+* k}
  {data : ModularPolynomialData q} {hKr : KroneckerCongruence q data}
  {hα : HeckeAlphaBarIntegral (AlgebraicClosure ℚ) 1 q}
  {hβ : HeckeBetaBarIntegral (AlgebraicClosure ℚ) 1 q}
  {P : PlaceSpecialization A q 1 data hKr k red hα hβ} (R : LevelOneProlongationPair P)

omit R in

theorem n1N_ord_pos_of_mem_nonunits {K F : Type*} [Field K] [Field F] [Algebra K F] (v : Place K F) {y : F}
    (hy : y ∈ v.toValuationSubring.nonunits) (hy0 : y ≠ 0) : 0 < v.ord y := by
  obtain ⟨hmem, hmax⟩ := ValuationSubring.mem_nonunits_iff_exists_mem_maximalIdeal.mp hy
  have h0 : 0 ≤ v.ord y := Place.ord_nonneg_of_mem _ hmem
  rcases h0.lt_or_eq with h | h
  · exact h
  · exfalso
    apply (IsLocalRing.mem_maximalIdeal _).mp hmax
    have hinv : y⁻¹ ∈ v.toValuationSubring :=
      Place.mem_of_ord_nonneg _ (inv_ne_zero hy0) (by rw [Place.ord_inv, ← h, neg_zero])
    exact isUnit_iff_exists_inv.mpr ⟨⟨y⁻¹, hinv⟩, Subtype.ext (mul_inv_cancel₀ hy0)⟩

theorem n1N_uInv_mem (hu : (uFun (q := q)) ∈ R.R₁.integers) (hu0 : R.R₁.residue ⟨uFun, hu⟩ ≠ 0) :
    ((uFun (q := q))⁻¹ : ↥(modularFunctionFieldBar (1 * q))) ∈ R.R₁.integers := by
  obtain ⟨b, hb⟩ := (R.R₁.isUnit_of_residue_ne_zero hu0).exists_right_inv
  have hb' : (uFun (q := q) : ↥(modularFunctionFieldBar (1 * q))) * (b : ↥(modularFunctionFieldBar (1 * q))) = 1 := by
    have := congrArg Subtype.val hb
    exact this
  rw [← eq_inv_of_mul_eq_one_right hb']
  exact b.2

theorem n1N_residue₁_uFun_eq_aeval [IsAlgClosed k] [DecidableEq k] (hu : (uFun (q := q)) ∈ R.R₁.integers)
    (Pk : k[X])
    (hPid : ((HahnSeries.ofPowerSeries ℤ k (PowerSeries.map (Int.castRingHom k) (PowerSeries.X * dedekindEtaUnit))) ^ (q - 1))⁻¹
        = aeval (jqModC k) Pk) :
    R.residue₁ ⟨uFun, hu⟩ = aeval (⟨jqModC k, jqModC_mem k 1⟩ : ↥(modularFunctionFieldC k 1)) Pk := by
  apply Subtype.ext
  rw [n1N_residue₁_uFun_coe, n1N_coe_aeval_jC, ← hPid]

end ModularCurve.PlaceSpecialization.LevelOneProlongationPair

namespace ModularCurve
p2m_export "ModularCurve" "coeffMap coeffMap_coeff coeffMap_single coeffMap_coeffMap coeffMap_congr algebraMap_laurentSeries_eq_single coeffEmb coeffEmb_mem_laurentBaseChange jqModC jqNModC jqModC_rat modularFunctionFieldC jqModC_mem qExpand qExpand_coeff_mul qExpand_coeff_of_not_dvd qExpand_one_apply eisenstein4 dedekindEtaUnit constantCoeff_dedekindEtaUnit dedekindEtaUnitInv dedekindEtaUnit_mul_inv jNum constantCoeff_jNum jq ofPowerSeries_coeff_of_neg ModularPolynomialData jq_mem jqd_mem_full modularFunctionField_le_full deltaSeries deltaSeriesN deltaSeriesN_ne_zero modularUnitSeries qExpand_jqModC_eq_pow frobeniusGeomLevel frobeniusGeomLevel_jq frobOnPlacesGeomLevel mem_frobOnPlacesGeomLevel_iff frobOnPlacesGeomLevel_injective KroneckerCongruence PlaceSpecialization.LevelOneProlongationPair modularFunctionFieldBar PlaceSpecialization heckeAlphaBar coe_heckeAlphaBar heckeBetaBar coe_heckeBetaBar HeckeAlphaBarIntegral HeckeBetaBarIntegral ratFuncEquivCharLOneC charLGeomPlaceEquiv charLGeomPlaceOfPoint charLGeomPlaceOfPoint_injective transcendental_jqModC ssJSet frickeInvolutionBar cuspZeroBar_def isFrickeAutFull_frickeInvolutionFull cuspInftyBar jq_mem_full IsCusp coeffMap_ofPowerSeries coeffMap_jqModC modularFunctionFieldFullC jqModC_mem_full modularFunctionFieldC_le_full coeffMap_qExpand modularUnitSeries_mem_modularFunctionFieldFull frobOnPlacesGeomLevel_charLGeomPlaceEquiv_placeInfty eq_charLGeomPlaceOfPoint_of_ord_pos finrank_adjoin_coeffEmb_modularUnitSeries_inv hasPrincipalDivisors_modularFunctionFieldBar_unconditional isCusp_iff_ord_neg eq_cuspInftyBar_or_eq_cuspZeroBar isCusp_cuspInftyBar isCusp_cuspZeroBar ord_cuspInftyBar_coeffEmb_modularUnitSeries ord_cuspZeroBar_coeffEmb_modularUnitSeries ord_coeffEmb_modularUnitSeries_of_not_isCusp ord_cuspInftyBar_coeffEmb_jq ord_cuspInftyBar_coeffEmb_qExpand frickeInvolutionBar_frickeInvolutionBar frickeInvolutionBar_coeffEmb_qExpand exists_isFrickeAutFull_of_neZero jWidth jWidth_eq_one_or map_intCast_pow_char_eq_qExpand delta_pow_mul_prod_jqModC_sub_pow_eq_one zero_mem_ssJSet_of_lt_five ssJSet_finite pow_q_sq_eq_self_of_mem_ssJSet restrictAlong_heckeAlphaBar_frickeInvolutionBar_smul restrictAlong_heckeBetaBar_frickeInvolutionBar_smul frickeInvolutionBar_coeffEmb_modularUnitSeries isCurveOver_modularFunctionFieldBar isCurveOver_modularFunctionFieldFullC"
p2m_open "ModularCurve~coeffMap_injective"

open Polynomial

theorem n1N_ord_placeInfty_aeval (K : Type*) [Field K] (p : K[X]) (hp : p ≠ 0) :
    letI := Classical.decEq (RatFunc K)
    (charLGeomPlaceEquiv K (AlgebraicCurve.RationalFunctionField.placeInfty K)).ord
      (aeval (⟨jqModC K, jqModC_mem K 1⟩ : ↥(modularFunctionFieldC K 1)) p) = -(p.natDegree : ℤ) := by
  letI := Classical.decEq (RatFunc K)
  rw [← n1N_ratFuncEquivCharLOneC_algebraMap, pinN_ord_charLGeomPlaceEquiv]
  exact AlgebraicCurve.RationalFunctionField.ord_placeInfty_algebraMap hp

end ModularCurve

namespace ModularCurve
p2m_export "ModularCurve" "coeffMap coeffMap_coeff coeffMap_single coeffMap_coeffMap coeffMap_congr algebraMap_laurentSeries_eq_single coeffEmb coeffEmb_mem_laurentBaseChange jqModC jqNModC jqModC_rat modularFunctionFieldC jqModC_mem qExpand qExpand_coeff_mul qExpand_coeff_of_not_dvd qExpand_one_apply eisenstein4 dedekindEtaUnit constantCoeff_dedekindEtaUnit dedekindEtaUnitInv dedekindEtaUnit_mul_inv jNum constantCoeff_jNum jq ofPowerSeries_coeff_of_neg ModularPolynomialData jq_mem jqd_mem_full modularFunctionField_le_full deltaSeries deltaSeriesN deltaSeriesN_ne_zero modularUnitSeries qExpand_jqModC_eq_pow frobeniusGeomLevel frobeniusGeomLevel_jq frobOnPlacesGeomLevel mem_frobOnPlacesGeomLevel_iff frobOnPlacesGeomLevel_injective KroneckerCongruence PlaceSpecialization.LevelOneProlongationPair modularFunctionFieldBar PlaceSpecialization heckeAlphaBar coe_heckeAlphaBar heckeBetaBar coe_heckeBetaBar HeckeAlphaBarIntegral HeckeBetaBarIntegral ratFuncEquivCharLOneC charLGeomPlaceEquiv charLGeomPlaceOfPoint charLGeomPlaceOfPoint_injective transcendental_jqModC ssJSet frickeInvolutionBar cuspZeroBar_def isFrickeAutFull_frickeInvolutionFull cuspInftyBar jq_mem_full IsCusp coeffMap_ofPowerSeries coeffMap_jqModC modularFunctionFieldFullC jqModC_mem_full modularFunctionFieldC_le_full coeffMap_qExpand modularUnitSeries_mem_modularFunctionFieldFull frobOnPlacesGeomLevel_charLGeomPlaceEquiv_placeInfty eq_charLGeomPlaceOfPoint_of_ord_pos finrank_adjoin_coeffEmb_modularUnitSeries_inv hasPrincipalDivisors_modularFunctionFieldBar_unconditional isCusp_iff_ord_neg eq_cuspInftyBar_or_eq_cuspZeroBar isCusp_cuspInftyBar isCusp_cuspZeroBar ord_cuspInftyBar_coeffEmb_modularUnitSeries ord_cuspZeroBar_coeffEmb_modularUnitSeries ord_coeffEmb_modularUnitSeries_of_not_isCusp ord_cuspInftyBar_coeffEmb_jq ord_cuspInftyBar_coeffEmb_qExpand frickeInvolutionBar_frickeInvolutionBar frickeInvolutionBar_coeffEmb_qExpand exists_isFrickeAutFull_of_neZero jWidth jWidth_eq_one_or map_intCast_pow_char_eq_qExpand delta_pow_mul_prod_jqModC_sub_pow_eq_one zero_mem_ssJSet_of_lt_five ssJSet_finite pow_q_sq_eq_self_of_mem_ssJSet restrictAlong_heckeAlphaBar_frickeInvolutionBar_smul restrictAlong_heckeBetaBar_frickeInvolutionBar_smul frickeInvolutionBar_coeffEmb_modularUnitSeries isCurveOver_modularFunctionFieldBar isCurveOver_modularFunctionFieldFullC"
namespace N1Glue
p2m_open "ModularCurve~coeffMap_injective"

open Polynomial

theorem natDegree_ne_zero_of_deltaBar_pow_inv_eq_aeval (q : ℕ) [Fact q.Prime] (K : Type*) [Field K] (P : K[X]) (hP : P.Monic)
    (h : ((ofPowerSeries ℤ K (PowerSeries.map (Int.castRingHom K) (PowerSeries.X * dedekindEtaUnit))) ^ (q - 1))⁻¹
        = aeval (jqModC K) P) :
    P.natDegree ≠ 0 := by
  intro h0
  rw [hP.natDegree_eq_zero] at h0
  rw [h0, map_one, inv_eq_one] at h
  have hc := congrArg (fun s : LaurentSeries K => s.coeff 0) h
  beta_reduce at hc
  have h2 := (Fact.out : q.Prime).two_le
  rw [← coeffMap_deltaSeriesZ, ← map_pow, deltaSeriesZ, mul_pow, HahnSeries.single_pow, one_pow, ← map_pow, map_mul,
    coeffMap_single, map_one, coeffMap_ofPowerSeries, HahnSeries.coeff_single_mul, one_mul, ofPowerSeries_coeff_of_neg,
    HahnSeries.coeff_one] at hc
  · simp at hc
  · simp only [nsmul_eq_mul, mul_one]
    omega

end ModularCurve.N1Glue

p2m_open "ModularCurve~coeffMap_injective" in open _root_.P2MW.S_ModularCurve_PlaceSpecialization_red_eq_zero_of_isCuspidal_of_coeffEmb_modularUnitSeries_inv_sub_algebraMap_mem_nonunits.ModularCurve _root_.ModularCurve.PlaceSpecialization _root_.P2MW.S_ModularCurve_PlaceSpecialization_red_eq_zero_of_isCuspidal_of_coeffEmb_modularUnitSeries_inv_sub_algebraMap_mem_nonunits.ModularCurve.PlaceSpecialization _root_.ModularCurve.PlaceSpecialization.LevelOneProlongationPair _root_.P2MW.S_ModularCurve_PlaceSpecialization_red_eq_zero_of_isCuspidal_of_coeffEmb_modularUnitSeries_inv_sub_algebraMap_mem_nonunits.ModularCurve.PlaceSpecialization.LevelOneProlongationPair AlgebraicCurve IsLocalRing Polynomial in

set_option maxHeartbeats 16000000 in

theorem solution
    {q : ℕ} [Fact q.Prime] {A : ValuationSubring (AlgebraicClosure ℚ)}
    {k : Type*} [Field k] [CharP k q] {red : A →+* k}
    {data : ModularPolynomialData q} {hKr : KroneckerCongruence q data}
    {hα : HeckeAlphaBarIntegral (AlgebraicClosure ℚ) 1 q} {hβ : HeckeBetaBarIntegral (AlgebraicClosure ℚ) 1 q}
    (P : PlaceSpecialization A q 1 data hKr k red hα hβ)
    (W : Place (AlgebraicClosure ℚ) ↥(modularFunctionFieldBar (1 * q))) (hW : P.IsCuspidal W)
    (a : A)
    (ha : ((⟨coeffEmb (AlgebraicClosure ℚ) (modularUnitSeries (1 * q)),
        coeffEmb_mem_laurentBaseChange (AlgebraicClosure ℚ) (modularUnitSeries_mem_modularFunctionFieldFull (1 * q))⟩ :
        ↥(modularFunctionFieldBar (1 * q)))⁻¹
        - algebraMap (AlgebraicClosure ℚ) ↥(modularFunctionFieldBar (1 * q)) (a : AlgebraicClosure ℚ))
          ∈ W.toValuationSubring.nonunits) :
    red a = 0 := by
  classical
  letI := Classical.decEq (RatFunc k)
  letI := Classical.decEq k
  haveI : IsAlgClosed k := P.isAlgClosed
  have hA : A.LiesOverPrime q := n1N_liesOverPrime_of_ringHom red
  obtain ⟨R⟩ := P.exists_levelOneProlongationPair hA
  haveI : CharP (ResidueField A) q := n1N_charP_residueField R
  haveI : IsAlgClosed (ResidueField A) := ValuationSubring.isAlgClosed_residueField_algebraicClosure_rat A
  haveI : IsCurveOver (AlgebraicClosure ℚ) ↥(modularFunctionFieldBar (1 * q)) := isCurveOver_modularFunctionFieldBar (1 * q)
  haveI : IsCurveOver (ResidueField A) ↥(modularFunctionFieldFullC (ResidueField A) 1) :=
    isCurveOver_modularFunctionFieldFullC (ResidueField A) 1

  obtain ⟨hu, -⟩ := coeffEmb_modularUnitSeries_mem_integersFst R
  change (uFun (q := q)) ∈ R.R₁.integers at hu
  have hu0 : R.R₁.residue ⟨uFun, hu⟩ ≠ 0 := residue_coeffEmb_modularUnitSeries_ne_zero R hu
  have hu' : ((uFun (q := q))⁻¹ : ↥(modularFunctionFieldBar (1 * q))) ∈ R.R₁.integers := n1N_uInv_mem R hu hu0
  have hresinv : R.R₁.residue ⟨(uFun (q := q))⁻¹, hu'⟩ = (R.R₁.residue ⟨uFun, hu⟩)⁻¹ := n1N_residue_uInv R hu hu'
  change ((uFun (q := q))⁻¹ : ↥(modularFunctionFieldBar (1 * q))) - algebraMap (AlgebraicClosure ℚ) _ (a : AlgebraicClosure ℚ)
    ∈ W.toValuationSubring.nonunits at ha
  obtain ⟨hm, hmax⟩ := ValuationSubring.mem_nonunits_iff_exists_mem_maximalIdeal.mp ha
  have haW : algebraMap (AlgebraicClosure ℚ) ↥(modularFunctionFieldBar (1 * q)) (a : AlgebraicClosure ℚ) ∈ W.toValuationSubring :=
    W.algebraMap_mem' _
  have huiW : ((uFun (q := q))⁻¹ : ↥(modularFunctionFieldBar (1 * q))) ∈ W.toValuationSubring := by
    have := add_mem hm haW
    rwa [sub_add_cancel] at this

  by_cases hum : (⟨_, huiW⟩ : W.toValuationSubring) ∈ IsLocalRing.maximalIdeal W.toValuationSubring
  · have ham : (⟨algebraMap (AlgebraicClosure ℚ) ↥(modularFunctionFieldBar (1 * q)) (a : AlgebraicClosure ℚ), W.algebraMap_mem' _⟩ : W.toValuationSubring)
        ∈ IsLocalRing.maximalIdeal W.toValuationSubring := by
      have e : (⟨algebraMap (AlgebraicClosure ℚ) ↥(modularFunctionFieldBar (1 * q)) (a : AlgebraicClosure ℚ), W.algebraMap_mem' _⟩ : W.toValuationSubring)
          = ⟨_, huiW⟩ - ⟨_, hm⟩ := Subtype.ext (by push_cast; ring)
      rw [e]; exact Ideal.sub_mem _ hum hmax
    have ha0 : (a : AlgebraicClosure ℚ) = 0 := pinN_eq_zero_of_algebraMap_mem_maximalIdeal W _ ham
    have : a = 0 := Subtype.ext ha0
    rw [this, map_zero]

  have hord0 : W.ord ((uFun (q := q))⁻¹ : ↥(modularFunctionFieldBar (1 * q))) = 0 := by
    have hunit : IsUnit (⟨_, huiW⟩ : W.toValuationSubring) := by
      by_contra h; exact hum ((IsLocalRing.mem_maximalIdeal _).mpr h)
    have h0 := Place.ord_nonneg_of_mem _ huiW
    obtain ⟨b, hb⟩ := hunit.exists_right_inv
    have hb' : ((uFun (q := q))⁻¹ : ↥(modularFunctionFieldBar (1 * q))) * (b : ↥(modularFunctionFieldBar (1 * q))) = 1 :=
      congrArg Subtype.val hb
    have hne : ((uFun (q := q))⁻¹ : ↥(modularFunctionFieldBar (1 * q))) ≠ 0 := inv_ne_zero (n1N_uFun_ne_zero (q := q))
    have hbne : (b : ↥(modularFunctionFieldBar (1 * q))) ≠ 0 := by
      intro h; rw [h, mul_zero] at hb'; exact zero_ne_one hb'
    have h1 := congrArg W.ord hb'
    rw [Place.ord_mul _ hne hbne, Place.ord_one] at h1
    have h2 := Place.ord_nonneg_of_mem _ b.2
    omega
  rcases pinN_uInv_regular_cases (q := q) W (by rw [hord0]) with ⟨hnc, -⟩ | ⟨-, hq1⟩
  swap
  ·
    exfalso
    rw [hord0] at hq1
    have : (2 : ℤ) ≤ ((1 * q : ℕ) : ℤ) := by
      have := (Fact.out : q.Prime).two_le
      push_cast; omega
    omega

  have hjW : (jFun (q := q)) ∈ W.toValuationSubring := by
    have e : (jFun (q := q)) = (⟨coeffEmb (AlgebraicClosure ℚ) jq,
        coeffEmb_mem_laurentBaseChange (AlgebraicClosure ℚ) (jq_mem_full (1 * q))⟩ : ↥(modularFunctionFieldBar (1 * q))) :=
      Subtype.ext rfl
    rw [e]; by_contra h; exact hnc h

  haveI : Module.Finite (AlgebraicClosure ℚ) W.ResidueField := IsCurveOver.finiteResidue W
  haveI : Algebra.IsIntegral (AlgebraicClosure ℚ) W.ResidueField := Algebra.IsIntegral.of_finite _ _
  obtain ⟨ξ, hξ⟩ := (IsAlgClosed.algebraMap_bijective_of_isIntegral (k := AlgebraicClosure ℚ) (K := W.ResidueField)).2
    (IsLocalRing.residue W.toValuationSubring ⟨_, hjW⟩)
  have hjξ : (⟨_, hjW⟩ - ⟨algebraMap (AlgebraicClosure ℚ) ↥(modularFunctionFieldBar (1 * q)) ξ, W.algebraMap_mem' ξ⟩ : W.toValuationSubring)
      ∈ IsLocalRing.maximalIdeal W.toValuationSubring := by
    apply Ideal.Quotient.eq.mp
    show IsLocalRing.residue W.toValuationSubring ⟨_, hjW⟩
      = IsLocalRing.residue W.toValuationSubring ⟨algebraMap (AlgebraicClosure ℚ) ↥(modularFunctionFieldBar (1 * q)) ξ, W.algebraMap_mem' ξ⟩
    rw [← hξ]
    rfl

  have hξA : ξ ∉ A := by
    intro hξA
    have hle := hW ⟨ξ, hξA⟩
    have hne : (jFun (q := q)) - algebraMap (AlgebraicClosure ℚ) ↥(modularFunctionFieldBar (1 * q)) ξ ≠ 0 := by
      intro h0
      rw [sub_eq_zero] at h0
      have hj : (cuspInftyBar (1 * q)).ord (jFun (q := q)) = -1 := by
        have e : (jFun (q := q)) = (⟨coeffEmb (AlgebraicClosure ℚ) jq,
            coeffEmb_mem_laurentBaseChange (AlgebraicClosure ℚ) (jq_mem_full (1 * q))⟩ : ↥(modularFunctionFieldBar (1 * q))) :=
          Subtype.ext rfl
        rw [e]; exact ModularCurve.ord_cuspInftyBar_coeffEmb_jq (1 * q)
      rw [h0] at hj
      by_cases hξ0 : ξ = 0
      · rw [hξ0, map_zero, Place.ord_zero] at hj; omega
      · rw [AlgebraicCurve.ConstantReduction.ord_algebraMap _ hξ0] at hj; omega
    have hpos : 0 < W.ord ((jFun (q := q)) - algebraMap (AlgebraicClosure ℚ) ↥(modularFunctionFieldBar (1 * q)) ξ) :=
      n1N_ord_pos_of_mem_nonunits W (ValuationSubring.mem_nonunits_iff_exists_mem_maximalIdeal.mpr ⟨_, hjξ⟩) hne
    exact absurd hle (not_le.mpr (by exact_mod_cast hpos))
  have hξ0 : ξ ≠ 0 := fun h => hξA (by rw [h]; exact zero_mem _)
  have hξiA : ξ⁻¹ ∈ A := (A.mem_or_inv_mem ξ).resolve_left hξA
  have hξim : (⟨ξ⁻¹, hξiA⟩ : A) ∈ IsLocalRing.maximalIdeal A := by
    rw [IsLocalRing.mem_maximalIdeal, mem_nonunits_iff]
    intro hunit
    obtain ⟨c, hc⟩ := hunit.exists_right_inv
    apply hξA
    have h1 : (ξ⁻¹ * (c : AlgebraicClosure ℚ)) = 1 := congrArg Subtype.val hc
    have : (c : AlgebraicClosure ℚ) = ξ := by
      have := congrArg (fun t => ξ * t) h1
      simp only [mul_one] at this
      rwa [← mul_assoc, mul_inv_cancel₀ hξ0, one_mul] at this
    rw [← this]; exact c.2

  obtain ⟨Pk, hPkmonic, hroots, hPkid⟩ := N1Glue.exists_monic_deltaBar_pow_inv_eq_aeval q k
  have hū_eq : R.residue₁ ⟨uFun, hu⟩ = aeval (⟨jqModC k, jqModC_mem k 1⟩ : ↥(modularFunctionFieldC k 1)) Pk :=
    n1N_residue₁_uFun_eq_aeval R hu Pk hPkid
  have hPk0 : Pk ≠ 0 := hPkmonic.ne_zero
  have hPkdeg : Pk.natDegree ≠ 0 := N1Glue.natDegree_ne_zero_of_deltaBar_pow_inv_eq_aeval q k Pk hPkmonic hPkid
  obtain ⟨Qi, -, hQiord⟩ := asmN_exists_place_comap_iota R (charLGeomPlaceEquiv k (RationalFunctionField.placeInfty k))
  have hordinf : (charLGeomPlaceEquiv k (RationalFunctionField.placeInfty k)).ord (R.residue₁ ⟨uFun, hu⟩) = -(Pk.natDegree : ℤ) := by
    rw [hū_eq]
    exact n1N_ord_placeInfty_aeval k Pk hPk0
  have hQi_inv : Qi.ord (R.R₁.residue ⟨(uFun (q := q))⁻¹, hu'⟩) = (Pk.natDegree : ℤ) := by
    rw [hQiord, hresinv, map_inv₀, Place.ord_inv, ← residue₁_apply, hordinf, neg_neg]
  have hx_tr : Transcendental (ResidueField A) (R.R₁.residue ⟨(uFun (q := q))⁻¹, hu'⟩) :=
    Place.transcendental_of_ord_ne_zero Qi (by rw [hQi_inv]; exact_mod_cast hPkdeg)
  have hq2 := (Fact.out : q.Prime).two_le
  have hdeg_down : Module.finrank (IntermediateField.adjoin (ResidueField A)
      ({(R.R₁.residue ⟨uFun, hu⟩ : ↥(modularFunctionFieldFullC (ResidueField A) 1))⁻¹} :
        Set ↥(modularFunctionFieldFullC (ResidueField A) 1))) ↥(modularFunctionFieldFullC (ResidueField A) 1) = q - 1 :=
    finrank_adjoin_residue_coeffEmb_modularUnitSeries_inv R hu
  have hdeg : Module.finrank (IntermediateField.adjoin (AlgebraicClosure ℚ)
        ({(((⟨(uFun (q := q))⁻¹, hu'⟩ : R.R₁.integers) : ↥(modularFunctionFieldBar (1 * q))))} : Set ↥(modularFunctionFieldBar (1 * q))))
        ↥(modularFunctionFieldBar (1 * q))
      = Module.finrank (IntermediateField.adjoin (ResidueField A)
          ({R.R₁.residue ⟨(uFun (q := q))⁻¹, hu'⟩} : Set ↥(modularFunctionFieldFullC (ResidueField A) 1)))
          ↥(modularFunctionFieldFullC (ResidueField A) 1) := by
    rw [hresinv, hdeg_down]
    exact ModularCurve.finrank_adjoin_coeffEmb_modularUnitSeries_inv (q := q)
  have hfin : 0 < Module.finrank (IntermediateField.adjoin (ResidueField A)
          ({R.R₁.residue ⟨(uFun (q := q))⁻¹, hu'⟩} : Set ↥(modularFunctionFieldFullC (ResidueField A) 1)))
          ↥(modularFunctionFieldFullC (ResidueField A) 1) := by
    rw [hresinv, hdeg_down]
    omega
  have hchart := exists_isIntegral_and_residue_eq_of_isIntegral_adjoin_residue_modularUnitSeries_inv R hu'
  obtain ⟨Q, hQ, -⟩ := RegularProlongation.existsUnique_place_forall_residue_sub_mem_nonunits A R.R₁
    ⟨(uFun (q := q))⁻¹, hu'⟩ hx_tr hfin hdeg hchart W ⟨a, ha⟩

  obtain ⟨hj, hjres⟩ := pinN_exists_jFun_mem_integers₁ R
  set h : ↥(modularFunctionFieldBar (1 * q)) :=
    algebraMap (AlgebraicClosure ℚ) ↥(modularFunctionFieldBar (1 * q)) ξ⁻¹ * ((jFun (q := q)) * (uFun (q := q))⁻¹) with hh_def
  have hhR : h ∈ R.R₁.integers := mul_mem ((R.R₁.algebraMap_mem_iff ξ⁻¹).mpr hξiA) (mul_mem hj hu')
  have hhint : IsIntegral (Algebra.adjoin (AlgebraicClosure ℚ)
      {(((⟨(uFun (q := q))⁻¹, hu'⟩ : R.R₁.integers) : ↥(modularFunctionFieldBar (1 * q))))}) ((⟨h, hhR⟩ : R.R₁.integers) : ↥(modularFunctionFieldBar (1 * q))) := by
    show IsIntegral _ h
    rw [hh_def]
    refine IsIntegral.mul ?_ ?_
    · exact isIntegral_algebraMap (A := ↥(modularFunctionFieldBar (1 * q)))
        (x := algebraMap (AlgebraicClosure ℚ) (Algebra.adjoin (AlgebraicClosure ℚ)
          {(((⟨(uFun (q := q))⁻¹, hu'⟩ : R.R₁.integers) : ↥(modularFunctionFieldBar (1 * q))))}) ξ⁻¹)
    · have := isIntegral_adjoin_uInv_jFun_mul (q := q)
      rwa [pow_one] at this
  have hhval : ((⟨h, hhR⟩ : R.R₁.integers) : ↥(modularFunctionFieldBar (1 * q)))
      - algebraMap (AlgebraicClosure ℚ) ↥(modularFunctionFieldBar (1 * q)) (a : AlgebraicClosure ℚ) ∈ W.toValuationSubring.nonunits := by
    have hξW : algebraMap (AlgebraicClosure ℚ) ↥(modularFunctionFieldBar (1 * q)) ξ⁻¹ ∈ W.toValuationSubring := W.algebraMap_mem' _
    have hprod : (⟨_, hξW⟩ * ⟨_, huiW⟩ * (⟨_, hjW⟩ - ⟨algebraMap (AlgebraicClosure ℚ) ↥(modularFunctionFieldBar (1 * q)) ξ, W.algebraMap_mem' ξ⟩)
        + (⟨_, huiW⟩ - ⟨_, haW⟩) : W.toValuationSubring) ∈ IsLocalRing.maximalIdeal W.toValuationSubring := by
      refine Ideal.add_mem _ (Ideal.mul_mem_left _ _ hjξ) ?_
      have e : (⟨_, huiW⟩ - ⟨_, haW⟩ : W.toValuationSubring) = ⟨_, hm⟩ := Subtype.ext rfl
      rw [e]; exact hmax
    refine ValuationSubring.mem_nonunits_iff_exists_mem_maximalIdeal.mpr ⟨?_, ?_⟩
    · have := (⟨_, hξW⟩ * ⟨_, huiW⟩ * (⟨_, hjW⟩ - ⟨algebraMap (AlgebraicClosure ℚ) ↥(modularFunctionFieldBar (1 * q)) ξ, W.algebraMap_mem' ξ⟩)
        + (⟨_, huiW⟩ - ⟨_, haW⟩) : W.toValuationSubring).2
      convert this using 1
      show h - algebraMap (AlgebraicClosure ℚ) ↥(modularFunctionFieldBar (1 * q)) (a : AlgebraicClosure ℚ)
        = algebraMap (AlgebraicClosure ℚ) ↥(modularFunctionFieldBar (1 * q)) ξ⁻¹ * ((uFun (q := q))⁻¹ : ↥(modularFunctionFieldBar (1 * q)))
            * ((jFun (q := q)) - algebraMap (AlgebraicClosure ℚ) ↥(modularFunctionFieldBar (1 * q)) ξ)
          + (((uFun (q := q))⁻¹ : ↥(modularFunctionFieldBar (1 * q))) - algebraMap (AlgebraicClosure ℚ) ↥(modularFunctionFieldBar (1 * q)) (a : AlgebraicClosure ℚ))
      rw [hh_def]
      have hξξ : algebraMap (AlgebraicClosure ℚ) ↥(modularFunctionFieldBar (1 * q)) ξ⁻¹ * algebraMap (AlgebraicClosure ℚ) ↥(modularFunctionFieldBar (1 * q)) ξ = 1 := by
        rw [← map_mul, inv_mul_cancel₀ hξ0, map_one]
      linear_combination ((uFun (q := q))⁻¹ : ↥(modularFunctionFieldBar (1 * q))) * hξξ
    · convert hprod using 1
      apply Subtype.ext
      show h - algebraMap (AlgebraicClosure ℚ) ↥(modularFunctionFieldBar (1 * q)) (a : AlgebraicClosure ℚ)
        = algebraMap (AlgebraicClosure ℚ) ↥(modularFunctionFieldBar (1 * q)) ξ⁻¹ * ((uFun (q := q))⁻¹ : ↥(modularFunctionFieldBar (1 * q)))
            * ((jFun (q := q)) - algebraMap (AlgebraicClosure ℚ) ↥(modularFunctionFieldBar (1 * q)) ξ)
          + (((uFun (q := q))⁻¹ : ↥(modularFunctionFieldBar (1 * q))) - algebraMap (AlgebraicClosure ℚ) ↥(modularFunctionFieldBar (1 * q)) (a : AlgebraicClosure ℚ))
      rw [hh_def]
      have hξξ : algebraMap (AlgebraicClosure ℚ) ↥(modularFunctionFieldBar (1 * q)) ξ⁻¹ * algebraMap (AlgebraicClosure ℚ) ↥(modularFunctionFieldBar (1 * q)) ξ = 1 := by
        rw [← map_mul, inv_mul_cancel₀ hξ0, map_one]
      linear_combination ((uFun (q := q))⁻¹ : ↥(modularFunctionFieldBar (1 * q))) * hξξ
  have hQh := hQ ⟨h, hhR⟩ hhint a hhval

  have hres0 : R.R₁.residue ⟨h, hhR⟩ = 0 := by
    have e : (⟨h, hhR⟩ : R.R₁.integers) = R.n1N_constHom ⟨ξ⁻¹, hξiA⟩ * (⟨jFun, hj⟩ * ⟨(uFun (q := q))⁻¹, hu'⟩) := Subtype.ext rfl
    rw [e, map_mul, n1N_residue_constHom, (IsLocalRing.residue_eq_zero_iff _).mpr hξim, map_zero, zero_mul]
  rw [hres0, zero_sub] at hQh
  have hneg := (ValuationSubring.mem_nonunits_iff_exists_mem_maximalIdeal.mp hQh)
  obtain ⟨hmemQ, hmaxQ⟩ := hneg
  have hposmem : (⟨algebraMap (ResidueField A) ↥(modularFunctionFieldFullC (ResidueField A) 1) (IsLocalRing.residue A a), Q.algebraMap_mem' _⟩ : Q.toValuationSubring)
      ∈ IsLocalRing.maximalIdeal Q.toValuationSubring := by
    have e : (⟨algebraMap (ResidueField A) ↥(modularFunctionFieldFullC (ResidueField A) 1) (IsLocalRing.residue A a), Q.algebraMap_mem' _⟩ : Q.toValuationSubring)
        = -⟨_, hmemQ⟩ := Subtype.ext (by push_cast; ring)
    rw [e]; exact (IsLocalRing.maximalIdeal Q.toValuationSubring).neg_mem hmaxQ
  have hra : IsLocalRing.residue A a = 0 := pinN_eq_zero_of_algebraMap_mem_maximalIdeal Q _ hposmem
  rw [← R.redBar_residue a, hra, map_zero]

end
