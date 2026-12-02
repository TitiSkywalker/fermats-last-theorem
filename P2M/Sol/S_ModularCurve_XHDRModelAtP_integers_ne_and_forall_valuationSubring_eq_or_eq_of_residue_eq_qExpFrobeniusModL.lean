import Mathlib
import Definitions.Def_ModularCurve_XHDRModelAtP
import Definitions.Def_ModularCurve_JHNeronObjectAtP
import Definitions.Def_ModularCurve_JHPlaceSpecialization
import Definitions.Def_ModularCurve_ComponentGroup
import Definitions.Def_AlgebraicCurve_RegularProlongation
import Definitions.Def_AlgebraicCurve_IsCurveOver
import Theorems.Thm_ModularCurve_JHPlaceSpecialization_ProlongationDatum_integers_fst_isGeneric_and_forall_exists_valuation_sub_alpha_lt_one
import Theorems.Thm_ModularCurve_XHDRModelAtP_integers_snd_isGeneric_and_forall_exists_valuation_alpha_sub_pow_lt_one_of_residue_eq_qExpFrobeniusModL
import Theorems.Thm_ModularCurve_JHPlaceSpecialization_ProlongationDatum_not_integers_le_integers_and_not_integers_le_integers
import Theorems.Thm_ModularCurve_JHPlaceSpecialization_ProlongationDatum_finrank_adjoin_residue_add_finrank_adjoin_residue_eq_finrank_adjoin
import Theorems.Thm_AlgebraicCurve_RegularProlongation_exists_eq_integers_of_forall_mem_adjoin_iff_of_sum_finrank_eq
import Theorems.Thm_ModularCurve_exists_algHom_xHFunctionFieldBar_div_infSubgroup_isIntegral_and_coe_eq
import Theorems.Thm_ModularCurve_transcendental_jqModC
import Theorems.Thm_AlgebraicCurve_finiteDimensional_adjoin_of_transcendental
import Theorems.Thm_AlgebraicCurve_IsCurveOver_exists_separating_transcendental
import Theorems.Thm_ModularCurve_isCurveOver_and_essFiniteType_laurentBaseChange_xHFunctionField
import P2M.Util
namespace P2MW.S_ModularCurve_XHDRModelAtP_integers_ne_and_forall_valuationSubring_eq_or_eq_of_residue_eq_qExpFrobeniusModL
attribute [-instance] AlgebraicCurve.Place.instIsPrimeCenter AlgebraicCurve.Place.instIsFractionRingIntegralClosureAt AlgebraicCurve.Place.instIsTorsionFreeSubtypeMemValuationSubringToValuationSubringIntegralClosureAt AlgebraicCurve.Place.instIsDedekindDomainIntegralClosureAt AlgebraicCurve.Place.instFiniteSubtypeMemValuationSubringToValuationSubringIntegralClosureAt ModularCurve.PhiGen.instNeZeroPhiGenCosetA ModularCurve.instIsElliptic_tateBase ModularCurve.instIsElliptic_tateLaurent ModularCurve.KatzGamma0Form.instModule ModularCurve.KatzGamma0Form.instZero ModularCurve.KatzLevelPForm.instSMul ModularCurve.KatzGamma0Form.instAdd ModularCurve.KatzLevelPForm.instAddCommGroup ModularCurve.KatzGamma0Form.instNeg ModularCurve.KatzGamma0Form.instAddCommGroup ModularCurve.KatzLevelPForm.instAdd ModularCurve.KatzLevelPForm.instSub ModularCurve.KatzLevelPForm.instNeg ModularCurve.KatzGamma0Form.instSMul ModularCurve.KatzGamma0Form.instSub ModularCurve.KatzLevelPForm.instZero ModularCurve.KatzLevelPForm.instModule KatzModularForm.instAddCommGroup KatzModularForm.instSub KatzModularForm.instZero KatzModularForm.instModule KatzModularForm.instAdd KatzModularForm.instNeg KatzModularForm.instSMul WeierstrassCurve.instIsEllipticBaseChange WeierstrassCurve.Univ.Affine.instAddGroupPointFieldBaseChangeMvPolynomialCoeffIntCurve WeierstrassCurve.Univ.instIsEllipticFieldPointedCurve WeierstrassCurve.Univ.instCommRingPoly ModularCurve.instFiniteProjectiveLine ModularCurve.unimodularRowSetoid WeierstrassCurve.Affine.instIsScalarTowerPolynomialRatFuncFunctionField_definitions WeierstrassCurve.Affine.instAlgebraRatFuncFunctionField_definitions WeierstrassCurve.Affine.instIsScalarTowerRatFuncFunctionField_definitions WeierstrassCurve.Affine.CoordinateRing.moduleFinite WeierstrassCurve.Affine.instDecidableEqFunctionField
attribute [-instance] WeierstrassCurve.Affine.CoordinateRing.isIntegral WeierstrassCurve.VeluQuotientJGates.instIsElliptic27a4 GaloisRep.ratLocalizedAt.span_isPrime GaloisRep.instAlgebraRatLocalizedAtZMod AlgebraicCurve.RationalFunctionField.instNontrivialSubtypeUnitsWithZeroMultiplicativeIntMemSubgroupValueGroupRatFuncValuationInftyValuation_definitions
attribute [-simp] ModularCurve.baseAut_x1ArithFrobC_apply ModularCurve.coe_qExpCoeffRingAut_apply ModularCurve.qExpCoeffSemilinearAutHom_apply ModularCurve.baseAut_x1x0ArithFrobC_apply ModularCurve.baseAut_qExpArithFrobC_apply ModularCurve.baseAut_qExpCoeffSemilinearAut ModularCurve.toRingAut_qExpCoeffSemilinearAut ModularCurve.toRingAut_coeffSemilinearAut ModularCurve.baseAut_arithFrobC_apply ModularCurve.coe_coeffRingAut_apply ModularCurve.baseAut_coeffSemilinearAut WeierstrassCurve.reducePoint_zero WeierstrassCurve.Affine.Point.galoisRep_apply AlgebraicCurve.Place.placeOfPrime_toValuationSubring AlgebraicCurve.Place.mem_fiberOver AlgebraicCurve.Place.fiberEquiv_symm_apply AlgebraicCurve.Place.fiberEquiv_apply AlgebraicCurve.Place.centerHeightOneSpectrum_asIdeal ModularCurve.evalAtJqN_X ModularCurve.qTwistFun_coeff ModularCurve.swapBivar_C_X ModularCurve.PhiGen.cosetA_succ ModularCurve.qTwist_coeff ModularCurve.PhiGen.cosetB_zero ModularCurve.PhiGen.cosetA_zero ModularCurve.qTwist_single ModularCurve.swapBivar_X ModularCurve.aeval_toRingHom_X ModularCurve.PhiGen.cosetB_succ ModularCurve.tateUnivCurve_a₂ ModularCurve.tateUnivCurve_a₃ ModularCurve.tateUnivCurve_a₆ ModularCurve.nonToricPoint_fst ModularCurve.toricPoint_snd ModularCurve.tateUnivCurve_a₁ ModularCurve.nonToricPoint_snd ModularCurve.tateUnivCurve_a₄ ModularCurve.toricPoint_fst ModularCurve.tateLaurent_a₆ ModularCurve.tatePowerSeries_a₄
attribute [-simp] ModularCurve.tatePowerSeries_a₆ ModularCurve.tateLaurent_a₄ ModularCurve.tatePowerSeries_a₁ ModularCurve.tatePowerSeries_a₂ ModularCurve.tatePowerSeries_a₃ ModularCurve.cuspData_yP ModularCurve.qTwistAlgHom_apply ModularCurve.cuspData_yQ ModularCurve.cuspData_xP ModularCurve.cuspData_xQ ModularCurve.val_cyclZeta ModularCurve.cuspShift_one ModularCurve.cuspShift_zero ModularCurve.LevelPData.mk.sizeOf_spec ModularCurve.KatzLevelPForm.neg_toFun ModularCurve.LevelP.coe_swapW ModularCurve.KatzLevelPForm.swap_swap KatzModularForm.pullbackLevelP_toFun ModularCurve.LevelPData.swap_xQ KatzModularForm.pullbackLevelP_zero ModularCurve.LevelPData.map_yP ModularCurve.KatzLevelPForm.swap_neg ModularCurve.KatzGamma0Form.toKatzLevelPForm_sub ModularCurve.KatzLevelPForm.swap_add KatzModularForm.swap_pullbackLevelP ModularCurve.KatzGamma0Form.toKatzLevelPForm_add ModularCurve.KatzLevelPForm.swap_smul ModularCurve.LevelPData.map_yQ ModularCurve.KatzLevelPForm.mk.injEq ModularCurve.KatzLevelPForm.zero_toFun KatzModularForm.pullbackLevelP_smul ModularCurve.LevelPData.swap_xP ModularCurve.KatzGamma0Form.toKatzLevelPForm_mul ModularCurve.KatzGamma0Form.toKatzLevelPForm_neg ModularCurve.LevelPData.variableChange_xQ KatzModularForm.pullbackGamma0_toKatzLevelPForm ModularCurve.KatzLevelPForm.mk.sizeOf_spec ModularCurve.KatzLevelPForm.swap_zero ModularCurve.LevelP.coe_unipotentU ModularCurve.KatzLevelPForm.mul_toFun
attribute [-simp] ModularCurve.LevelPData.variableChange_yP ModularCurve.LevelPData.mk.injEq ModularCurve.KatzLevelPForm.sub_toFun ModularCurve.LevelPData.variableChange_xP ModularCurve.KatzLevelPForm.smul_toFun ModularCurve.LevelPData.swap_yP ModularCurve.LevelPData.map_xP ModularCurve.LevelPData.swap_swap ModularCurve.LevelPData.swap_yQ ModularCurve.KatzGamma0Form.toKatzLevelPForm_zero ModularCurve.KatzGamma0Form.mk.injEq ModularCurve.KatzLevelPForm.swap_toFun KatzModularForm.pullbackLevelP_add ModularCurve.KatzGamma0Form.mk.sizeOf_spec ModularCurve.LevelPData.variableChange_yQ ModularCurve.KatzLevelPForm.swap_sub ModularCurve.KatzGamma0Form.toKatzLevelPForm_smul ModularCurve.LevelPData.map_xQ ModularCurve.KatzLevelPForm.add_toFun KatzModularForm.c₆_toFun KatzModularForm.neg_toFun KatzModularForm.mul_toFun KatzModularForm.qExpansion_neg KatzModularForm.discr_toFun KatzModularForm.qExpansion_sub KatzModularForm.qExpansion_add KatzModularForm.qExpansion_mul KatzModularForm.zero_toFun KatzModularForm.mk.injEq KatzModularForm.qExpansion_smul KatzModularForm.smul_toFun KatzModularForm.add_toFun KatzModularForm.sub_toFun KatzModularForm.c₄_toFun KatzModularForm.qExpansion_zero KatzModularForm.mk.sizeOf_spec TateCurve.tateTorsionPoint_zero_zero TateCurve.cauchyMulInt_zero TateCurve.cauchyMulInt3_zero TateCurve.tent_one
attribute [-simp] TateCurve.Gz_zero TateCurve.cauchyMulInt_one TateCurve.tent_zero TateCurve.Fz_zero TateCurve.xCoeffFull_succ TateCurve.a₆Coeff_zero TateCurve.a₄Coeff_succ TateCurve.a₄Coeff_zero TateCurve.cauchyMul_zero TateCurve.a₆Coeff_succ TateCurve.yCoeffFull_succ TateCurve.xCoeffFull_zero TateCurve.yCoeffFull_zero TateCurve.yfun_zero TateCurve.xfun_zero TateCurve.yTerm_zero TateCurve.xTerm_zero TateCurve.curve_a₂ TateCurve.b_one TateCurve.curve_a₁ TateCurve.term_zero TateCurve.curve_a₆ TateCurve.curve_a₄ TateCurve.curve_a₃ FLT.DivisorConvolution.sigma_zero_right FLT.DivisorConvolution.sigma_one_right FLT.DivisorConvolution.sigmaConv_one FLT.DivisorConvolution.sigmaConv_zero WeierstrassCurve.Affine.Point.netCol_one WeierstrassCurve.Affine.Point.xOrZero_zero WeierstrassCurve.Affine.Point.netPairing_zero_right WeierstrassCurve.Affine.Point.netW20_some WeierstrassCurve.Affine.Point.netCol_zero WeierstrassCurve.Affine.Point.netPairing_zero_left WeierstrassCurve.Affine.Point.xOrZero_some WeierstrassCurve.Affine.Point.netW20_zero compl₂EDSAux_neg_two compl₂EDSAux_zero WeierstrassCurve.ωe_zero WeierstrassCurve.Univ.pointedCurve_a₁
attribute [-simp] WeierstrassCurve.Univ.polyToField_polynomial WeierstrassCurve.Coeff.A₁.sizeOf_spec compl₂EDS_zero compl₂EDS_one WeierstrassCurve.Univ.Affine.smulY_zero Param.C.sizeOf_spec EllSequence.redInvarDenom_zero compl₂EDSAux_two compl₂EDSAux_neg_one compl₂EDSAux_one WeierstrassCurve.Coeff.A₆.sizeOf_spec WeierstrassCurve.ψc_neg WeierstrassCurve.Univ.Affine.smulY_one WeierstrassCurve.Univ.Affine.smulX_one WeierstrassCurve.Coeff.A₂.sizeOf_spec WeierstrassCurve.Univ.pointedCurve_a₄ compl₂EDS_neg WeierstrassCurve.Univ.pointedCurve_a₃ EllSequence.redInvarDenom_two WeierstrassCurve.Univ.pointedCurve_a₆ Param.D.sizeOf_spec WeierstrassCurve.ωe_one WeierstrassCurve.Univ.Affine.smulX_zero WeierstrassCurve.Coeff.A₃.sizeOf_spec EllSequence.redInvarDenom_one WeierstrassCurve.Coeff.A₄.sizeOf_spec WeierstrassCurve.Univ.pointedCurve_a₂ Param.B.sizeOf_spec compl₂EDS_two WeierstrassCurve.twoVeluCurve_a₁ WeierstrassCurve.twoVeluCurve_a₂ WeierstrassCurve.twoVeluCurve_a₃ WeierstrassCurve.xVeluCurve_a₃ WeierstrassCurve.xVeluCurve_a₂ WeierstrassCurve.xVeluCurve_a₁ WeierstrassCurve.veluWSum_empty WeierstrassCurve.veluQuotient_a₁ WeierstrassCurve.veluQuotient_a₃ WeierstrassCurve.veluQuotient_empty WeierstrassCurve.veluTSum_empty
attribute [-simp] WeierstrassCurve.veluQuotient_a₂ WeierstrassCurve.veluQuotient2_a₂ WeierstrassCurve.veluQuotient2_a₃ WeierstrassCurve.veluQuotient2_a₁ WeierstrassCurve.veluPointMap2_zero WeierstrassCurve.Affine.Point.coordsOrZero_some WeierstrassCurve.Affine.Point.coordsOrZero_zero WeierstrassCurve.veluY_empty WeierstrassCurve.veluX_empty WeierstrassCurve.map_veluU WeierstrassCurve.map_veluT WeierstrassCurve.map_veluW WeierstrassCurve.map_veluGy WeierstrassCurve.map_veluGx WeierstrassCurve.map_veluWSum_singleton WeierstrassCurve.map_veluTSum_singleton WeierstrassCurve.veluPointMap3_zero WeierstrassCurve.vcInvEmbedding_apply ModularCurve.ProjectiveLine.map_mk WeierstrassCurve.Affine.ratFuncToFunctionField_algebraMap WeierstrassCurve.Affine.pointHom_mk_C_C WeierstrassCurve.Affine.Point.yc_some WeierstrassCurve.Affine.Point.xc_some WeierstrassCurve.Affine.pointPull_algebraMap WeierstrassCurve.Affine.pointHom_mk_C_X WeierstrassCurve.Affine.pointHom_mk_Y WeierstrassCurve.Affine.placeOf_asIdeal PeriodPair.weierstrassCurve_a₆ PeriodPair.weierstrassCurve_a₃ PeriodPair.weierstrassCurve_a₁ PeriodPair.ofTau_ω₂ PeriodPair.scale_ω₂ PeriodPair.ofTau_ω₁ PeriodPair.toPoint_zero PeriodPair.toPoint_of_mem PeriodPair.weierstrassCurve_a₂ PeriodPair.ofTau_lattice PeriodPair.scale_ω₁ PeriodPair.weierstrassCurve_a₄ AddMonoid.End.DualEndData.symm_trace
attribute [-simp] AddMonoid.End.dualEndData_intCast_norm AddMonoid.End.DualEndData.ofCharPoly_norm AddMonoid.End.DualEndData.mk.sizeOf_spec AddMonoid.End.DualEndData.mk.injEq AddMonoid.End.DualEndData.ofCharPoly_dual AddMonoid.End.dualEndData_intCast_dual AddMonoid.End.DualEndData.intLinComb_norm AddMonoid.End.DualEndData.ofCharPoly_trace AddMonoid.End.DualEndData.intLinComb_dual AddMonoid.End.DualEndData.symm_dual AddMonoid.End.DualEndData.intLinComb_trace AddMonoid.End.dualEndData_intCast_trace AddMonoid.End.DualEndData.symm_norm CohCarrier.frickeH1L_apply CohCarrier.frickeMat_apply_10 CohCarrier.frickeEquiv_symm_apply CohCarrier.frickeMat_apply_01 CohCarrier.coe_frickeHom CohCarrier.frickeMat_apply_00 CohCarrier.frickeMat_apply_11 CohCarrier.frickeEquiv_apply CohCarrier.frickeH1_apply ModularCurve.coe_towerInclBar ModularCurve.coe_towerSubstBar AlgebraicCurve.RationalFunctionField.placeInfty_toValuationSubring AlgebraicCurve.RationalFunctionField.placeEquivOption_placeInfty AlgebraicCurve.RationalFunctionField.placeEquivOption_symm_some AlgebraicCurve.RationalFunctionField.placeEquivOption_placeOfPoint AlgebraicCurve.RationalFunctionField.placeEquivOption_symm_none

