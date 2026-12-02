import Mathlib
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
import Theorems.Thm_ModularCurve_JZero_riemannRochSpace_embDivisor_mul_self
import Theorems.Thm_ModularCurve_JZero_riemannRochSpace_embDivisor_mul_eq
import Theorems.Thm_ModularCurve_hasPrincipalDivisors_modularFunctionFieldBar_unconditional
import P2M.Util
namespace P2MW.S_ModularCurve_JZero_exists_isHomogeneous_aeval_eq_zero_and_eval_ne_zero
attribute [-instance] instDecEqAlgebraicClosureRat WeierstrassCurve.Affine.Point.instDistribMulActionAlgEquiv WeierstrassCurve.Affine.Point.instModuleZModTorsionBy WeierstrassCurve.Affine.Point.instSMulTorsionBy WeierstrassCurve.Affine.Point.instDistribMulActionTorsionBy WeierstrassCurve.Affine.Point.instSMulAlgEquiv WeierstrassCurve.Affine.Point.instSMulCommClassAlgEquivZModTorsionBy AlgebraicCurve.RationalFunctionField.instNontrivialSubtypeUnitsWithZeroMultiplicativeIntMemSubgroupValueGroupRatFuncValuationInftyValuation_definitions AlgebraicCurve.Place.instIsPrimeCenter AlgebraicCurve.Place.instIsFractionRingIntegralClosureAt AlgebraicCurve.Place.instIsTorsionFreeSubtypeMemValuationSubringToValuationSubringIntegralClosureAt AlgebraicCurve.Place.instIsDedekindDomainIntegralClosureAt AlgebraicCurve.Place.instFiniteSubtypeMemValuationSubringToValuationSubringIntegralClosureAt ModularCurve.PhiGen.instNeZeroPhiGenCosetA AlgebraicCurve.instHasLocalResidue_of_hasCanonicalLocalResidueK AlgebraicCurve.instHasCanonicalLocalResidueK_of_hasCanonicalLocalResidueKStar AlgebraicCurve.Place.kw_ffgc_finiteDimensional_adicCompletion instAlgebraSubtypeMemValuationSubring_definitions AlgebraicCurve.Place.kw_ffgc_isScalarTower_integersIntegersCompletion ModularCurve.KwF4gRRTate.instAlgebraKAdicCompletionIntegers AlgebraicCurve.Place.kw_ffgc_continuousSMul_adicCompletionComap AlgebraicCurve.Place.kw_ffgc_isScalarTower_integersCompletionCompletion IsDedekindDomain.HeightOneSpectrum.adicCompletion.instIsDiscreteValuationRingSubtypeMemValuationSubringAdicCompletionIntegers_definitions IsDedekindDomain.HeightOneSpectrum.adicCompletion.instDimensionLEOneSubtypeMemValuationSubringAdicCompletionIntegers_definitions IsDedekindDomain.HeightOneSpectrum.instLiesOverSubtypeAdicCompletionMemValuationSubringAdicCompletionIntegersCompletionIdealAsIdeal IsDedekindDomain.HeightOneSpectrum.adicCompletion.instIsPrincipalIdealRingSubtypeMemValuationSubringAdicCompletionIntegers_definitions IsDedekindDomain.HeightOneSpectrum.adicCompletion.instIsDiscreteValuationRingSubtypeMemSubringIntegerWithZeroMultiplicativeInt_definitions IsDedekindDomain.HeightOneSpectrum.instIsRankOneDiscreteWithZeroMultiplicativeIntAdicCompletionV_definitions AlgebraicCurve.instHasCanonicalLocalResidueK AlgebraicCurve.Place.instAlgebra_restrictResidueField AlgebraicCurve.Place.instIsScalarTower_restrictResidueField AlgebraicCurve.instHasLocalResidue AlgebraicCurve.HasSeparableResidue.of_perfectField_of_isCurveOver AlgebraicCurve.HasSeparableResidue.of_perfectField AlgebraicCurve.Place.instIsLocalHom_restrictSubringHom AlgebraicCurve.instHasCanonicalLocalResidueKStar ModularCurve.KwNo6Pin.isLocalRing_completion ModularCurve.instAlgebraJLineBar ModularCurve.instModuleJLineBar ModularCurve.instIsDomainTensorProduct
attribute [-instance] AlgebraicClosure.Rat.isGalois
attribute [-simp] AlgebraicCurve.IsFrobeniusEndo.frobNormRingHom_apply ModularCurve.frobeniusPushforwardGeomLevelPic0_mk ModularCurve.coe_frobeniusGeomLevelEquiv_apply ModularCurve.coe_frobeniusPushforwardGeomLevelDegZero ModularCurve.heckeFibreGeomLevelPic0OfIsCurveOver_mk ModularCurve.frobeniusGeomLevel_apply_coe ModularCurve.frobeniusPullbackGeomLevelPic0OfIsCurveOver_mk ModularCurve.coe_heckeFibreGeomLevelDegZero ModularCurve.coe_frobeniusPullbackGeomLevelDegZero ModularCurve.frobeniusPullbackGeomLevelPic0_mk ModularCurve.frobeniusPullbackGeomLevel_single ModularCurve.heckeFibreGeomLevelPic0_mk ModularCurve.frobeniusPushforwardGeomLevelPic0OfIsCurveOver_mk ModularCurve.frobeniusPushforwardGeomLevel_single ModularCurve.qExpandAlgC_apply AlgebraicCurve.Divisor.degree_pushforwardAlong AlgebraicCurve.Pic0.coe_degZeroCorrespondence AlgebraicCurve.Place.mem_fiberAlong AlgebraicCurve.coe_frobeniusPushforwardDegZero AlgebraicCurve.IsFrobeniusEndo.coe_frobeniusPullbackDegZero ModularCurve.jqNModC_one ModularCurve.reduceModBivar_C_X ModularCurve.laurentMap_coeff ModularCurve.reduceModBivar_X ModularCurve.laurentMap_single ModularCurve.evalAtJInt_X ModularCurve.evalAtJMod_X ModularCurve.jqNMod_one ModularCurve.aeval_heckeGen ModularCurve.coe_mTorsionGaloisRep_apply ModularCurve.eisensteinSystem_of_dvd ModularCurve.eisensteinSystem_of_not_dvd FreyPackage.mk.sizeOf_spec FreyPackage.mk.injEq WeierstrassCurve.Affine.Point.galoisRepModuleEnd_apply AlgebraicCurve.RationalFunctionField.placeEquivOption_placeInfty AlgebraicCurve.RationalFunctionField.placeEquivOption_symm_some AlgebraicCurve.RationalFunctionField.placeEquivOption_placeOfPoint AlgebraicCurve.RationalFunctionField.placeEquivOption_symm_none AlgebraicCurve.Place.placeOfPrime_toValuationSubring
attribute [-simp] AlgebraicCurve.Place.mem_fiberOver AlgebraicCurve.Place.fiberEquiv_symm_apply AlgebraicCurve.Place.fiberEquiv_apply AlgebraicCurve.Place.centerHeightOneSpectrum_asIdeal ModularCurve.evalAtJqN_X ModularCurve.qTwistFun_coeff ModularCurve.swapBivar_C_X ModularCurve.PhiGen.cosetA_succ ModularCurve.qTwist_coeff ModularCurve.PhiGen.cosetB_zero ModularCurve.PhiGen.cosetA_zero ModularCurve.qTwist_single ModularCurve.swapBivar_X ModularCurve.aeval_toRingHom_X ModularCurve.PhiGen.cosetB_succ ModularForm.val_heckeDiagMatrix ModularForm.heckeU_zero ModularForm.heckeU_zero_left ModularForm.heckeT_zero ModularForm.val_heckeMatrix ModularForm.heckeMatrix_zero ModularForm.heckeT_zero_left ModularForm.heckeDiagMatrix_zero ModularForm.val_upperTriangularGL ModularCurve.coe_towerInclBar ModularCurve.coe_towerSubstBar ModularCurve.coe_heckeBetaBarRingHom ModularCurve.coe_heckeBetaBar ModularCurve.coe_heckeAlphaBar HahnSeries.ramScale_apply AlgebraicCurve.Place.CanonicalLocalResidueDataK.mk.sizeOf_spec AlgebraicCurve.Place.CanonicalLocalResidueDataK.mk.injEq AlgebraicCurve.adeleSingle_coe AlgebraicCurve.kaehlerResidueTermKFam_apply AlgebraicCurve.Place.LocalResidueData.mk.injEq AlgebraicCurve.Place.LocalResidueData.mk.sizeOf_spec AlgebraicCurve.Place.kw_ffgc_adicCompletionComapIntegers_coe AlgebraicCurve.Place.CanonicalLocalResidueDataS.mk.sizeOf_spec AlgebraicCurve.Place.mem_simplePoleSubmodule AlgebraicCurve.Place.coe_uniformizerSubring
attribute [-simp] ModularCurve.Lg37.Lg37CompletionSection.mk.injEq AlgebraicCurve.Place.CoefficientFieldSection.mk.injEq AlgebraicCurve.Place.CanonicalLocalResidueDataS.mk.injEq ModularCurve.Lg37.Lg37CompletionSection.mk.sizeOf_spec AlgebraicCurve.Place.CoefficientFieldSection.mk.sizeOf_spec AlgebraicCurve.Place.poleSubmodule_one AlgebraicCurve.Place.mem_poleSubmodule ModularCurve.eisensteinNumerator_nineteen ModularCurve.eisensteinNumerator_seventeen ModularCurve.eisensteinNumerator_eleven ModularCurve.eisensteinNumerator_five ModularCurve.eisensteinNumerator_seven ModularCurve.eisensteinNumerator_twentythree ModularCurve.eisensteinNumerator_thirteen ModularCurve.constantCoeff_dedekindEtaUnitQ ModularCurve.coe_cuspidalDivisor₀ ModularCurve.coe_baseChangeEquiv_apply ModularCurve.baseChangeHom_tmul

