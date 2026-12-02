import Definitions.Def_ModularCurve_JZeroHeightForm
import Definitions.Def_AlgebraicCurve_PlaceEvaluationAlgebra
import Definitions.Def_AlgebraicCurve_RiemannRochRows
import Definitions.Def_AlgebraicCurve_AdelicIndex
import Definitions.Def_AlgebraicCurve_CanonicalDivisor
import Definitions.Def_AlgebraicCurve_IsCurveOver
import Definitions.Def_ModularCurve_CanonicalDivisor
import Theorems.Thm_AlgebraicCurve_pointHt_mul_eq_add
import Theorems.Thm_AlgebraicCurve_finiteDimensional_lSpace
import Theorems.Thm_AlgebraicCurve_RationalFunctionField_finiteDimensional_lSpace_zero_of_constantsAreBase
import Theorems.Thm_ModularCurve_constantsAreBase_laurentBaseChange_modularFunctionFieldFull
import Theorems.Thm_ModularCurve_isCurveOver_modularFunctionFieldBar
import Theorems.Thm_ModularCurve_hasCanonicalDivisor_modularFunctionFieldBar
import Theorems.Thm_ModularCurve_essFiniteType_modularFunctionFieldBar
import Theorems.Thm_ModularCurve_functionFieldRiemannRoch_modularFunctionFieldBar
import Theorems.Thm_ModularCurve_degree_canonicalDivisorOf_modularFunctionFieldBar
import Theorems.Thm_ModularCurve_genus_eq_genusFF_modularFunctionFieldBar
import Theorems.Thm_AlgebraicCurve_lSpace_eq_bot_of_degree_neg
import Theorems.Thm_AlgebraicCurve_dCoordGenerates_of_isCurveOver
import Theorems.Thm_ModularCurve_deg_eq_one_modularFunctionFieldBar
import Theorems.Thm_AlgebraicCurve_Place_isRational_iff_deg_eq_one
import Theorems.Thm_ModularCurve_JZero_exists_abs_pointHt_sub_pointHt_le_of_forall_exists_ord_add_eq_zero
import Theorems.Thm_Height_inv_finrank_mul_logHeight_inclusion
import Theorems.Thm_ModularCurve_JZero_exists_abs_pointHt_sub_pointHt_le_mul_add_of_degree_eq
import Definitions.Def_AlgebraicCurve_ChordalProximity
import Theorems.Thm_ModularCurve_JZero_exists_abs_absLogHeight_regVal_sub_pointHt_add_pointHt_le
import Theorems.Thm_ModularCurve_JZero_exists_abs_pairHt_sub_pointHt_div_le
import Theorems.Thm_ModularCurve_JZero_exists_pointHt_le_degree_mul_baseHt_of_mem_riemannRochSpace
import Theorems.Thm_ModularCurve_JZero_exists_pointHt_le_mul_baseHt
import P2M.Util
namespace P2MW.S_ModularCurve_JZero_exists_absLogHeight_regVal_sub_two_mul_pointHt_le
attribute [-instance] instDecEqAlgebraicClosureRat WeierstrassCurve.Affine.Point.instDistribMulActionAlgEquiv WeierstrassCurve.Affine.Point.instModuleZModTorsionBy WeierstrassCurve.Affine.Point.instSMulTorsionBy WeierstrassCurve.Affine.Point.instDistribMulActionTorsionBy WeierstrassCurve.Affine.Point.instSMulAlgEquiv WeierstrassCurve.Affine.Point.instSMulCommClassAlgEquivZModTorsionBy AlgebraicCurve.RationalFunctionField.instNontrivialSubtypeUnitsWithZeroMultiplicativeIntMemSubgroupValueGroupRatFuncValuationInftyValuation_definitions AlgebraicCurve.Place.instIsPrimeCenter AlgebraicCurve.Place.instIsFractionRingIntegralClosureAt AlgebraicCurve.Place.instIsTorsionFreeSubtypeMemValuationSubringToValuationSubringIntegralClosureAt AlgebraicCurve.Place.instIsDedekindDomainIntegralClosureAt AlgebraicCurve.Place.instFiniteSubtypeMemValuationSubringToValuationSubringIntegralClosureAt ModularCurve.PhiGen.instNeZeroPhiGenCosetA AlgebraicCurve.instHasLocalResidue_of_hasCanonicalLocalResidueK AlgebraicCurve.instHasCanonicalLocalResidueK_of_hasCanonicalLocalResidueKStar AlgebraicCurve.Place.kw_ffgc_finiteDimensional_adicCompletion instAlgebraSubtypeMemValuationSubring_definitions AlgebraicCurve.Place.kw_ffgc_isScalarTower_integersIntegersCompletion ModularCurve.KwF4gRRTate.instAlgebraKAdicCompletionIntegers AlgebraicCurve.Place.kw_ffgc_continuousSMul_adicCompletionComap AlgebraicCurve.Place.kw_ffgc_isScalarTower_integersCompletionCompletion IsDedekindDomain.HeightOneSpectrum.adicCompletion.instIsDiscreteValuationRingSubtypeMemValuationSubringAdicCompletionIntegers_definitions IsDedekindDomain.HeightOneSpectrum.adicCompletion.instDimensionLEOneSubtypeMemValuationSubringAdicCompletionIntegers_definitions IsDedekindDomain.HeightOneSpectrum.instLiesOverSubtypeAdicCompletionMemValuationSubringAdicCompletionIntegersCompletionIdealAsIdeal IsDedekindDomain.HeightOneSpectrum.adicCompletion.instIsPrincipalIdealRingSubtypeMemValuationSubringAdicCompletionIntegers_definitions IsDedekindDomain.HeightOneSpectrum.adicCompletion.instIsDiscreteValuationRingSubtypeMemSubringIntegerWithZeroMultiplicativeInt_definitions IsDedekindDomain.HeightOneSpectrum.instIsRankOneDiscreteWithZeroMultiplicativeIntAdicCompletionV_definitions AlgebraicCurve.instHasCanonicalLocalResidueK AlgebraicCurve.Place.instAlgebra_restrictResidueField AlgebraicCurve.Place.instIsScalarTower_restrictResidueField AlgebraicCurve.instHasLocalResidue AlgebraicCurve.HasSeparableResidue.of_perfectField_of_isCurveOver AlgebraicCurve.HasSeparableResidue.of_perfectField AlgebraicCurve.Place.instIsLocalHom_restrictSubringHom AlgebraicCurve.instHasCanonicalLocalResidueKStar ModularCurve.KwNo6Pin.isLocalRing_completion ModularCurve.instAlgebraJLineBar ModularCurve.instModuleJLineBar ModularCurve.instIsDomainTensorProduct
attribute [-instance] AlgebraicClosure.Rat.isGalois
attribute [-simp] AlgebraicCurve.IsFrobeniusEndo.frobNormRingHom_apply ModularCurve.frobeniusPushforwardGeomLevelPic0_mk ModularCurve.coe_frobeniusGeomLevelEquiv_apply ModularCurve.coe_frobeniusPushforwardGeomLevelDegZero ModularCurve.heckeFibreGeomLevelPic0OfIsCurveOver_mk ModularCurve.frobeniusGeomLevel_apply_coe ModularCurve.frobeniusPullbackGeomLevelPic0OfIsCurveOver_mk ModularCurve.coe_heckeFibreGeomLevelDegZero ModularCurve.coe_frobeniusPullbackGeomLevelDegZero ModularCurve.frobeniusPullbackGeomLevelPic0_mk ModularCurve.frobeniusPullbackGeomLevel_single ModularCurve.heckeFibreGeomLevelPic0_mk ModularCurve.frobeniusPushforwardGeomLevelPic0OfIsCurveOver_mk ModularCurve.frobeniusPushforwardGeomLevel_single ModularCurve.qExpandAlgC_apply AlgebraicCurve.Divisor.degree_pushforwardAlong AlgebraicCurve.Pic0.coe_degZeroCorrespondence AlgebraicCurve.Place.mem_fiberAlong AlgebraicCurve.coe_frobeniusPushforwardDegZero AlgebraicCurve.IsFrobeniusEndo.coe_frobeniusPullbackDegZero ModularCurve.jqNModC_one ModularCurve.reduceModBivar_C_X ModularCurve.laurentMap_coeff ModularCurve.reduceModBivar_X ModularCurve.laurentMap_single ModularCurve.evalAtJInt_X ModularCurve.evalAtJMod_X ModularCurve.jqNMod_one ModularCurve.aeval_heckeGen ModularCurve.coe_mTorsionGaloisRep_apply ModularCurve.eisensteinSystem_of_dvd ModularCurve.eisensteinSystem_of_not_dvd FreyPackage.mk.sizeOf_spec FreyPackage.mk.injEq WeierstrassCurve.Affine.Point.galoisRepModuleEnd_apply AlgebraicCurve.RationalFunctionField.placeEquivOption_placeInfty AlgebraicCurve.RationalFunctionField.placeEquivOption_symm_some AlgebraicCurve.RationalFunctionField.placeEquivOption_placeOfPoint AlgebraicCurve.RationalFunctionField.placeEquivOption_symm_none AlgebraicCurve.Place.placeOfPrime_toValuationSubring
attribute [-simp] AlgebraicCurve.Place.mem_fiberOver AlgebraicCurve.Place.fiberEquiv_symm_apply AlgebraicCurve.Place.fiberEquiv_apply AlgebraicCurve.Place.centerHeightOneSpectrum_asIdeal ModularCurve.evalAtJqN_X ModularCurve.qTwistFun_coeff ModularCurve.swapBivar_C_X ModularCurve.PhiGen.cosetA_succ ModularCurve.qTwist_coeff ModularCurve.PhiGen.cosetB_zero ModularCurve.PhiGen.cosetA_zero ModularCurve.qTwist_single ModularCurve.swapBivar_X ModularCurve.aeval_toRingHom_X ModularCurve.PhiGen.cosetB_succ ModularForm.val_heckeDiagMatrix ModularForm.heckeU_zero ModularForm.heckeU_zero_left ModularForm.heckeT_zero ModularForm.val_heckeMatrix ModularForm.heckeMatrix_zero ModularForm.heckeT_zero_left ModularForm.heckeDiagMatrix_zero ModularForm.val_upperTriangularGL ModularCurve.coe_towerInclBar ModularCurve.coe_towerSubstBar ModularCurve.coe_heckeBetaBarRingHom ModularCurve.coe_heckeBetaBar ModularCurve.coe_heckeAlphaBar HahnSeries.ramScale_apply AlgebraicCurve.Place.CanonicalLocalResidueDataK.mk.sizeOf_spec AlgebraicCurve.Place.CanonicalLocalResidueDataK.mk.injEq AlgebraicCurve.adeleSingle_coe AlgebraicCurve.kaehlerResidueTermKFam_apply AlgebraicCurve.Place.LocalResidueData.mk.injEq AlgebraicCurve.Place.LocalResidueData.mk.sizeOf_spec AlgebraicCurve.Place.kw_ffgc_adicCompletionComapIntegers_coe AlgebraicCurve.Place.CanonicalLocalResidueDataS.mk.sizeOf_spec AlgebraicCurve.Place.mem_simplePoleSubmodule AlgebraicCurve.Place.coe_uniformizerSubring
attribute [-simp] ModularCurve.Lg37.Lg37CompletionSection.mk.injEq AlgebraicCurve.Place.CoefficientFieldSection.mk.injEq AlgebraicCurve.Place.CanonicalLocalResidueDataS.mk.injEq ModularCurve.Lg37.Lg37CompletionSection.mk.sizeOf_spec AlgebraicCurve.Place.CoefficientFieldSection.mk.sizeOf_spec AlgebraicCurve.Place.poleSubmodule_one AlgebraicCurve.Place.mem_poleSubmodule ModularCurve.eisensteinNumerator_nineteen ModularCurve.eisensteinNumerator_seventeen ModularCurve.eisensteinNumerator_eleven ModularCurve.eisensteinNumerator_five ModularCurve.eisensteinNumerator_seven ModularCurve.eisensteinNumerator_twentythree ModularCurve.eisensteinNumerator_thirteen ModularCurve.constantCoeff_dedekindEtaUnitQ ModularCurve.coe_cuspidalDivisor₀ ModularCurve.coe_baseChangeEquiv_apply ModularCurve.baseChangeHom_tmul