set_option autoImplicit false

section Ws2GenericUnique
open Polynomial

namespace GaussResAux

end GaussResAux

namespace GRG

open Polynomial

noncomputable def toO {K L : Type*} [Field K] [Field L] [Algebra K L] (A : ValuationSubring K) (O : ValuationSubring L)
    (hOA : ∀ c : K, algebraMap K L c ∈ O ↔ c ∈ A) : ↥A →+* ↥O where
  toFun a := ⟨algebraMap K L a, (hOA a).mpr a.2⟩
  map_one' := Subtype.ext (by simp)
  map_mul' a b := Subtype.ext (by simp)
  map_zero' := Subtype.ext (by simp)
  map_add' a b := Subtype.ext (by simp)

@[scoped simp] theorem coe_toO {K L : Type*} [Field K] [Field L] [Algebra K L] (A : ValuationSubring K) (O : ValuationSubring L)
    (hOA : ∀ c : K, algebraMap K L c ∈ O ↔ c ∈ A) (a : ↥A) : ((toO A O hOA a : ↥O) : L) = algebraMap K L a := rfl

theorem exists_eq_C_mul_map {K : Type*} [Field K] (A : ValuationSubring K) (P : Polynomial K) (hP : P ≠ 0) :
    ∃ (c : K) (Q : Polynomial ↥A), c ≠ 0 ∧ Q.map (IsLocalRing.residue ↥A) ≠ 0 ∧ P = Polynomial.C c * Q.map A.subtype := by
  classical
  have hsupp : P.support.Nonempty := Polynomial.nonempty_support_iff.mpr hP
  obtain ⟨i₀, hi₀, hmax⟩ := Finset.exists_max_image P.support (fun i => A.valuation (P.coeff i)) hsupp
  have hc0 : P.coeff i₀ ≠ 0 := Polynomial.mem_support_iff.mp hi₀
  have hvc : A.valuation (P.coeff i₀) ≠ 0 := (_root_.map_ne_zero A.valuation).mpr hc0

  have hmem : ∀ n, (Polynomial.C (P.coeff i₀)⁻¹ * P).coeff n ∈ A := by
    intro n
    rw [Polynomial.coeff_C_mul]
    by_cases hn : P.coeff n = 0
    · rw [hn, mul_zero]; exact zero_mem A
    · rw [← A.valuation_le_one_iff, map_mul, map_inv₀]
      calc (A.valuation (P.coeff i₀))⁻¹ * A.valuation (P.coeff n)
          ≤ (A.valuation (P.coeff i₀))⁻¹ * A.valuation (P.coeff i₀) :=
            mul_le_mul_right (hmax n (Polynomial.mem_support_iff.mpr hn)) _
        _ = 1 := inv_mul_cancel₀ hvc
  have hlifts : Polynomial.C (P.coeff i₀)⁻¹ * P ∈ Polynomial.lifts A.subtype := by
    rw [Polynomial.lifts_iff_coeff_lifts]
    intro n
    exact ⟨⟨_, hmem n⟩, rfl⟩
  obtain ⟨Q, hQ⟩ := (Polynomial.mem_lifts _).mp hlifts
  refine ⟨P.coeff i₀, Q, hc0, ?_, ?_⟩
  · intro h
    have hQi : ((Q.coeff i₀ : ↥A) : K) = 1 := by
      have := congrArg (fun R : Polynomial K => R.coeff i₀) hQ
      simp only [Polynomial.coeff_map, Polynomial.coeff_C_mul] at this
      rw [inv_mul_cancel₀ hc0] at this
      exact this
    have hQi' : Q.coeff i₀ = 1 := Subtype.ext hQi
    have h1 : (Q.map (IsLocalRing.residue ↥A)).coeff i₀ = 1 := by
      rw [Polynomial.coeff_map, hQi', map_one]
    rw [h, Polynomial.coeff_zero] at h1
    exact zero_ne_one h1
  · rw [hQ, ← mul_assoc, ← Polynomial.C_mul, mul_inv_cancel₀ hc0, Polynomial.C_1, one_mul]

end GRG
p2m_reactivate "P2MW.S_ModularCurve_XHDRModelAtP_integers_ne_and_forall_valuationSubring_eq_or_eq_of_residue_eq_qExpFrobeniusModL.GRG"

namespace GRG

end GRG
p2m_reactivate "P2MW.S_ModularCurve_XHDRModelAtP_integers_ne_and_forall_valuationSubring_eq_or_eq_of_residue_eq_qExpFrobeniusModL.GRG"

end Ws2GenericUnique
p2m_reactivate "P2MW.S_ModularCurve_XHDRModelAtP_integers_ne_and_forall_valuationSubring_eq_or_eq_of_residue_eq_qExpFrobeniusModL.GRG"

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry NeronModelInfra GoodReductionJacobian AlgebraicCurve IsLocalRing ModularCurve ModularCurve.XHDRLevel ModularCurve.JZeroNeronObjectAtP

open scoped MatrixGroups

namespace Ws30C40Fold

theorem aeval_map_ne_zero {K F : Type*} [Field K] [Field F] [Algebra K F] (A : ValuationSubring K)
    (x : F) (hxT : Transcendental K x) (Q : Polynomial ↥A) (hQ : Q.map (IsLocalRing.residue ↥A) ≠ 0) :
    Polynomial.aeval x (Q.map A.subtype) ≠ 0 := by
  intro h0
  have hQ0 : Q.map A.subtype ≠ 0 := by
    intro hz; apply hQ
    have : Q = 0 := Polynomial.map_injective A.subtype Subtype.coe_injective (by rw [hz, Polynomial.map_zero])
    rw [this, Polynomial.map_zero]
  exact hQ0 (by by_contra hne; exact hxT ⟨Q.map A.subtype, hne, h0⟩)

theorem mem_iff_mem_of_mem_adjoin {K F : Type*} [Field K] [Field F] [Algebra K F] (A : ValuationSubring K)
    (x : F) (hxT : Transcendental K x) (O₁ O₂ : ValuationSubring F)
    (hOA₁ : ∀ c : K, algebraMap K F c ∈ O₁ ↔ c ∈ A) (hOA₂ : ∀ c : K, algebraMap K F c ∈ O₂ ↔ c ∈ A)
    (hgen₁ : ∀ Q : Polynomial ↥A, Q.map (IsLocalRing.residue ↥A) ≠ 0 →
      Polynomial.aeval x (Q.map A.subtype) ∈ O₁ ∧ (Polynomial.aeval x (Q.map A.subtype))⁻¹ ∈ O₁)
    (hgen₂ : ∀ Q : Polynomial ↥A, Q.map (IsLocalRing.residue ↥A) ≠ 0 →
      Polynomial.aeval x (Q.map A.subtype) ∈ O₂ ∧ (Polynomial.aeval x (Q.map A.subtype))⁻¹ ∈ O₂)
    (e : F) (he : e ∈ IntermediateField.adjoin K ({x} : Set F)) :
    e ∈ O₁ ↔ e ∈ O₂ := by
  classical
  rw [IntermediateField.mem_adjoin_simple_iff] at he
  obtain ⟨r, s, rfl⟩ := he
  by_cases hr : r = 0
  · simp [hr]
  by_cases hs : s = 0
  · simp [hs]
  obtain ⟨c, R₀, hc, hR₀, hrR⟩ := GRG.exists_eq_C_mul_map A r hr
  obtain ⟨d, S₀, hd, hS₀, hsS⟩ := GRG.exists_eq_C_mul_map A s hs
  have crit : ∀ O : ValuationSubring F, (∀ c : K, algebraMap K F c ∈ O ↔ c ∈ A) →
      (∀ Q : Polynomial ↥A, Q.map (IsLocalRing.residue ↥A) ≠ 0 →
        Polynomial.aeval x (Q.map A.subtype) ∈ O ∧ (Polynomial.aeval x (Q.map A.subtype))⁻¹ ∈ O) →
      (Polynomial.aeval x r / Polynomial.aeval x s ∈ O ↔ c / d ∈ A) := by
    intro O hOA hgen
    obtain ⟨hu, hu'⟩ := hgen R₀ hR₀
    obtain ⟨hv, hv'⟩ := hgen S₀ hS₀
    have hu0 := aeval_map_ne_zero A x hxT R₀ hR₀
    have hv0 := aeval_map_ne_zero A x hxT S₀ hS₀
    have hd' : algebraMap K F d ≠ 0 := (map_ne_zero _).mpr hd
    have he : Polynomial.aeval x r / Polynomial.aeval x s =
        algebraMap K F (c / d) * (Polynomial.aeval x (R₀.map A.subtype) * (Polynomial.aeval x (S₀.map A.subtype))⁻¹) := by
      rw [hrR, hsS, map_mul, map_mul, Polynomial.aeval_C, Polynomial.aeval_C, map_div₀]
      field_simp
    rw [he, ← hOA (c / d)]
    constructor
    · intro h
      have heq : algebraMap K F (c / d) =
          (algebraMap K F (c / d) * (Polynomial.aeval x (R₀.map A.subtype) * (Polynomial.aeval x (S₀.map A.subtype))⁻¹)) *
            (Polynomial.aeval x (S₀.map A.subtype) * (Polynomial.aeval x (R₀.map A.subtype))⁻¹) := by
        field_simp
      rw [heq]
      exact mul_mem h (mul_mem hv hu')
    · intro h
      exact mul_mem h (mul_mem hu hv')
  exact (crit O₁ hOA₁ hgen₁).trans (crit O₂ hOA₂ hgen₂).symm

theorem transcendental_of_algHom_apply {K S L : Type*} [Field K] [Field S] [Field L] [Algebra K S] [Algebra K L]
    (f : S →ₐ[K] L) (r : S) (hs : Transcendental K (f r)) : Transcendental K r := by
  rintro ⟨P, hP0, hP⟩
  exact hs ⟨P, hP0, by rw [Polynomial.aeval_algHom_apply, hP, map_zero]⟩

theorem transcendental_qExpand_jqModC (κ : Type) [Field κ] (p : ℕ) [NeZero p] :
    Transcendental κ (qExpand κ p (jqModC κ)) := by
  rintro ⟨P, hP0, hP⟩
  apply ModularCurve.transcendental_jqModC κ
  refine ⟨P, hP0, qExpand_injective p ?_⟩
  rw [map_zero]
  have hc : (qExpand κ p).comp (algebraMap κ (LaurentSeries κ)) = algebraMap κ (LaurentSeries κ) := by
    refine RingHom.ext fun a => ?_
    rw [RingHom.comp_apply, algebraMap_laurentSeries_eq_single, qExpand_single, mul_zero]
  have := Polynomial.hom_eval₂ P (algebraMap κ (LaurentSeries κ)) (qExpand κ p) (jqModC κ)
  rw [hc] at this
  rw [Polynomial.aeval_def] at hP ⊢
  rw [this, hP]

theorem transcendental_x (M : ℕ) [NeZero M] (H : Subgroup (ZMod M)ˣ) (x : ↥(xHFunctionFieldBar M H))
    (hx : ((x : ↥(xHFunctionFieldBar M H)) : LaurentSeries (AlgebraicClosure ℚ)) = jqModC (AlgebraicClosure ℚ)) : Transcendental (AlgebraicClosure ℚ) x := by
  apply transcendental_of_algHom_apply (IntermediateField.val _) x
  show Transcendental (AlgebraicClosure ℚ) ((x : ↥(xHFunctionFieldBar M H)) : LaurentSeries (AlgebraicClosure ℚ))
  rw [hx]; exact ModularCurve.transcendental_jqModC _

theorem exists_alpha_eq (p M : ℕ) [Fact p.Prime] [NeZero M] (H : Subgroup (ZMod M)ˣ) (hpM : p ∣ M) [NeZero (M / p)]
    (hj : jqModC ℚ ∈ qExpFunctionFieldC ℚ (⊤ : Subgroup SL(2, ℤ)))
    (α : ↥(xHFunctionFieldBar (M / p) (infSubgroup p M H hpM)) →ₐ[AlgebraicClosure ℚ] ↥(xHFunctionFieldBar M H))
    (hα_coe : ∀ u, ((α u : ↥(xHFunctionFieldBar M H)) : LaurentSeries (AlgebraicClosure ℚ)) = (u : LaurentSeries (AlgebraicClosure ℚ)))
    (x : ↥(xHFunctionFieldBar M H)) (hx : ((x : ↥(xHFunctionFieldBar M H)) : LaurentSeries (AlgebraicClosure ℚ)) = jqModC (AlgebraicClosure ℚ)) :
    ∃ x' : ↥(xHFunctionFieldBar (M / p) (infSubgroup p M H hpM)), ((x' : ↥(xHFunctionFieldBar (M / p) (infSubgroup p M H hpM))) : LaurentSeries (AlgebraicClosure ℚ)) = jqModC (AlgebraicClosure ℚ) ∧ α x' = x := by
  have hj' : jqModC ℚ ∈ xHFunctionField (M / p) (infSubgroup p M H hpM) := by
    show jqModC ℚ ∈ qExpFunctionFieldC ℚ (CohCarrier.GammaH (M / p) (infSubgroup p M H hpM))
    exact qExpFunctionFieldC_mono ℚ le_top hj
  have hmem : jqModC (AlgebraicClosure ℚ) ∈ xHFunctionFieldBar (M / p) (infSubgroup p M H hpM) := by
    have h := coeffEmb_mem_laurentBaseChange (L := AlgebraicClosure ℚ) hj'
    have he : coeffEmb (AlgebraicClosure ℚ) (jqModC ℚ) = jqModC (AlgebraicClosure ℚ) := coeffMap_jqModC _
    rw [he] at h
    exact h
  exact ⟨⟨jqModC (AlgebraicClosure ℚ), hmem⟩, rfl, Subtype.ext (by rw [hα_coe, hx])⟩

theorem x_mem₁ (p M : ℕ) [Fact p.Prime] [NeZero M] (H : Subgroup (ZMod M)ˣ) (hpM : p ∣ M) [NeZero (M / p)]
    (A : ValuationSubring (AlgebraicClosure ℚ)) [CharP (ResidueField ↥A) p] [IsAlgClosed (ResidueField ↥A)]
    (θ : ↥(xHFunctionFieldBar M H) ≃ₐ[AlgebraicClosure ℚ] ↥(xHFunctionFieldBar M H))
    (Psp : JHPlaceSpecialization p M H hpM A) (Rpd : JHPlaceSpecialization.ProlongationDatum Psp θ)
    (x : ↥(xHFunctionFieldBar M H)) (hx : ((x : ↥(xHFunctionFieldBar M H)) : LaurentSeries (AlgebraicClosure ℚ)) = jqModC (AlgebraicClosure ℚ)) :
    ∃ h : x ∈ Rpd.R₁.integers, ((Rpd.R₁.residue ⟨x, h⟩ : JHNeronObjectAtP.Fbar p M H hpM (ResidueField ↥A)) : LaurentSeries (ResidueField ↥A)) = jqModC (ResidueField ↥A) := by
  have hmem : coeffMap A.subtype (jqModC ↥A) ∈ xHFunctionFieldBar M H := by
    rw [coeffMap_jqModC, ← hx]; exact x.2
  obtain ⟨h, hres⟩ := Rpd.residue₁_coeffMap (jqModC ↥A) hmem
  have hxe : (⟨coeffMap A.subtype (jqModC ↥A), hmem⟩ : ↥(xHFunctionFieldBar M H)) = x :=
    Subtype.ext (by show coeffMap A.subtype (jqModC ↥A) = (x : LaurentSeries (AlgebraicClosure ℚ)); rw [coeffMap_jqModC, hx])
  subst hxe
  exact ⟨h, by rw [hres, coeffMap_jqModC]⟩

theorem alpha_isIntegral (p M : ℕ) [Fact p.Prime] [NeZero M] (H : Subgroup (ZMod M)ˣ) (hpM : p ∣ M) [NeZero (M / p)]
    (α : ↥(xHFunctionFieldBar (M / p) (infSubgroup p M H hpM)) →ₐ[AlgebraicClosure ℚ] ↥(xHFunctionFieldBar M H))
    (hα_coe : ∀ u, ((α u : ↥(xHFunctionFieldBar M H)) : LaurentSeries (AlgebraicClosure ℚ)) = (u : LaurentSeries (AlgebraicClosure ℚ))) :
    α.IsIntegral := by
  obtain ⟨αH, hint, hcoe⟩ := ModularCurve.exists_algHom_xHFunctionFieldBar_div_infSubgroup_isIntegral_and_coe_eq p M H hpM
  have : α = αH := AlgHom.ext fun u => Subtype.ext (by rw [hα_coe, hcoe])
  rw [this]
  exact hint

end Ws30C40Fold
p2m_reactivate "P2MW.S_ModularCurve_XHDRModelAtP_integers_ne_and_forall_valuationSubring_eq_or_eq_of_residue_eq_qExpFrobeniusModL.GRG"

open Ws30C40Fold in
set_option synthInstance.maxHeartbeats 1600000 in
set_option maxHeartbeats 3200000 in
theorem solution
    (p M : ℕ) [Fact p.Prime] [NeZero M] (H : Subgroup (ZMod M)ˣ) (hpM : p ∣ M) (hpM2 : ¬ p ^ 2 ∣ M)
    (hHp : ∀ u : (ZMod M)ˣ, ZMod.unitsMap (Nat.div_dvd_of_dvd hpM) u = 1 → u ∈ H) [NeZero (M / p)]
    (hj : jqModC ℚ ∈ qExpFunctionFieldC ℚ (⊤ : Subgroup SL(2, ℤ)))
    (𝔛 : XHDRModelAtP p M H hpM hj)

    (A : ValuationSubring (AlgebraicClosure ℚ)) (hA : A.LiesOverPrime p)
    [CharP (ResidueField ↥A) p] [IsAlgClosed (ResidueField ↥A)]
    (ρ : R p →+* ↥A) (hρ : A.subtype.comp ρ = algebraMap (R p) (AlgebraicClosure ℚ))

    (θ : ↥(xHFunctionFieldBar M H) ≃ₐ[AlgebraicClosure ℚ] ↥(xHFunctionFieldBar M H))
    (hwgen : ∀ (y y' : {q : Spec (CommRingCat.of (AlgebraicClosure ℚ)) ⟶ 𝔛.Meta.C // q ≫ 𝔛.Meta.toBase = 𝟙 _}),
      y'.1 ≫ 𝔛.eeta ≫ pullback.fst _ _ ≫ 𝔛.w.hom = y.1 ≫ 𝔛.eeta ≫ pullback.fst _ _ →
      𝔛.Meta.pointEquivPlace y' = SemilinearAut.ofAlgAut θ • 𝔛.Meta.pointEquivPlace y)

    (α : ↥(xHFunctionFieldBar (M / p) (infSubgroup p M H hpM)) →ₐ[AlgebraicClosure ℚ] ↥(xHFunctionFieldBar M H))
    (hα_coe : ∀ u, ((α u : ↥(xHFunctionFieldBar M H)) : LaurentSeries (AlgebraicClosure ℚ)) = (u : LaurentSeries (AlgebraicClosure ℚ)))

    (Psp : JHPlaceSpecialization p M H hpM A) (Rpd : JHPlaceSpecialization.ProlongationDatum Psp θ)

    (hres₂α : ∀ (v : ↥(xHFunctionFieldBar (M / p) (infSubgroup p M H hpM))) (h₁ : α v ∈ Rpd.R₁.integers) (h₂ : α v ∈ Rpd.R₂.integers),
      Rpd.R₂.residue ⟨α v, h₂⟩ = qExpFrobeniusModL (ResidueField ↥A) (ΓN p M H hpM) p (Rpd.R₁.residue ⟨α v, h₁⟩))

    (x : ↥(xHFunctionFieldBar M H)) (hx : ((x : ↥(xHFunctionFieldBar M H)) : LaurentSeries (AlgebraicClosure ℚ)) = jqModC (AlgebraicClosure ℚ)) :

    Rpd.R₁.integers ≠ Rpd.R₂.integers ∧

    (∀ O : ValuationSubring ↥(xHFunctionFieldBar M H),
      (∀ c : AlgebraicClosure ℚ, algebraMap (AlgebraicClosure ℚ) ↥(xHFunctionFieldBar M H) c ∈ O ↔ c ∈ A) →
      (∀ Q : Polynomial ↥A, Q.map (IsLocalRing.residue ↥A) ≠ 0 →
        Polynomial.aeval x (Q.map A.subtype) ∈ O ∧ (Polynomial.aeval x (Q.map A.subtype))⁻¹ ∈ O) →
      O = Rpd.R₁.integers ∨ O = Rpd.R₂.integers) ∧

    (∀ Q : Polynomial ↥A, Q.map (IsLocalRing.residue ↥A) ≠ 0 →
      (Polynomial.aeval x (Q.map A.subtype) ∈ Rpd.R₁.integers ∧ (Polynomial.aeval x (Q.map A.subtype))⁻¹ ∈ Rpd.R₁.integers) ∧
      (Polynomial.aeval x (Q.map A.subtype) ∈ Rpd.R₂.integers ∧ (Polynomial.aeval x (Q.map A.subtype))⁻¹ ∈ Rpd.R₂.integers)) := by
  classical
  haveI : NeZero p := ⟨(Fact.out : p.Prime).ne_zero⟩

  obtain ⟨hgen₁, hsep₁⟩ :=
    ModularCurve.JHPlaceSpecialization.ProlongationDatum.integers_fst_isGeneric_and_forall_exists_valuation_sub_alpha_lt_one
      p M H hpM hpM2 hHp A hA θ Psp Rpd α hα_coe x hx
  obtain ⟨hgen₂, hinsep₂⟩ :=
    ModularCurve.XHDRModelAtP.integers_snd_isGeneric_and_forall_exists_valuation_alpha_sub_pow_lt_one_of_residue_eq_qExpFrobeniusModL
      p M H hpM hpM2 hHp hj 𝔛 A hA ρ hρ θ hwgen Psp Rpd α hα_coe hres₂α x hx

  obtain ⟨x', hx', hαx'⟩ := exists_alpha_eq p M H hpM hj α hα_coe x hx
  have hα : α.IsIntegral := alpha_isIntegral p M H hpM α hα_coe

  have hne : Rpd.R₁.integers ≠ Rpd.R₂.integers := fun h =>
    (ModularCurve.JHPlaceSpecialization.ProlongationDatum.not_integers_le_integers_and_not_integers_le_integers
      p M H hpM hpM2 hHp A hA θ α hα_coe hα Psp Rpd hres₂α x' hx').1 (le_of_eq h)
  refine ⟨hne, ?_, fun Q hQ => ⟨hgen₁.2 Q hQ, hgen₂.2 Q hQ⟩⟩

  intro O hc hQ

  obtain ⟨h₁x, hres₁x⟩ := x_mem₁ p M H hpM A θ Psp Rpd x hx
  have h₂x : x ∈ Rpd.R₂.integers := by
    have := (hgen₂.2 Polynomial.X (by rw [Polynomial.map_X]; exact Polynomial.X_ne_zero)).1
    rwa [Polynomial.map_X, Polynomial.aeval_X] at this
  have h₁' : α x' ∈ Rpd.R₁.integers := by rw [hαx']; exact h₁x
  have h₂' : α x' ∈ Rpd.R₂.integers := by rw [hαx']; exact h₂x
  have hres₂x : ((Rpd.R₂.residue ⟨x, h₂x⟩ : JHNeronObjectAtP.Fbar p M H hpM (ResidueField ↥A)) : LaurentSeries (ResidueField ↥A)) = qExpand (ResidueField ↥A) p (jqModC (ResidueField ↥A)) := by
    have e := hres₂α x' h₁' h₂'
    have e2 : (⟨α x', h₂'⟩ : ↥Rpd.R₂.integers) = ⟨x, h₂x⟩ := Subtype.ext hαx'
    have e1 : (⟨α x', h₁'⟩ : ↥Rpd.R₁.integers) = ⟨x, h₁x⟩ := Subtype.ext hαx'
    rw [e2, e1] at e
    rw [e, coe_qExpFrobeniusModL, hres₁x]

  have hxT : Transcendental (AlgebraicClosure ℚ) x := transcendental_x M H x hx
  have htr₁ : Transcendental (ResidueField ↥A) (Rpd.R₁.residue ⟨x, h₁x⟩) := by
    apply transcendental_of_algHom_apply (IntermediateField.val _)
    show Transcendental (ResidueField ↥A) ((Rpd.R₁.residue ⟨x, h₁x⟩ : JHNeronObjectAtP.Fbar p M H hpM (ResidueField ↥A)) : LaurentSeries (ResidueField ↥A))
    rw [hres₁x]; exact ModularCurve.transcendental_jqModC _
  have htr₂ : Transcendental (ResidueField ↥A) (Rpd.R₂.residue ⟨x, h₂x⟩) := by
    apply transcendental_of_algHom_apply (IntermediateField.val _)
    show Transcendental (ResidueField ↥A) ((Rpd.R₂.residue ⟨x, h₂x⟩ : JHNeronObjectAtP.Fbar p M H hpM (ResidueField ↥A)) : LaurentSeries (ResidueField ↥A))
    rw [hres₂x]; exact transcendental_qExpand_jqModC _ p

  obtain ⟨hcurve, hess⟩ := ModularCurve.isCurveOver_and_essFiniteType_laurentBaseChange_xHFunctionField (AlgebraicClosure ℚ) M H
  haveI := hcurve
  haveI := hess
  obtain ⟨t, ht, hFD, -⟩ := AlgebraicCurve.IsCurveOver.exists_separating_transcendental (K := AlgebraicClosure ℚ) (F := ↥(xHFunctionFieldBar M H))
  haveI := hFD
  haveI : FiniteDimensional ↥(IntermediateField.adjoin (AlgebraicClosure ℚ) ({x} : Set ↥(xHFunctionFieldBar M H))) ↥(xHFunctionFieldBar M H) :=
    AlgebraicCurve.finiteDimensional_adjoin_of_transcendental t hxT

  letI instField : ∀ _ : Fin 2, Field (JHNeronObjectAtP.Fbar p M H hpM (ResidueField ↥A)) := fun _ => inferInstance
  letI instAlg : ∀ _ : Fin 2, Algebra (ResidueField ↥A) (JHNeronObjectAtP.Fbar p M H hpM (ResidueField ↥A)) := fun _ => inferInstance
  let Rfam : Fin 2 → RegularProlongation A ↥(xHFunctionFieldBar M H) (JHNeronObjectAtP.Fbar p M H hpM (ResidueField ↥A)) := ![Rpd.R₁, Rpd.R₂]
  have hRinj : Function.Injective fun i => (Rfam i).integers := by
    intro i j hij
    fin_cases i <;> fin_cases j
    · rfl
    · exact absurd hij hne
    · exact absurd hij.symm hne
    · rfl
  have hf : ∀ i, x ∈ (Rfam i).integers := fun i => by fin_cases i <;> assumption
  have htr : ∀ i, Transcendental (ResidueField ↥A) ((Rfam i).residue ⟨x, hf i⟩) := fun i => by
    fin_cases i
    · exact htr₁
    · exact htr₂
  have heq : ∑ i, Module.finrank ↥(IntermediateField.adjoin (ResidueField ↥A) ({(Rfam i).residue ⟨x, hf i⟩} : Set (JHNeronObjectAtP.Fbar p M H hpM (ResidueField ↥A)))) (JHNeronObjectAtP.Fbar p M H hpM (ResidueField ↥A)) =
      Module.finrank ↥(IntermediateField.adjoin (AlgebraicClosure ℚ) ({x} : Set ↥(xHFunctionFieldBar M H))) ↥(xHFunctionFieldBar M H) := by
    have hh := ModularCurve.JHPlaceSpecialization.ProlongationDatum.finrank_adjoin_residue_add_finrank_adjoin_residue_eq_finrank_adjoin
      p M H hpM hpM2 hHp A hA θ α hα_coe hα Psp Rpd hres₂α x' hx' h₁' h₂'
    rw [Fin.sum_univ_two]
    have e2 : (⟨α x', h₂'⟩ : ↥Rpd.R₂.integers) = ⟨x, h₂x⟩ := Subtype.ext hαx'
    have e1 : (⟨α x', h₁'⟩ : ↥Rpd.R₁.integers) = ⟨x, h₁x⟩ := Subtype.ext hαx'
    rw [e1, e2, hαx'] at hh
    exact hh
  have hV : ∀ e : ↥(xHFunctionFieldBar M H), e ∈ IntermediateField.adjoin (AlgebraicClosure ℚ) {x} → (e ∈ O ↔ e ∈ (Rfam 0).integers) := fun e he =>
    mem_iff_mem_of_mem_adjoin A x hxT O Rpd.R₁.integers hc Rpd.R₁.algebraMap_mem_iff hQ hgen₁.2 e he
  obtain ⟨j, hj'⟩ := AlgebraicCurve.RegularProlongation.exists_eq_integers_of_forall_mem_adjoin_iff_of_sum_finrank_eq
    A (fun _ : Fin 2 => JHNeronObjectAtP.Fbar p M H hpM (ResidueField ↥A)) Rfam hRinj x hf htr heq 0 O hV
  fin_cases j
  · exact Or.inl hj'
  · exact Or.inr hj'