set_option autoImplicit false
set_option synthInstance.maxHeartbeats 1600000
set_option maxHeartbeats 6400000

open AlgebraicCurve ModularCurve

noncomputable section

namespace P2MS4

section Pivot

variable {F : Type} [Field F] [Algebra (AlgebraicClosure ℚ) F] {r : ℕ}

theorem exists_forall_ord_le (hr : 0 < r) (s : Fin r → F) (v : Place (AlgebraicClosure ℚ) F) :
    ∃ i : Fin r, ∀ j : Fin r, v.ord (s i) ≤ v.ord (s j) := by
  classical
  haveI : Nonempty (Fin r) := ⟨⟨0, hr⟩⟩
  obtain ⟨i, -, hi⟩ := Finset.exists_min_image Finset.univ (fun i => v.ord (s i)) Finset.univ_nonempty
  exact ⟨i, fun j => hi j (Finset.mem_univ j)⟩

theorem ord_pivot_le (hr : 0 < r) (s : Fin r → F) (v : Place (AlgebraicClosure ℚ) F) (j : Fin r) :
    v.ord (s (pivotIndex s v hr)) ≤ v.ord (s j) := by
  classical
  have hex := exists_forall_ord_le hr s v
  have : pivotIndex s v hr = Classical.choose hex := by rw [pivotIndex, dif_pos hex]
  rw [this]
  exact Classical.choose_spec hex j

theorem evalVec_apply (hr : 0 < r) (s : Fin r → F) (v : Place (AlgebraicClosure ℚ) F) (i : Fin r) :
    evalVec s v i = v.evalAt (s i * (s (pivotIndex s v hr))⁻¹) := by
  rw [evalVec]
  simp only [dif_pos hr]

end Pivot

section AbsHeight

end AbsHeight

section Eval

variable {F : Type} [Field F] [Algebra (AlgebraicClosure ℚ) F]

theorem evalAt_add_of_mem (v : Place (AlgebraicClosure ℚ) F) (hv : v.IsRational) {f g : F}
    (hf : f ∈ v.toValuationSubring) (hg : g ∈ v.toValuationSubring) :
    v.evalAt (f + g) = v.evalAt f + v.evalAt g := by
  apply v.algebraMap_residueField_injective
  rw [map_add, v.algebraMap_evalAt hv (add_mem hf hg), v.algebraMap_evalAt hv hf,
    v.algebraMap_evalAt hv hg, ← map_add]
  rfl