set_option autoImplicit false
set_option maxHeartbeats 6400000
set_option synthInstance.maxHeartbeats 1600000

section P2MPiece0

open AlgebraicCurve ModularCurve

noncomputable section

namespace P2MS4

section Pivot

variable {F : Type} [Field F] [Algebra (AlgebraicClosure ℚ) F] {r : ℕ}

end Pivot

section AbsHeight

end AbsHeight

section Eval

variable {F : Type} [Field F] [Algebra (AlgebraicClosure ℚ) F]

end Eval

section Linear

end Linear

section Orders

variable {F : Type} [Field F] [Algebra (AlgebraicClosure ℚ) F]

end Orders

section EasyLin

variable {F : Type} [Field F] [Algebra (AlgebraicClosure ℚ) F] {a b : ℕ}

end EasyLin

section RRGeneric

variable {K F : Type*} [Field K] [Field F] [Algebra K F]

theorem mem_of_span_eq {ι : Type*} (x : ι → F) {D : Divisor K F}
    (hspan : Submodule.span K (Set.range x) = riemannRochSpace D) (i : ι) : x i ∈ riemannRochSpace D :=
  hspan ▸ Submodule.subset_span ⟨i, rfl⟩

theorem exists_family_span_eq (D : Divisor K F) [FiniteDimensional K (riemannRochSpace D)] :
    ∃ (c : ℕ) (t : Fin c → F), (∀ i, t i ≠ 0) ∧ Submodule.span K (Set.range t) = riemannRochSpace D ∧
      c = Module.finrank K (riemannRochSpace D) := by
  let bs := Module.finBasis K (riemannRochSpace D)
  refine ⟨_, fun i => (bs i : F), fun i => ?_, ?_, rfl⟩
  · intro h0
    apply bs.ne_zero i
    exact Subtype.ext h0
  · have hr : Set.range (fun i => (bs i : F)) = (riemannRochSpace D).subtype '' Set.range bs := by
      rw [← Set.range_comp]; rfl
    rw [hr, Submodule.span_image, bs.span_eq, Submodule.map_top, Submodule.range_subtype]