theorem smul_mem_of_mem (v : Place (AlgebraicClosure ℚ) F) (a : AlgebraicClosure ℚ) {f : F}
    (hf : f ∈ v.toValuationSubring) : a • f ∈ v.toValuationSubring := by
  rw [Algebra.smul_def]
  exact mul_mem (v.algebraMap_mem' a) hf

theorem evalAt_smul_of_mem (v : Place (AlgebraicClosure ℚ) F) (hv : v.IsRational)
    (a : AlgebraicClosure ℚ) {f : F} (hf : f ∈ v.toValuationSubring) :
    v.evalAt (a • f) = a * v.evalAt f := by
  rw [Algebra.smul_def, v.evalAt_mul_of_mem hv (v.algebraMap_mem' a) hf, v.evalAt_algebraMap_eq]

theorem sum_smul_mem {ι : Type} (S : Finset ι) (v : Place (AlgebraicClosure ℚ) F)
    (c : ι → AlgebraicClosure ℚ) {f : ι → F} (hf : ∀ i, f i ∈ v.toValuationSubring) :
    (∑ i ∈ S, c i • f i) ∈ v.toValuationSubring :=
  sum_mem fun i _ => smul_mem_of_mem v (c i) (hf i)

theorem evalAt_sum_smul_of_mem {ι : Type} (S : Finset ι) (v : Place (AlgebraicClosure ℚ) F)
    (hv : v.IsRational) (c : ι → AlgebraicClosure ℚ) {f : ι → F}
    (hf : ∀ i, f i ∈ v.toValuationSubring) :
    v.evalAt (∑ i ∈ S, c i • f i) = ∑ i ∈ S, c i * v.evalAt (f i) := by
  classical
  induction S using Finset.induction_on with
  | empty => simp only [Finset.sum_empty]; exact (v.evalAt_algebraMap_eq 0 ▸ by rw [map_zero])
  | insert a S ha ih =>
    rw [Finset.sum_insert ha, Finset.sum_insert ha,
      evalAt_add_of_mem v hv (smul_mem_of_mem v _ (hf a)) (sum_smul_mem S v c hf),
      evalAt_smul_of_mem v hv _ (hf a), ih]

end Eval

section Linear

end Linear

section Orders

variable {F : Type} [Field F] [Algebra (AlgebraicClosure ℚ) F]

theorem ord_pivot_eq {r : ℕ} (hr : 0 < r) (f : Fin r → F) (hf : ∀ i, f i ≠ 0)
    (D : Divisor (AlgebraicClosure ℚ) F) (hfD : ∀ i, f i ∈ riemannRochSpace D)
    (v : Place (AlgebraicClosure ℚ) F) (hex : ∃ i, v.ord (f i) + D v = 0) :
    v.ord (f (pivotIndex f v hr)) = -D v := by
  obtain ⟨i, hi⟩ := hex
  apply le_antisymm
  · have := ord_pivot_le hr f v i; linarith
  · have := (mem_riemannRochSpace_iff.mp (hfD _) v).resolve_left (hf (pivotIndex f v hr)); linarith

end Orders

section EasyLin

variable {F : Type} [Field F] [Algebra (AlgebraicClosure ℚ) F] {a b : ℕ}

end EasyLin

section RRGeneric

variable {K F : Type*} [Field K] [Field F] [Algebra K F]

theorem ne_zero_of_notMem {D : Divisor K F} {f : F} (hf : f ∉ riemannRochSpace D) : f ≠ 0 := by
  rintro rfl; exact hf (zero_mem _)

theorem ord_eq_of_mem_notMem {D : Divisor K F} {f : F} (w : Place K F)
    (hf : f ∈ riemannRochSpace D) (hf' : f ∉ riemannRochSpace (D - Finsupp.single w 1)) :
    w.ord f + D w = 0 := by
  classical
  have hf0 := ne_zero_of_notMem hf'
  have hge : -D w ≤ w.ord f := ((mem_riemannRochSpace_iff.mp hf) w).resolve_left hf0
  have hlt : w.ord f < -D w + 1 := by
    by_contra hge'
    push Not at hge'
    apply hf'
    rw [mem_riemannRochSpace_iff]
    intro v
    by_cases hv : v = w
    · subst hv; right
      rw [Finsupp.sub_apply, Finsupp.single_apply, if_pos rfl]; linarith
    · rcases (mem_riemannRochSpace_iff.mp hf) v with h | h
      · exact Or.inl h
      · right
        rw [Finsupp.sub_apply, Finsupp.single_apply, if_neg (Ne.symm hv), sub_zero]; exact h
  omega

theorem exists_index_notMem_of_span_eq {ι : Type*} (x : ι → F) {D : Divisor K F}
    (hspan : Submodule.span K (Set.range x) = riemannRochSpace D) (w : Place K F)
    (h : ∃ f ∈ riemannRochSpace D, f ∉ riemannRochSpace (D - Finsupp.single w 1)) :
    ∃ i, x i ∉ riemannRochSpace (D - Finsupp.single w 1) := by
  by_contra hall
  push Not at hall
  obtain ⟨f, hf, hf'⟩ := h
  apply hf'
  have hle : Submodule.span K (Set.range x) ≤ riemannRochSpace (D - Finsupp.single w 1) :=
    Submodule.span_le.mpr (by rintro _ ⟨i, rfl⟩; exact hall i)
  exact hle (hspan ▸ hf)

theorem mem_of_span_eq {ι : Type*} (x : ι → F) {D : Divisor K F}
    (hspan : Submodule.span K (Set.range x) = riemannRochSpace D) (i : ι) : x i ∈ riemannRochSpace D :=
  hspan ▸ Submodule.subset_span ⟨i, rfl⟩

theorem exists_mem_notMem_of_finrank_ne (D : Divisor K F) (w : Place K F)
    (h : Module.finrank K (riemannRochSpace D) ≠
      Module.finrank K (riemannRochSpace (D - Finsupp.single w 1))) :
    ∃ f ∈ riemannRochSpace D, f ∉ riemannRochSpace (D - Finsupp.single w 1) := by
  classical
  have hle : riemannRochSpace (D - Finsupp.single w 1) ≤ riemannRochSpace D := by
    refine lSpace_mono (Finsupp.le_def.mpr fun v => ?_)
    rw [Finsupp.sub_apply, Finsupp.single_apply]
    split_ifs <;> omega
  have hne : riemannRochSpace (D - Finsupp.single w 1) ≠ riemannRochSpace D := by
    intro heq; exact h (by rw [heq])
  obtain ⟨f, hf, hnf⟩ := SetLike.exists_of_lt (lt_of_le_of_ne hle hne)
  exact ⟨f, hf, hnf⟩

end RRGeneric

section Families

variable {F : Type} [Field F] [Algebra (AlgebraicClosure ℚ) F]

end Families

section Bar

variable (N : ℕ) [NeZero N]

theorem ell_eq_bar (D : Divisor (AlgebraicClosure ℚ) (modularFunctionFieldBar N))
    (hD : 2 * (genusFF (AlgebraicClosure ℚ) (modularFunctionFieldBar N) : ℤ) - 1 ≤ Divisor.degree D) :
    (ell D : ℤ) = Divisor.degree D + 1 - (genusFF (AlgebraicClosure ℚ) (modularFunctionFieldBar N) : ℤ) := by
  classical
  haveI hCO : IsCurveOver (AlgebraicClosure ℚ) (modularFunctionFieldBar N) := isCurveOver_modularFunctionFieldBar N
  haveI hCD : HasCanonicalDivisor (K := AlgebraicClosure ℚ) (F := modularFunctionFieldBar N) :=
    hasCanonicalDivisor_modularFunctionFieldBar N
  haveI : Algebra.EssFiniteType (AlgebraicClosure ℚ) (modularFunctionFieldBar N) := essFiniteType_modularFunctionFieldBar N
  haveI : PerfectField (AlgebraicClosure ℚ) := PerfectField.ofCharZero
  haveI hDCG : ∀ w : Place (AlgebraicClosure ℚ) (modularFunctionFieldBar N), w.DCoordGenerates :=
    AlgebraicCurve.dCoordGenerates_of_isCurveOver
  have hRR : FunctionFieldRiemannRoch (AlgebraicClosure ℚ) (modularFunctionFieldBar N) :=
    functionFieldRiemannRoch_modularFunctionFieldBar N
  obtain ⟨ω, hω⟩ := exists_ne (0 : Ω[(modularFunctionFieldBar N)⁄(AlgebraicClosure ℚ)])
  have hdegK := degree_canonicalDivisorOf_modularFunctionFieldBar N hω
  have hgen := genus_eq_genusFF_modularFunctionFieldBar N
  have h1 := hRR hω D
  have hneg : Divisor.degree (canonicalDivisorOf hω - D) < 0 := by
    rw [map_sub, hdegK, hgen]; linarith
  have hell : ell (canonicalDivisorOf hω - D) = 0 := by
    show Module.finrank _ (LSpace _) = 0
    rw [AlgebraicCurve.lSpace_eq_bot_of_degree_neg hneg, finrank_bot]
  rw [hell, hgen] at h1
  push_cast at h1
  linarith

scoped instance finiteDimensional_lSpace_bar (D : Divisor (AlgebraicClosure ℚ) (modularFunctionFieldBar N)) :
    FiniteDimensional (AlgebraicClosure ℚ) (riemannRochSpace D) := by
  haveI : IsCurveOver (AlgebraicClosure ℚ) (modularFunctionFieldBar N) := isCurveOver_modularFunctionFieldBar N
  haveI : FiniteDimensional (AlgebraicClosure ℚ) (LSpace (0 : Divisor (AlgebraicClosure ℚ) (modularFunctionFieldBar N))) :=
    RationalFunctionField.finiteDimensional_lSpace_zero_of_constantsAreBase _ _
      (constantsAreBase_laurentBaseChange_modularFunctionFieldFull (AlgebraicClosure ℚ) N)
  exact finiteDimensional_lSpace D

theorem isRational_bar (v : Place (AlgebraicClosure ℚ) (modularFunctionFieldBar N)) : v.IsRational :=
  (Place.isRational_iff_deg_eq_one v).mpr (deg_eq_one_modularFunctionFieldBar N v)

theorem exists_mem_notMem_bar (D : Divisor (AlgebraicClosure ℚ) (modularFunctionFieldBar N))
    (hD : 2 * (genusFF (AlgebraicClosure ℚ) (modularFunctionFieldBar N) : ℤ) ≤ Divisor.degree D)
    (w : Place (AlgebraicClosure ℚ) (modularFunctionFieldBar N)) :
    ∃ f ∈ riemannRochSpace D, f ∉ riemannRochSpace (D - Finsupp.single w 1) := by
  apply exists_mem_notMem_of_finrank_ne
  have e1 := ell_eq_bar N D (by omega)
  have hdeg' : Divisor.degree (D - Finsupp.single w 1) = Divisor.degree D - 1 := by
    rw [map_sub, Divisor.degree_single, deg_eq_one_modularFunctionFieldBar N w]; push_cast; ring
  have e2 := ell_eq_bar N (D - Finsupp.single w 1) (by rw [hdeg']; omega)
  rw [hdeg'] at e2
  intro heq
  have : (ell D : ℤ) = (ell (D - Finsupp.single w 1) : ℤ) := by
    unfold ell LSpace; exact_mod_cast heq
  omega

theorem bpf_of_span_eq {ι : Type*} (x : ι → modularFunctionFieldBar N)
    {D : Divisor (AlgebraicClosure ℚ) (modularFunctionFieldBar N)}
    (hspan : Submodule.span (AlgebraicClosure ℚ) (Set.range x) = riemannRochSpace D)
    (hD : 2 * (genusFF (AlgebraicClosure ℚ) (modularFunctionFieldBar N) : ℤ) ≤ Divisor.degree D) :
    ∀ w : Place (AlgebraicClosure ℚ) (modularFunctionFieldBar N), ∃ i, w.ord (x i) + D w = 0 := by
  intro w
  obtain ⟨i, hi⟩ := exists_index_notMem_of_span_eq x hspan w (exists_mem_notMem_bar N D hD w)
  exact ⟨i, ord_eq_of_mem_notMem w (mem_of_span_eq x hspan i) hi⟩

end Bar

end P2MS4
p2m_reactivate "P2MW.S_ModularCurve_JZero_exists_isHomogeneous_aeval_eq_zero_and_eval_ne_zero.P2MS4"

namespace P2MS4

section Chord

variable {N : ℕ} [NeZero N]

theorem degree_embDivisor : (embDivisor N).degree = (embDegree N : ℤ) := by
  rw [ModularCurve.embDivisor, map_zsmul, Divisor.degree_single, deg_eq_one_modularFunctionFieldBar N]
  simp

theorem two_g_le_degree_embDivisor :
    2 * (genusFF (AlgebraicClosure ℚ) (modularFunctionFieldBar N) : ℤ) ≤ (embDivisor N).degree := by
  rw [degree_embDivisor, ModularCurve.embDegree]; push_cast; omega

theorem ord_nonneg_of_mem {F : Type} [Field F] [Algebra (AlgebraicClosure ℚ) F] (v : Place (AlgebraicClosure ℚ) F)
    {f : F} (hf : f ≠ 0) (h : f ∈ v.toValuationSubring) : 0 ≤ v.ord f :=
  ((v.adicValuation_le_one_iff).mp (v.adicValuation_le_one_of_mem h)).resolve_left hf

theorem ord_pos_of_evalAt_eq_zero {F : Type} [Field F] [Algebra (AlgebraicClosure ℚ) F] (v : Place (AlgebraicClosure ℚ) F)
    (hv : v.IsRational) {f : F} (hf : f ≠ 0) (h : f ∈ v.toValuationSubring) (h0 : v.evalAt f = 0) : 0 < v.ord f := by
  rcases (ord_nonneg_of_mem v hf h).lt_or_eq with hlt | heq
  · exact hlt
  · exact absurd h0 (v.evalAt_ne_zero_of_ord_eq_zero hv hf heq.symm)

variable {r : ℕ}

theorem emb_ne_zero {s : Fin r → modularFunctionFieldBar N} (hs : IsEmbBasis N s) (i : Fin r) : s i ≠ 0 := hs.1.ne_zero i

theorem emb_mem {s : Fin r → modularFunctionFieldBar N} (hs : IsEmbBasis N s) (i : Fin r) : s i ∈ riemannRochSpace (embDivisor N) :=
  mem_of_span_eq s hs.2 i

theorem emb_bpf {s : Fin r → modularFunctionFieldBar N} (hs : IsEmbBasis N s) :
    ∀ w : Place (AlgebraicClosure ℚ) (modularFunctionFieldBar N), ∃ i, w.ord (s i) + embDivisor N w = 0 :=
  bpf_of_span_eq N s hs.2 two_g_le_degree_embDivisor

theorem ord_emb_pivot (hr : 0 < r) {s : Fin r → modularFunctionFieldBar N} (hs : IsEmbBasis N s)
    (w : Place (AlgebraicClosure ℚ) (modularFunctionFieldBar N)) :
    w.ord (s (pivotIndex s w hr)) = -embDivisor N w :=
  ord_pivot_eq hr s (emb_ne_zero hs) (embDivisor N) (emb_mem hs) w (emb_bpf hs w)

end Chord
p2m_reactivate "P2MW.S_ModularCurve_JZero_exists_isHomogeneous_aeval_eq_zero_and_eval_ne_zero.P2MS4"

end P2MS4
p2m_reactivate "P2MW.S_ModularCurve_JZero_exists_isHomogeneous_aeval_eq_zero_and_eval_ne_zero.P2MS4"

namespace P2MS4

section ProjAt

variable {F : Type} [Field F] [Algebra (AlgebraicClosure ℚ) F] {r : ℕ}

variable (hr : 0 < r) {s : Fin r → F} (hs0 : ∀ i, s i ≠ 0) (hli : LinearIndependent (AlgebraicClosure ℚ) s)

variable {D : Divisor (AlgebraicClosure ℚ) F}
  (hsD : Submodule.span (AlgebraicClosure ℚ) (Set.range s) = riemannRochSpace D)
  (hbpf : ∀ w : Place (AlgebraicClosure ℚ) F, ∃ i, w.ord (s i) + D w = 0)
  (hrat : ∀ v : Place (AlgebraicClosure ℚ) F, v.IsRational)

end ProjAt
p2m_reactivate "P2MW.S_ModularCurve_JZero_exists_isHomogeneous_aeval_eq_zero_and_eval_ne_zero.P2MS4"

end P2MS4
p2m_reactivate "P2MW.S_ModularCurve_JZero_exists_isHomogeneous_aeval_eq_zero_and_eval_ne_zero.P2MS4"

namespace P2MS4

section Core

variable {N : ℕ} [NeZero N] {r : ℕ}

theorem card_emb_eq {s : Fin r → modularFunctionFieldBar N} (hs : IsEmbBasis N s) :
    (r : ℤ) = (genusFF (AlgebraicClosure ℚ) (modularFunctionFieldBar N) : ℤ) + 2 := by
  have h1 : Module.finrank (AlgebraicClosure ℚ) (riemannRochSpace (embDivisor N)) = r := by
    rw [← hs.2, finrank_span_eq_card hs.1, Fintype.card_fin]
  have h2 := ell_eq_bar N (embDivisor N)
    (by rw [degree_embDivisor, ModularCurve.embDegree]; push_cast; omega)
  have h3 : (ell (embDivisor N) : ℤ) = r := by unfold ell LSpace; exact_mod_cast h1
  rw [degree_embDivisor, ModularCurve.embDegree] at h2
  push_cast at h2
  omega

theorem two_le_card_emb {s : Fin r → modularFunctionFieldBar N} (hs : IsEmbBasis N s) : 2 ≤ r := by
  have := card_emb_eq hs; omega

end Core
p2m_reactivate "P2MW.S_ModularCurve_JZero_exists_isHomogeneous_aeval_eq_zero_and_eval_ne_zero.P2MS4"

end P2MS4
p2m_reactivate "P2MW.S_ModularCurve_JZero_exists_isHomogeneous_aeval_eq_zero_and_eval_ne_zero.P2MS4"

namespace P2MC25

open P2MS4

variable {N : ℕ} [NeZero N] {r : ℕ}

theorem rr_pow : ∀ m : ℕ, 1 ≤ m →
    riemannRochSpace (embDivisor N) ^ m = riemannRochSpace ((m : ℤ) • embDivisor N)
  | 0 => fun h => absurd h (by norm_num)
  | 1 => fun _ => by rw [pow_one, Nat.cast_one, one_zsmul]
  | 2 => fun _ => by
    rw [pow_two, ModularCurve.JZero.riemannRochSpace_embDivisor_mul_self N]; norm_num
  | (m + 3) => fun _ => by
    have ih := rr_pow (m + 2) (by omega)
    rw [pow_succ, ih, mul_comm, ModularCurve.JZero.riemannRochSpace_embDivisor_mul_eq N (m + 2) (by omega)]
    push_cast
    ring_nf

theorem span_monomials {s : Fin r → modularFunctionFieldBar N} (hs : IsEmbBasis N s) (m : ℕ) (hm : 1 ≤ m) :
    Submodule.span (AlgebraicClosure ℚ) (Set.range fun φ : Fin m → Fin r => ∏ l, s (φ l))
      = riemannRochSpace ((m : ℤ) • embDivisor N) := by
  classical
  rw [← rr_pow (N := N) m hm, ← hs.2, Submodule.span_pow]
  apply le_antisymm
  · rw [Submodule.span_le]
    rintro _ ⟨φ, rfl⟩
    apply Submodule.subset_span
    rw [Set.mem_pow]
    exact ⟨fun l => ⟨s (φ l), ⟨φ l, rfl⟩⟩, by rw [List.prod_ofFn]⟩
  · rw [Submodule.span_le]
    intro f hf
    rw [Set.mem_pow] at hf
    obtain ⟨g, hg⟩ := hf
    apply Submodule.subset_span
    choose φ hφ using fun l => (g l).2
    refine ⟨φ, ?_⟩
    rw [← hg, List.prod_ofFn]
    exact Finset.prod_congr rfl fun l _ => hφ l

noncomputable def formOf (m : ℕ) (c : (Fin m → Fin r) → AlgebraicClosure ℚ) : MvPolynomial (Fin r) (AlgebraicClosure ℚ) :=
  ∑ φ : Fin m → Fin r, MvPolynomial.C (c φ) * ∏ l, MvPolynomial.X (φ l)

theorem formOf_isHomogeneous (m : ℕ) (c : (Fin m → Fin r) → AlgebraicClosure ℚ) : (formOf m c).IsHomogeneous m := by
  classical
  unfold formOf
  refine MvPolynomial.IsHomogeneous.sum _ _ _ fun φ _ => ?_
  apply MvPolynomial.IsHomogeneous.C_mul
  have := MvPolynomial.IsHomogeneous.prod Finset.univ (fun l => (MvPolynomial.X (φ l) : MvPolynomial (Fin r) (AlgebraicClosure ℚ)))
    (fun _ => 1) (fun l _ => MvPolynomial.isHomogeneous_X _ _)
  simpa using this

theorem aeval_formOf (s : Fin r → modularFunctionFieldBar N) (m : ℕ) (c : (Fin m → Fin r) → AlgebraicClosure ℚ) :
    MvPolynomial.aeval s (formOf m c) = ∑ φ : Fin m → Fin r, c φ • ∏ l, s (φ l) := by
  classical
  unfold formOf
  rw [map_sum]
  refine Finset.sum_congr rfl fun φ _ => ?_
  rw [map_mul, MvPolynomial.aeval_C, map_prod, Algebra.smul_def]
  congr 1
  exact Finset.prod_congr rfl fun l _ => MvPolynomial.aeval_X s (φ l)

theorem exists_form_of_mem {s : Fin r → modularFunctionFieldBar N} (hs : IsEmbBasis N s) (m : ℕ) {f : modularFunctionFieldBar N}
    (hf : f ∈ riemannRochSpace ((m : ℤ) • embDivisor N)) :
    ∃ P : MvPolynomial (Fin r) (AlgebraicClosure ℚ), P.IsHomogeneous m ∧ MvPolynomial.aeval s P = f := by
  classical
  rcases Nat.eq_zero_or_pos m with rfl | hm
  ·
    have hCB : ConstantsAreBase (AlgebraicClosure ℚ) (modularFunctionFieldBar N) :=
      constantsAreBase_laurentBaseChange_modularFunctionFieldFull (AlgebraicClosure ℚ) N
    have hmem : f ∈ LSpace (0 : Divisor (AlgebraicClosure ℚ) (modularFunctionFieldBar N)) := by rwa [Nat.cast_zero, zero_smul] at hf
    rw [hCB] at hmem
    obtain ⟨c, hc⟩ := hmem
    refine ⟨MvPolynomial.C c, MvPolynomial.isHomogeneous_C _ _, ?_⟩
    rw [MvPolynomial.aeval_C, ← hc]; rfl
  · rw [← span_monomials hs m hm] at hf
    obtain ⟨c, hc⟩ := (Submodule.mem_span_range_iff_exists_fun (AlgebraicClosure ℚ)).mp hf
    exact ⟨formOf m c, formOf_isHomogeneous m c, by rw [aeval_formOf, hc]⟩

noncomputable def linForm (a : Fin r → AlgebraicClosure ℚ) : MvPolynomial (Fin r) (AlgebraicClosure ℚ) :=
  ∑ i, MvPolynomial.C (a i) * MvPolynomial.X i

theorem linForm_isHomogeneous (a : Fin r → AlgebraicClosure ℚ) : (linForm a).IsHomogeneous 1 := by
  unfold linForm
  exact MvPolynomial.IsHomogeneous.sum _ _ _ fun i _ => (MvPolynomial.isHomogeneous_X _ i).C_mul _

theorem eval_linForm (a x : Fin r → AlgebraicClosure ℚ) : MvPolynomial.eval x (linForm a) = ∑ i, a i * x i := by
  unfold linForm; simp [map_sum, MvPolynomial.eval_C, MvPolynomial.eval_X]

theorem aeval_linForm (s : Fin r → modularFunctionFieldBar N) (a : Fin r → AlgebraicClosure ℚ) :
    MvPolynomial.aeval s (linForm a) = ∑ i, a i • s i := by
  unfold linForm
  rw [map_sum]
  exact Finset.sum_congr rfl fun i _ => by rw [map_mul, MvPolynomial.aeval_C, MvPolynomial.aeval_X, Algebra.smul_def]

variable {s : Fin r → modularFunctionFieldBar N}

theorem aeval_linForm_ne_zero (hs : IsEmbBasis N s) {a : Fin r → AlgebraicClosure ℚ} (ha : a ≠ 0) :
    MvPolynomial.aeval s (linForm a) ≠ 0 := by
  rw [aeval_linForm]
  intro h0
  exact ha (funext fun i => Fintype.linearIndependent_iff.mp hs.1 a h0 i)

theorem aeval_linForm_mem (hs : IsEmbBasis N s) (a : Fin r → AlgebraicClosure ℚ) :
    MvPolynomial.aeval s (linForm a) ∈ riemannRochSpace (embDivisor N) := by
  rw [aeval_linForm]
  exact Submodule.sum_mem _ fun i _ => Submodule.smul_mem _ _ (emb_mem hs i)

theorem one_le_ord_add_of_dot_eq_zero (hs : IsEmbBasis N s) (hr : 0 < r) {c : Fin r → AlgebraicClosure ℚ} (hc : c ≠ 0)
    (w : Place (AlgebraicClosure ℚ) (modularFunctionFieldBar N)) (hcw : ∑ i, c i * evalVec s w i = 0) :
    1 ≤ w.ord (MvPolynomial.aeval s (linForm c)) + embDivisor N w := by
  have hrat := isRational_bar N w
  have hs0 := emb_ne_zero hs
  set piv := s (pivotIndex s w hr) with hpiv
  have hpiv0 : piv ≠ 0 := hs0 _
  have hordpiv : w.ord piv = -embDivisor N w := ord_emb_pivot hr hs w

  have hreg : ∀ i, s i * piv⁻¹ ∈ w.toValuationSubring := fun i => by
    refine w.mem_toValuationSubring_of_ord_nonneg_alt (mul_ne_zero (hs0 i) (inv_ne_zero hpiv0)) ?_
    rw [Place.ord_mul _ (hs0 i) (inv_ne_zero hpiv0), Place.ord_inv, hordpiv]
    have := ((mem_riemannRochSpace_iff.mp (emb_mem hs i)) w).resolve_left (hs0 i)
    linarith
  have hsum := evalAt_sum_smul_of_mem Finset.univ w hrat c (f := fun i => s i * piv⁻¹) hreg
  have hval : w.evalAt (∑ i, c i • (s i * piv⁻¹)) = 0 := by
    rw [hsum, ← hcw]
    refine Finset.sum_congr rfl fun i _ => ?_
    rw [evalVec_apply hr]
  have hℓ0 : MvPolynomial.aeval s (linForm c) ≠ 0 := aeval_linForm_ne_zero hs hc
  have hfac : ∑ i, c i • (s i * piv⁻¹) = MvPolynomial.aeval s (linForm c) * piv⁻¹ := by
    rw [aeval_linForm, Finset.sum_mul]
    exact Finset.sum_congr rfl fun i _ => by rw [smul_mul_assoc]
  have hne : MvPolynomial.aeval s (linForm c) * piv⁻¹ ≠ 0 := mul_ne_zero hℓ0 (inv_ne_zero hpiv0)
  have hmem : MvPolynomial.aeval s (linForm c) * piv⁻¹ ∈ w.toValuationSubring := by
    rw [← hfac]; exact Subring.sum_mem _ fun i _ => by
      rw [Algebra.smul_def]; exact Subring.mul_mem _ (w.algebraMap_mem' _) (hreg i)
  rw [hfac] at hval
  have hpos : 0 < w.ord (MvPolynomial.aeval s (linForm c) * piv⁻¹) :=
    ord_pos_of_evalAt_eq_zero w hrat hne hmem hval
  rw [Place.ord_mul _ hℓ0 (inv_ne_zero hpiv0), Place.ord_inv, hordpiv] at hpos
  linarith

theorem exists_covector {K : Type*} [Field K] {n : ℕ} (x v : Fin n → K) (i₀ : Fin n) (hx : x i₀ ≠ 0)
    (hv : ∀ t : K, v ≠ t • x) : ∃ c : Fin n → K, c ≠ 0 ∧ ∑ i, c i * x i = 0 ∧ ∑ i, c i * v i ≠ 0 := by
  classical
  by_contra hall
  push_neg at hall

  have key : ∀ j, x i₀ * v j - x j * v i₀ = 0 := by
    intro j
    by_cases hj : j = i₀
    · subst hj; ring
    set c : Fin n → K := fun i => if i = j then x i₀ else if i = i₀ then -x j else 0 with hc
    have hc0 : c ≠ 0 := fun h => by
      have := congrFun h j; simp [hc] at this; exact hx this
    have hcx : ∑ i, c i * x i = 0 := by
      rw [Finset.sum_eq_add_of_mem (a := j) (b := i₀) (Finset.mem_univ _) (Finset.mem_univ _) hj]
      · simp [hc, hj, Ne.symm hj]; ring
      · intro i _ hij; simp [hc, hij.1, hij.2]
    have := hall c hc0 hcx
    rw [Finset.sum_eq_add_of_mem (a := j) (b := i₀) (Finset.mem_univ _) (Finset.mem_univ _) hj] at this
    · simp [hc, hj, Ne.symm hj] at this; linear_combination this
    · intro i _ hij; simp [hc, hij.1, hij.2]
  apply hv (v i₀ / x i₀)
  funext j
  have hk := key j
  rw [Pi.smul_apply, smul_eq_mul]
  field_simp
  linear_combination hk

theorem ord_pow' (w : Place (AlgebraicClosure ℚ) (modularFunctionFieldBar N)) {f : modularFunctionFieldBar N} (hf : f ≠ 0) : ∀ n : ℕ, w.ord (f ^ n) = n * w.ord f
  | 0 => by rw [pow_zero, Place.ord_one]; simp
  | n + 1 => by rw [pow_succ, Place.ord_mul _ (pow_ne_zero _ hf) hf, ord_pow' w hf n]; push_cast; ring

theorem ord_prod_pow {ι : Type*} (S : Finset ι) (f : ι → modularFunctionFieldBar N) (n : ι → ℕ) (hf : ∀ i ∈ S, f i ≠ 0)
    (w : Place (AlgebraicClosure ℚ) (modularFunctionFieldBar N)) :
    (∏ i ∈ S, f i ^ n i) ≠ 0 ∧ w.ord (∏ i ∈ S, f i ^ n i) = ∑ i ∈ S, (n i : ℤ) * w.ord (f i) := by
  classical
  induction S using Finset.induction_on with
  | empty => simp
  | insert a S ha ih =>
    obtain ⟨h0, hord⟩ := ih fun i hi => hf i (Finset.mem_insert_of_mem hi)
    have ha0 : f a ^ n a ≠ 0 := pow_ne_zero _ (hf a (Finset.mem_insert_self a S))
    rw [Finset.prod_insert ha, Finset.sum_insert ha]
    refine ⟨mul_ne_zero ha0 h0, ?_⟩
    rw [Place.ord_mul _ ha0 h0, ord_pow' _ (hf a (Finset.mem_insert_self a S)), hord]

theorem main (hs : IsEmbBasis N s) (v : Fin r → AlgebraicClosure ℚ)
    (hv : ∀ (Q : Place (AlgebraicClosure ℚ) (modularFunctionFieldBar N)) (c : AlgebraicClosure ℚ), v ≠ c • evalVec s Q) :
    ∃ (k : ℕ) (Φ : MvPolynomial (Fin r) (AlgebraicClosure ℚ)),
      Φ.IsHomogeneous k ∧ MvPolynomial.aeval s Φ = 0 ∧ MvPolynomial.eval v Φ ≠ 0 := by
  classical

  have h2 : 2 ≤ r := two_le_card_emb hs
  have hr : 0 < r := by omega
  have hs0 := emb_ne_zero hs
  obtain ⟨Q₀⟩ : Nonempty (Place (AlgebraicClosure ℚ) (modularFunctionFieldBar N)) := ⟨cuspInftyBar N⟩
  have hv0 : v ≠ 0 := fun h => hv Q₀ 0 (by rw [h, zero_smul])
  obtain ⟨i₀, hi₀⟩ : ∃ i, v i ≠ 0 := by by_contra h; push_neg at h; exact hv0 (funext h)
  obtain ⟨j₀, hj₀⟩ : ∃ j : Fin r, j ≠ i₀ := by
    by_contra h; push_neg at h
    have : Fintype.card (Fin r) ≤ 1 := Fintype.card_le_one_iff.mpr fun a b => by rw [h a, h b]
    rw [Fintype.card_fin] at this; omega

  set a : Fin r → AlgebraicClosure ℚ := fun i => if i = i₀ then v j₀ else if i = j₀ then -v i₀ else 0 with hadef
  have ha0 : a ≠ 0 := fun h => by
    have := congrFun h j₀; simp [hadef, hj₀] at this; exact hi₀ this
  have hav : ∑ i, a i * v i = 0 := by
    rw [Finset.sum_eq_add_of_mem (a := i₀) (b := j₀) (Finset.mem_univ _) (Finset.mem_univ _) (Ne.symm hj₀)]
    · simp [hadef, hj₀]; ring
    · intro i _ hii; simp [hadef, hii.1, hii.2]
  set u := MvPolynomial.aeval s (linForm a) with hu
  have hu0 : u ≠ 0 := aeval_linForm_ne_zero hs ha0
  have huE : u ∈ riemannRochSpace (embDivisor N) := aeval_linForm_mem hs a

  obtain ⟨Du, hDu, hDudeg⟩ := (hasPrincipalDivisors_modularFunctionFieldBar_unconditional N).exists_divisor u hu0
  set Za : Divisor (AlgebraicClosure ℚ) (modularFunctionFieldBar N) := Du + embDivisor N with hZa
  have hZa_apply : ∀ w, Za w = w.ord u + embDivisor N w := fun w => by rw [hZa, Finsupp.add_apply, hDu]
  have hZa0 : ∀ w, 0 ≤ Za w := fun w => by
    rw [hZa_apply]; have := ((mem_riemannRochSpace_iff.mp huE) w).resolve_left hu0; linarith
  set S := Za.support with hS
  set n : Place (AlgebraicClosure ℚ) (modularFunctionFieldBar N) → ℕ := fun w => (Za w).toNat with hn
  have hnZ : ∀ w, (n w : ℤ) = Za w := fun w => Int.toNat_of_nonneg (hZa0 w)

  have hcov : ∀ w : Place (AlgebraicClosure ℚ) (modularFunctionFieldBar N), ∃ c : Fin r → AlgebraicClosure ℚ, c ≠ 0 ∧ ∑ i, c i * evalVec s w i = 0 ∧ ∑ i, c i * v i ≠ 0 := by
    intro w
    refine exists_covector (evalVec s w) v (pivotIndex s w hr) ?_ fun t => hv w t
    rw [evalVec_apply hr, mul_inv_cancel₀ (hs0 _), Place.evalAt_one]; exact one_ne_zero
  choose c hc0 hcx hcv using hcov

  set G : MvPolynomial (Fin r) (AlgebraicClosure ℚ) := ∏ w ∈ S, linForm (c w) ^ n w with hG
  set k : ℕ := ∑ w ∈ S, n w with hk
  have hGhom : G.IsHomogeneous k := by
    rw [hG, hk]
    refine MvPolynomial.IsHomogeneous.prod S _ _ fun w _ => ?_
    have := (linForm_isHomogeneous (c w)).pow (n w)
    rwa [one_mul] at this
  have hGv : MvPolynomial.eval v G ≠ 0 := by
    rw [hG, map_prod]
    exact Finset.prod_ne_zero_iff.mpr fun w _ => by rw [map_pow, eval_linForm]; exact pow_ne_zero _ (hcv w)

  set ℓ : Place (AlgebraicClosure ℚ) (modularFunctionFieldBar N) → modularFunctionFieldBar N := fun w => MvPolynomial.aeval s (linForm (c w)) with hℓ
  have hℓ0 : ∀ w, ℓ w ≠ 0 := fun w => aeval_linForm_ne_zero hs (hc0 w)
  have hGs : MvPolynomial.aeval s G = ∏ w ∈ S, ℓ w ^ n w := by rw [hG, map_prod]; simp only [map_pow]; rfl
  have hGs0 : (∏ w ∈ S, ℓ w ^ n w) ≠ 0 := (ord_prod_pow S ℓ n (fun w _ => hℓ0 w) Q₀).1
  have hordG : ∀ w' : Place (AlgebraicClosure ℚ) (modularFunctionFieldBar N), w'.ord (∏ w ∈ S, ℓ w ^ n w) = ∑ w ∈ S, (n w : ℤ) * w'.ord (ℓ w) :=
    fun w' => (ord_prod_pow S ℓ n (fun w _ => hℓ0 w) w').2
  have hGs0' : MvPolynomial.aeval s G ≠ 0 := by rw [hGs]; exact hGs0
  have hkZ : (k : ℤ) = ∑ w ∈ S, (n w : ℤ) := by rw [hk]; push_cast; rfl
  have hdivG : ∀ w' : Place (AlgebraicClosure ℚ) (modularFunctionFieldBar N), Za w' - (k : ℤ) * embDivisor N w' ≤ w'.ord (MvPolynomial.aeval s G) := by
    intro w'
    rw [hGs, hordG w', hkZ, Finset.sum_mul]
    have hterm : ∀ w ∈ S, (n w : ℤ) * (-embDivisor N w') + (if w = w' then (n w : ℤ) else 0) ≤ (n w : ℤ) * w'.ord (ℓ w) := by
      intro w _
      have hlow : -embDivisor N w' ≤ w'.ord (ℓ w) :=
        ((mem_riemannRochSpace_iff.mp (aeval_linForm_mem hs (c w))) w').resolve_left (hℓ0 w)
      have hn0 : (0 : ℤ) ≤ n w := Int.natCast_nonneg _
      split_ifs with hww
      · subst hww
        have h1 := one_le_ord_add_of_dot_eq_zero hs hr (hc0 w) w (hcx w)
        nlinarith
      · nlinarith
    have hsum := Finset.sum_le_sum hterm
    rw [Finset.sum_add_distrib, Finset.sum_ite_eq' S w'] at hsum
    have hZw : (if w' ∈ S then (n w' : ℤ) else 0) = Za w' := by
      split_ifs with hw'
      · exact hnZ w'
      · rw [hS, Finsupp.notMem_support_iff] at hw'; rw [hw']
    rw [hZw] at hsum
    have e : ∑ w ∈ S, (n w : ℤ) * (-embDivisor N w') = -(∑ w ∈ S, (n w : ℤ) * embDivisor N w') := by
      rw [← Finset.sum_neg_distrib]; exact Finset.sum_congr rfl fun w _ => by ring
    rw [e] at hsum
    linarith

  have hk1 : 1 ≤ k := by

    have hdeg : Za.degree = embDegree N := by rw [hZa, map_add, hDudeg, zero_add, degree_embDivisor]
    by_contra hk0
    push_neg at hk0
    have hk00 : k = 0 := by omega
    have hS0 : ∀ w ∈ S, n w = 0 := fun w hw => by
      have := Finset.single_le_sum (fun w _ => Nat.zero_le (n w)) hw; rw [← hk, hk00] at this; omega
    have hZa00 : Za = 0 := by
      ext w
      by_cases hw : w ∈ S
      · have := hnZ w; rw [hS0 w hw] at this; simpa using this.symm
      · rw [hS, Finsupp.notMem_support_iff] at hw; exact hw
    rw [hZa00, map_zero] at hdeg
    have : (1 : ℤ) ≤ embDegree N := by rw [ModularCurve.embDegree]; push_cast; linarith [Int.natCast_nonneg (genusFF (AlgebraicClosure ℚ) (modularFunctionFieldBar N))]
    linarith
  set q := MvPolynomial.aeval s G * u⁻¹ with hq
  have hqmem : q ∈ riemannRochSpace (((k - 1 : ℕ) : ℤ) • embDivisor N) := by
    rw [mem_riemannRochSpace_iff]
    intro w; right
    rw [hq, Place.ord_mul _ hGs0' (inv_ne_zero hu0), Place.ord_inv, Finsupp.smul_apply, smul_eq_mul]
    have h1 := hdivG w
    have h2 := hZa_apply w
    push_cast [Nat.cast_sub hk1]
    nlinarith
  obtain ⟨G', hG'hom, hG'⟩ := exists_form_of_mem hs (k - 1) hqmem

  refine ⟨k, G - linForm a * G', ?_, ?_, ?_⟩
  · refine hGhom.sub ?_
    have := (linForm_isHomogeneous a).mul hG'hom
    rwa [show 1 + (k - 1) = k by omega] at this
  · rw [map_sub, map_mul, hG', ← hu, hq]
    field_simp
    ring
  · rw [map_sub, map_mul, eval_linForm, hav, zero_mul, sub_zero]
    exact hGv

end P2MC25
p2m_reactivate "P2MW.S_ModularCurve_JZero_exists_isHomogeneous_aeval_eq_zero_and_eval_ne_zero.P2MS4"

end
p2m_reactivate "P2MW.S_ModularCurve_JZero_exists_isHomogeneous_aeval_eq_zero_and_eval_ne_zero.P2MS4"

open AlgebraicCurve ModularCurve in

theorem solution (N : ℕ) [NeZero N] {r : ℕ}
    (s : Fin r → modularFunctionFieldBar N) (hs : IsEmbBasis N s)
    (v : Fin r → AlgebraicClosure ℚ)
    (hv : ∀ (Q : Place (AlgebraicClosure ℚ) (modularFunctionFieldBar N)) (c : AlgebraicClosure ℚ),
      v ≠ c • evalVec s Q) :
    ∃ (k : ℕ) (Φ : MvPolynomial (Fin r) (AlgebraicClosure ℚ)),
      Φ.IsHomogeneous k ∧ MvPolynomial.aeval s Φ = 0 ∧ MvPolynomial.eval v Φ ≠ 0 :=
  P2MC25.main hs v hv