end RRGeneric

section Families

variable {F : Type} [Field F] [Algebra (AlgebraicClosure ℚ) F]

end Families

section Bar

variable (N : ℕ) [NeZero N]

scoped instance finiteDimensional_lSpace_bar (D : Divisor (AlgebraicClosure ℚ) (modularFunctionFieldBar N)) :
    FiniteDimensional (AlgebraicClosure ℚ) (riemannRochSpace D) := by
  haveI : IsCurveOver (AlgebraicClosure ℚ) (modularFunctionFieldBar N) := isCurveOver_modularFunctionFieldBar N
  haveI : FiniteDimensional (AlgebraicClosure ℚ) (LSpace (0 : Divisor (AlgebraicClosure ℚ) (modularFunctionFieldBar N))) :=
    RationalFunctionField.finiteDimensional_lSpace_zero_of_constantsAreBase _ _
      (constantsAreBase_laurentBaseChange_modularFunctionFieldFull (AlgebraicClosure ℚ) N)
  exact finiteDimensional_lSpace D

end Bar

end P2MS4
p2m_reactivate "P2MW.S_ModularCurve_JZero_exists_absLogHeight_regVal_sub_two_mul_pointHt_le.P2MS4"

namespace P2MS4

section Chord

variable {N : ℕ} [NeZero N]

theorem degree_embDivisor : (embDivisor N).degree = (embDegree N : ℤ) := by
  rw [ModularCurve.embDivisor, map_zsmul, Divisor.degree_single, deg_eq_one_modularFunctionFieldBar N]
  simp

variable {r : ℕ}

end Chord
p2m_reactivate "P2MW.S_ModularCurve_JZero_exists_absLogHeight_regVal_sub_two_mul_pointHt_le.P2MS4"

end P2MS4
p2m_reactivate "P2MW.S_ModularCurve_JZero_exists_absLogHeight_regVal_sub_two_mul_pointHt_le.P2MS4"

end
p2m_reactivate "P2MW.S_ModularCurve_JZero_exists_absLogHeight_regVal_sub_two_mul_pointHt_le.P2MS4"

end P2MPiece0
p2m_reactivate "P2MW.S_ModularCurve_JZero_exists_absLogHeight_regVal_sub_two_mul_pointHt_le.P2MS4"

section P2MPiece1

open AlgebraicCurve ModularCurve

namespace P2MDC

open P2MS4

variable {N : ℕ} [NeZero N] {r : ℕ}

local notation "FF" => modularFunctionFieldBar N
local notation "QQ" => AlgebraicClosure ℚ
local notation "gN" => genusFF (AlgebraicClosure ℚ) (modularFunctionFieldBar N)

theorem main (s : Fin r → FF) (hs : IsEmbBasis N s) (hg : 1 ≤ gN) (ε : ℝ) (hε : 0 < ε) :
    ∃ C : ℝ, ∀ (P : Place QQ FF) (t : FF), P ≠ cuspInftyBar N → P.ord t = 1 →
      absLogHeight (fun p : Fin r × Fin r =>
          regVal s P t 1 1 (evalVec s P p.1 • s p.2 - evalVec s P p.2 • s p.1))
        - 2 * pointHt s P
      ≤ (2 * (gN : ℝ) - 2 + ε) * baseHt s (cuspInftyBar N) P + C := by
  classical
  haveI hCO : IsCurveOver QQ FF := isCurveOver_modularFunctionFieldBar N
  haveI hCD : HasCanonicalDivisor (K := QQ) (F := FF) := hasCanonicalDivisor_modularFunctionFieldBar N

  obtain ⟨ω₀, hω₀⟩ := exists_ne (0 : Ω[FF⁄QQ])
  set A : Divisor QQ FF := embDivisor N + canonicalDivisorOf hω₀ with hAdef
  have hdegK : Divisor.degree (canonicalDivisorOf hω₀) = 2 * (gN : ℤ) - 2 := by
    rw [degree_canonicalDivisorOf_modularFunctionFieldBar N hω₀, genus_eq_genusFF_modularFunctionFieldBar N]
  have hdegA : Divisor.degree A = 4 * (gN : ℤ) - 1 := by
    rw [hAdef, map_add, degree_embDivisor (N := N), hdegK, embDegree]; push_cast; ring
  have hApos : 0 < Divisor.degree A := by rw [hdegA]; omega
  obtain ⟨c, w, hw0, hwD, -⟩ := exists_family_span_eq (K := QQ) A
  have hsne : ∀ i, s i ≠ 0 := fun i => hs.1.ne_zero i

  obtain ⟨C₁, hC₁⟩ := ModularCurve.JZero.exists_abs_absLogHeight_regVal_sub_pointHt_add_pointHt_le N s w hsne hw0 hg
    (embDivisor N) (by rw [degree_embDivisor (N := N), embDegree]; push_cast; omega) hs.2 hω₀ hwD
  set e : ℝ := (embDegree N : ℝ) with he
  have he1 : e = 2 * (gN : ℝ) + 1 := by rw [he, embDegree]; push_cast; ring
  have hepos : 0 < e := by rw [he1]; positivity
  have h4g : (0 : ℝ) < 4 * (gN : ℝ) - 1 := by
    have : (1 : ℝ) ≤ (gN : ℝ) := by exact_mod_cast hg
    linarith
  set ε₁ : ℝ := ε / (2 * (4 * (gN : ℝ) - 1)) with hε₁
  set ε₂ : ℝ := ε / (2 * e ^ 2) with hε₂
  have hε₁0 : 0 < ε₁ := by rw [hε₁]; positivity
  have hε₂0 : 0 < ε₂ := by rw [hε₂]; positivity
  have hsplit : (4 * (gN : ℝ) - 1) * ε₁ + e ^ 2 * ε₂ = ε := by
    rw [hε₁, hε₂]; field_simp; ring
  obtain ⟨C₂, hC₂⟩ := ModularCurve.JZero.exists_pointHt_le_degree_mul_baseHt_of_mem_riemannRochSpace N s hs A hApos
    w hw0 (mem_of_span_eq w hwD) ε₁ hε₁0
  obtain ⟨C₃, hC₃⟩ := ModularCurve.JZero.exists_abs_pairHt_sub_pointHt_div_le N s hs ε₂ hε₂0 (cuspInftyBar N)
  obtain ⟨C₄, hC₄⟩ := ModularCurve.JZero.exists_pointHt_le_mul_baseHt N s hs
  have hdAR : (Divisor.degree A : ℝ) = 4 * (gN : ℝ) - 1 := by rw [hdegA]; push_cast; ring
  refine ⟨C₁ + C₂ + e * C₃ + e * ε₂ * C₄, fun P t hP ht => ?_⟩
  set T := baseHt s (cuspInftyBar N) P with hT
  set h := pointHt s P with hh
  set hw := pointHt w P with hhw

  have e1 := (abs_le.mp (hC₁ P t ht)).2

  have e2 : hw ≤ (4 * (gN : ℝ) - 1) * (1 + ε₁) * T + C₂ := by
    have := hC₂ P hP; rwa [hdAR] at this

  have e3 : e * T - h ≤ e * ε₂ * h + e * C₃ := by
    have hb : T = pairHt s P (cuspInftyBar N) := by rw [hT, baseHt, if_neg hP]
    have h2 := (abs_le.mp (hC₃ P hP hP)).2
    rw [← he] at h2

    have hmul := mul_le_mul_of_nonneg_left h2 hepos.le
    have hid : e * (pairHt s P (cuspInftyBar N) - pointHt s P / e)
        = e * pairHt s P (cuspInftyBar N) - pointHt s P := by
      field_simp
    rw [hid] at hmul
    rw [hb, hh]
    nlinarith [hmul]

  have e4 : h ≤ e * T + C₄ := hC₄ P hP

  have e5 : e * ε₂ * h ≤ e * ε₂ * (e * T + C₄) :=
    mul_le_mul_of_nonneg_left e4 (by positivity)

  have key : (4 * (gN : ℝ) - 1) * (1 + ε₁) * T - e * T + e * ε₂ * (e * T)
      = (2 * (gN : ℝ) - 2 + ε) * T := by
    rw [← hsplit, he1]; ring
  nlinarith [e1, e2, e3, e4, e5, key, hε₁0, hε₂0]

end P2MDC
p2m_reactivate "P2MW.S_ModularCurve_JZero_exists_absLogHeight_regVal_sub_two_mul_pointHt_le.P2MS4"

open AlgebraicCurve ModularCurve in
theorem solution (N : ℕ) [NeZero N] {r : ℕ}
    (s : Fin r → modularFunctionFieldBar N) (hs : IsEmbBasis N s)
    (hg : 1 ≤ genusFF (AlgebraicClosure ℚ) (modularFunctionFieldBar N))
    (ε : ℝ) (hε : 0 < ε) :
    ∃ C : ℝ, ∀ (P : Place (AlgebraicClosure ℚ) (modularFunctionFieldBar N)) (t : modularFunctionFieldBar N),
      P ≠ cuspInftyBar N → P.ord t = 1 →
        absLogHeight (fun p : Fin r × Fin r =>
            regVal s P t 1 1 (evalVec s P p.1 • s p.2 - evalVec s P p.2 • s p.1))
          - 2 * pointHt s P
        ≤ (2 * (genusFF (AlgebraicClosure ℚ) (modularFunctionFieldBar N) : ℝ) - 2 + ε)
            * baseHt s (cuspInftyBar N) P + C :=
  P2MDC.main s hs hg ε hε

end P2MPiece1
p2m_reactivate "P2MW.S_ModularCurve_JZero_exists_absLogHeight_regVal_sub_two_mul_pointHt_le.P2MS4"
