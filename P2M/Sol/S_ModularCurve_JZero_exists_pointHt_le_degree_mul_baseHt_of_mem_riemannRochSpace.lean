module
public import Definitions.Def_ModularCurve_JZeroHeightForm
public import Definitions.Def_AlgebraicCurve_PlaceEvaluationAlgebra
public import Definitions.Def_AlgebraicCurve_RiemannRochRows
public import Theorems.Thm_AlgebraicCurve_pointHt_mul_eq_add
public import Theorems.Thm_AlgebraicCurve_finiteDimensional_lSpace
public import Theorems.Thm_AlgebraicCurve_RationalFunctionField_finiteDimensional_lSpace_zero_of_constantsAreBase
public import Theorems.Thm_ModularCurve_constantsAreBase_laurentBaseChange_modularFunctionFieldFull
public import Theorems.Thm_ModularCurve_isCurveOver_modularFunctionFieldBar
public import Theorems.Thm_ModularCurve_hasCanonicalDivisor_modularFunctionFieldBar
public import Theorems.Thm_ModularCurve_essFiniteType_modularFunctionFieldBar
public import Theorems.Thm_ModularCurve_functionFieldRiemannRoch_modularFunctionFieldBar
public import Definitions.Def_AlgebraicCurve_CanonicalLocalResidueInstance
public import Definitions.Def_AlgebraicCurve_WeilOfKaehler
public import Theorems.Thm_AlgebraicCurve_dCoordGenerates_of_isCurveOver
public import Theorems.Thm_AlgebraicCurve_instIsCurveOverRatFunc
public import Theorems.Thm_AlgebraicCurve_residueTheoremK_of_isAlgClosed
public import Theorems.Thm_AlgebraicCurve_tateChainRule
public import Theorems.Thm_AlgebraicCurve_tateCommFinite
public import Theorems.Thm_AlgebraicCurve_tateTraceCompat_of_isSeparable
public import Theorems.Thm_ModularCurve_degree_canonicalDivisorOf_modularFunctionFieldBar
public import Definitions.Def_ModularCurve_GenusNumerics
public import Definitions.Def_ModularCurve_JLinePlacesBar
public import Theorems.Thm_AlgebraicCurve_Divisor_evalFun_mul
public import Theorems.Thm_AlgebraicCurve_Divisor_evalFun_ne_zero
public import Theorems.Thm_AlgebraicCurve_Divisor_evalFun_single_sub_single
public import Theorems.Thm_AlgebraicCurve_Divisor_evalFun_zsmul
public import Theorems.Thm_AlgebraicCurve_Place_evalAt_algebraMap
public import Theorems.Thm_AlgebraicCurve_Place_evalAt_congr
public import Theorems.Thm_AlgebraicCurve_Place_isRational_of_isAlgClosed
public import Theorems.Thm_AlgebraicCurve_RationalFunctionField_nonempty_place_of_ratFunc_tower
public import Theorems.Thm_AlgebraicCurve_constantsAreBase_of_isAlgClosed
public import Theorems.Thm_AlgebraicCurve_degree_canonicalDivisor_eq_of_riemannRoch
public import Theorems.Thm_ModularCurve_finiteDimensional_adjoin_coeffEmb_jq_of_neZero
public import Theorems.Thm_ModularCurve_genus_eq_genusFF_modularFunctionFieldBar
public import Theorems.Thm_AlgebraicCurve_ell_eq_zero_of_degree_neg
public import Theorems.Thm_AlgebraicCurve_genus_eq_genusFF
public import Theorems.Thm_AlgebraicCurve_indexOfSpecialty_eq_finrank_H1
public import Theorems.Thm_AlgebraicCurve_indexOfSpecialty_eq_of_genusReached
public import Theorems.Thm_AlgebraicCurve_weilDualityAdelic_of_functionFieldRiemannRoch_of_stichtenothGenusExists
public import Theorems.Thm_AlgebraicCurve_lSpace_eq_bot_of_degree_neg
public import Theorems.Thm_ModularCurve_deg_eq_one_modularFunctionFieldBar
public import Theorems.Thm_ModularCurve_JZero_exists_abs_pointHt_sub_pointHt_le_of_forall_exists_ord_add_eq_zero
public import Theorems.Thm_AlgebraicCurve_exists_pair_forall_ord_add_eq_zero_of_subset_riemannRochSpace
public import Theorems.Thm_AlgebraicCurve_finrank_span_pair_mul_riemannRochSpace_add_finrank
public import Theorems.Thm_Height_mulHeightBound_map_le
public import Theorems.Thm_ModularCurve_hasPrincipalDivisors_modularFunctionFieldBar_unconditional
public import Theorems.Thm_ModularCurve_JZero_exists_abs_pointHt_sub_pointHt_le_mul_add_of_degree_eq
public import Theorems.Thm_ModularCurve_JZero_exists_pointHt_le_mul_baseHt
public import Theorems.Thm_AlgebraicCurve_exists_forall_neg_le_baseHt
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_ModularCurve_JZero_exists_pointHt_le_degree_mul_baseHt_of_mem_riemannRochSpace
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

theorem ratio_pivot_mem (hr : 0 < r) (s : Fin r → F) (hs : ∀ i, s i ≠ 0)
    (v : Place (AlgebraicClosure ℚ) F) (i : Fin r) :
    s i * (s (pivotIndex s v hr))⁻¹ ∈ v.toValuationSubring :=
  v.mem_toValuationSubring_of_ord_nonneg_alt (mul_ne_zero (hs i) (inv_ne_zero (hs _)))
    (by rw [v.ord_mul (hs i) (inv_ne_zero (hs _)), v.ord_inv]; linarith [ord_pivot_le hr s v i])

end Pivot

section AbsHeight

theorem normLogHeight_eq_of_le (E E' : IntermediateField ℚ (AlgebraicClosure ℚ)) (h : E ≤ E')
    [FiniteDimensional ℚ E] [FiniteDimensional ℚ E'] {ι : Type} [Fintype ι]
    (x : ι → AlgebraicClosure ℚ) (hx : ∀ i, x i ∈ E) :
    (Module.finrank ℚ E : ℝ)⁻¹ * Height.logHeight (fun i => (⟨x i, hx i⟩ : E))
      = (Module.finrank ℚ E' : ℝ)⁻¹ * Height.logHeight (fun i => (⟨x i, h (hx i)⟩ : E')) :=
  (Height.inv_finrank_mul_logHeight_inclusion (K := E) (L := E') h (fun i => (⟨x i, hx i⟩ : E))).symm

theorem absLogHeight_eq_of_mem {ι : Type} [Fintype ι] (x : ι → AlgebraicClosure ℚ)
    (E' : IntermediateField ℚ (AlgebraicClosure ℚ)) [FiniteDimensional ℚ E'] (h : ∀ i, x i ∈ E') :
    absLogHeight x = (Module.finrank ℚ E' : ℝ)⁻¹ * Height.logHeight (fun i => (⟨x i, h i⟩ : E')) := by
  have hle : IntermediateField.adjoin ℚ (Set.range x) ≤ E' :=
    IntermediateField.adjoin_le_iff.mpr (by rintro _ ⟨i, rfl⟩; exact h i)
  haveI := finiteDimensional_adjoin_range x
  exact normLogHeight_eq_of_le _ E' hle x (fun i => IntermediateField.subset_adjoin ℚ _ ⟨i, rfl⟩)

theorem absLogHeight_smul {ι : Type} [Fintype ι] (x : ι → AlgebraicClosure ℚ)
    {c : AlgebraicClosure ℚ} (hc : c ≠ 0) : absLogHeight (c • x) = absLogHeight x := by
  set E' : IntermediateField ℚ (AlgebraicClosure ℚ) :=
    IntermediateField.adjoin ℚ (insert c (Set.range x)) with hE'
  haveI : FiniteDimensional ℚ E' :=
    IntermediateField.finiteDimensional_adjoin fun y _ =>
      ((AlgebraicClosure.isAlgebraic ℚ).isAlgebraic y).isIntegral
  have hcE : c ∈ E' := IntermediateField.subset_adjoin ℚ _ (Set.mem_insert c _)
  have hx' : ∀ i, x i ∈ E' := fun i =>
    IntermediateField.subset_adjoin ℚ _ (Set.mem_insert_of_mem c ⟨i, rfl⟩)
  have hcx : ∀ i, (c • x) i ∈ E' := fun i => by
    rw [Pi.smul_apply, smul_eq_mul]; exact mul_mem hcE (hx' i)
  rw [absLogHeight_eq_of_mem (c • x) E' hcx, absLogHeight_eq_of_mem x E' hx']
  congr 1
  convert Height.logHeight_smul_eq_logHeight (fun i => (⟨x i, hx' i⟩ : E')) (c := ⟨c, hcE⟩) ?_ using 2
  all_goals first
    | exact fun h0 => hc (congrArg Subtype.val h0)
    | (funext i; apply Subtype.ext; simp [Pi.smul_apply])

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

theorem absLogHeight_linear_le {ι κ : Type} [Fintype ι] [Fintype κ] [Nonempty ι]
    (M : κ → ι → AlgebraicClosure ℚ) (x : ι → AlgebraicClosure ℚ) :
    absLogHeight (fun j => ∑ i, M j i * x i)
      ≤ Real.log (Fintype.card ι) + absLogHeight (fun q : κ × ι => M q.1 q.2) + absLogHeight x := by
  set E' : IntermediateField ℚ (AlgebraicClosure ℚ) :=
    IntermediateField.adjoin ℚ (Set.range x ∪ Set.range (fun q : κ × ι => M q.1 q.2)) with hE'
  haveI : FiniteDimensional ℚ E' :=
    IntermediateField.finiteDimensional_adjoin fun z _ =>
      ((AlgebraicClosure.isAlgebraic ℚ).isAlgebraic z).isIntegral
  have hxE : ∀ i, x i ∈ E' := fun i => IntermediateField.subset_adjoin ℚ _ (Or.inl ⟨i, rfl⟩)
  have hME : ∀ q : κ × ι, M q.1 q.2 ∈ E' := fun q => IntermediateField.subset_adjoin ℚ _ (Or.inr ⟨q, rfl⟩)
  have hyE : ∀ j, (∑ i, M j i * x i) ∈ E' := fun j => sum_mem fun i _ => mul_mem (hME (j, i)) (hxE i)
  rw [absLogHeight_eq_of_mem _ E' hyE, absLogHeight_eq_of_mem _ E' hME, absLogHeight_eq_of_mem x E' hxE]
  have hd : (0 : ℝ) < Module.finrank ℚ E' := by exact_mod_cast Module.finrank_pos
  have hfun : (fun j => (⟨∑ i, M j i * x i, hyE j⟩ : E'))
      = fun j => ∑ i, (fun q : κ × ι => (⟨M q.1 q.2, hME q⟩ : E')) (j, i) * (⟨x i, hxE i⟩ : E') := by
    funext j
    apply Subtype.ext
    rw [AddSubmonoidClass.coe_finsetSum]
    simp only [MulMemClass.coe_mul]
  have key := Height.logHeight_linearMap_apply_le (fun q : κ × ι => (⟨M q.1 q.2, hME q⟩ : E'))
    (fun i => (⟨x i, hxE i⟩ : E'))
  rw [NumberField.totalWeight_eq_finrank, Nat.card_eq_fintype_card] at key
  rw [hfun]
  have hlog : 0 ≤ Real.log (Fintype.card ι : ℝ) :=
    Real.log_nonneg (by exact_mod_cast Fintype.card_pos)
  calc (Module.finrank ℚ E' : ℝ)⁻¹ * Height.logHeight (fun j => ∑ i,
          (fun q : κ × ι => (⟨M q.1 q.2, hME q⟩ : E')) (j, i) * (⟨x i, hxE i⟩ : E'))
      ≤ (Module.finrank ℚ E' : ℝ)⁻¹ * ((Module.finrank ℚ E' : ℝ) * Real.log (Fintype.card ι)
          + Height.logHeight (fun q : κ × ι => (⟨M q.1 q.2, hME q⟩ : E'))
          + Height.logHeight (fun i => (⟨x i, hxE i⟩ : E'))) :=
        mul_le_mul_of_nonneg_left key (inv_nonneg.mpr hd.le)
    _ = Real.log (Fintype.card ι)
          + (Module.finrank ℚ E' : ℝ)⁻¹ * Height.logHeight (fun q : κ × ι => (⟨M q.1 q.2, hME q⟩ : E'))
          + (Module.finrank ℚ E' : ℝ)⁻¹ * Height.logHeight (fun i => (⟨x i, hxE i⟩ : E')) := by
        field_simp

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

theorem evalVec_eq_smul_linear (ha : 0 < a) (hb : 0 < b) (s : Fin a → F) (u : Fin b → F)
    (hs : ∀ i, s i ≠ 0) (hu : ∀ j, u j ≠ 0)
    (M : Fin b → Fin a → AlgebraicClosure ℚ) (hM : ∀ j, ∑ i, M j i • s i = u j)
    (v : Place (AlgebraicClosure ℚ) F) (hv : v.IsRational)
    (hord : v.ord (s (pivotIndex s v ha)) = v.ord (u (pivotIndex u v hb))) :
    ∃ c : AlgebraicClosure ℚ, c ≠ 0 ∧ evalVec u v = c • fun j => ∑ i, M j i * evalVec s v i := by
  set k := pivotIndex s v ha with hk
  set k' := pivotIndex u v hb with hk'
  have hrs : ∀ i, s i * (s k)⁻¹ ∈ v.toValuationSubring := fun i => ratio_pivot_mem ha s hs v i
  have hus : ∀ j, u j * (s k)⁻¹ = ∑ i, M j i • (s i * (s k)⁻¹) := by
    intro j
    rw [← hM j, Finset.sum_mul]
    exact Finset.sum_congr rfl fun i _ => by rw [smul_mul_assoc]
  have hus_mem : ∀ j, u j * (s k)⁻¹ ∈ v.toValuationSubring := fun j => by
    rw [hus j]; exact sum_smul_mem _ v _ hrs

  set w : F := s k * (u k')⁻¹ with hw
  have hw0 : w ≠ 0 := mul_ne_zero (hs k) (inv_ne_zero (hu k'))
  have hword : v.ord w = 0 := by rw [hw, v.ord_mul (hs k) (inv_ne_zero (hu k')), v.ord_inv]; omega
  have hwmem : w ∈ v.toValuationSubring := v.mem_toValuationSubring_of_ord_nonneg_alt hw0 hword.ge
  have hwinv : w⁻¹ = u k' * (s k)⁻¹ := by rw [hw, mul_inv, inv_inv, mul_comm]
  have hwinv_mem : w⁻¹ ∈ v.toValuationSubring := by rw [hwinv]; exact hus_mem k'
  set c := v.evalAt w with hc
  have hcne : c ≠ 0 := by
    intro h0
    have h1 : v.evalAt (w * w⁻¹) = 1 := by rw [mul_inv_cancel₀ hw0, v.evalAt_one]
    rw [v.evalAt_mul_of_mem hv hwmem hwinv_mem, ← hc, h0, zero_mul] at h1
    exact zero_ne_one h1
  refine ⟨c, hcne, ?_⟩
  funext j
  rw [Pi.smul_apply, smul_eq_mul, evalVec_apply hb u v j, ← hk']
  have hsplit : u j * (u k')⁻¹ = (u j * (s k)⁻¹) * w := by
    rw [hw]; field_simp [hs k, hu k']
  rw [hsplit, v.evalAt_mul_of_mem hv (hus_mem j) hwmem, ← hc, hus j, evalAt_sum_smul_of_mem _ v hv _ hrs, mul_comm]
  congr 1
  exact Finset.sum_congr rfl fun i _ => by rw [evalVec_apply ha s v i, ← hk]

theorem pointHt_le_of_linear (ha : 0 < a) (hb : 0 < b) (s : Fin a → F) (u : Fin b → F)
    (M : Fin b → Fin a → AlgebraicClosure ℚ) (v : Place (AlgebraicClosure ℚ) F)
    {c : AlgebraicClosure ℚ} (hc : c ≠ 0) (hev : evalVec u v = c • fun j => ∑ i, M j i * evalVec s v i) :
    pointHt u v ≤ Real.log (Fintype.card (Fin a)) + absLogHeight (fun q : Fin b × Fin a => M q.1 q.2) + pointHt s v := by
  show absLogHeight (evalVec u v) ≤ _ + _ + absLogHeight (evalVec s v)
  rw [hev, absLogHeight_smul _ hc]
  haveI : Nonempty (Fin a) := ⟨⟨0, ha⟩⟩
  exact absLogHeight_linear_le M (evalVec s v)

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

theorem mul_mem_rr_add {A B : Divisor K F} {f g : F} (hf : f ∈ riemannRochSpace A)
    (hg : g ∈ riemannRochSpace B) : f * g ∈ riemannRochSpace (A + B) := by
  rw [mem_riemannRochSpace_iff] at hf hg ⊢
  intro w
  rcases eq_or_ne f 0 with rfl | hf0
  · left; rw [zero_mul]
  rcases eq_or_ne g 0 with rfl | hg0
  · left; rw [mul_zero]
  right
  rw [Place.ord_mul _ hf0 hg0, Finsupp.add_apply, neg_add]
  exact add_le_add ((hf w).resolve_left hf0) ((hg w).resolve_left hg0)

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

def psz (a : ℕ) : ℕ → ℕ
  | 0 => a
  | k + 1 => psz a k * a

theorem psz_pos {a : ℕ} (ha : 0 < a) : ∀ k, 0 < psz a k
  | 0 => ha
  | k + 1 => Nat.mul_pos (psz_pos ha k) ha

def mulFam {a b : ℕ} (s : Fin a → F) (t : Fin b → F) : Fin (a * b) → F :=
  fun k => s (finProdFinEquiv.symm k).1 * t (finProdFinEquiv.symm k).2

def powFam {a : ℕ} (s : Fin a → F) : (k : ℕ) → Fin (psz a k) → F
  | 0 => s
  | k + 1 => mulFam (powFam s k) s

omit [Algebra (AlgebraicClosure ℚ) F] in
theorem mulFam_ne_zero {a b : ℕ} {s : Fin a → F} {t : Fin b → F} (hs : ∀ i, s i ≠ 0) (ht : ∀ j, t j ≠ 0) :
    ∀ k, mulFam s t k ≠ 0 := fun _ => mul_ne_zero (hs _) (ht _)

theorem powFam_ne_zero {a : ℕ} {s : Fin a → F} (hs : ∀ i, s i ≠ 0) : ∀ k idx, powFam s k idx ≠ 0
  | 0 => hs
  | k + 1 => mulFam_ne_zero (powFam_ne_zero hs k) hs

theorem mulFam_mem {a b : ℕ} {s : Fin a → F} {t : Fin b → F}
    {A B : Divisor (AlgebraicClosure ℚ) F} (hs : ∀ i, s i ∈ riemannRochSpace A) (ht : ∀ j, t j ∈ riemannRochSpace B) :
    ∀ k, mulFam s t k ∈ riemannRochSpace (A + B) := fun _ => mul_mem_rr_add (hs _) (ht _)

theorem powFam_mem {a : ℕ} {s : Fin a → F} {D : Divisor (AlgebraicClosure ℚ) F}
    (hs : ∀ i, s i ∈ riemannRochSpace D) : ∀ k idx, powFam s k idx ∈ riemannRochSpace ((k + 1) • D)
  | 0 => by simpa [powFam, psz] using hs
  | k + 1 => by
    intro idx
    have := mulFam_mem (powFam_mem hs k) hs idx
    rw [succ_nsmul]
    exact this

theorem mulFam_bpf {a b : ℕ} {s : Fin a → F} {t : Fin b → F} (hs0 : ∀ i, s i ≠ 0) (ht0 : ∀ j, t j ≠ 0)
    {A B : Divisor (AlgebraicClosure ℚ) F}
    (hs : ∀ w : Place (AlgebraicClosure ℚ) F, ∃ i, w.ord (s i) + A w = 0)
    (ht : ∀ w : Place (AlgebraicClosure ℚ) F, ∃ j, w.ord (t j) + B w = 0) :
    ∀ w : Place (AlgebraicClosure ℚ) F, ∃ k, w.ord (mulFam s t k) + (A + B) w = 0 := by
  intro w
  obtain ⟨i, hi⟩ := hs w
  obtain ⟨j, hj⟩ := ht w
  refine ⟨finProdFinEquiv (i, j), ?_⟩
  simp only [mulFam, Equiv.symm_apply_apply]
  rw [Place.ord_mul _ (hs0 i) (ht0 j), Finsupp.add_apply]
  linarith

theorem powFam_bpf {a : ℕ} {s : Fin a → F} (hs0 : ∀ i, s i ≠ 0) {D : Divisor (AlgebraicClosure ℚ) F}
    (hs : ∀ w : Place (AlgebraicClosure ℚ) F, ∃ i, w.ord (s i) + D w = 0) :
    ∀ (k) (w : Place (AlgebraicClosure ℚ) F), ∃ idx, w.ord (powFam s k idx) + ((k + 1) • D) w = 0
  | 0 => by simpa [powFam, psz] using hs
  | k + 1 => by
    intro w
    have := mulFam_bpf (powFam_ne_zero hs0 k) hs0 (powFam_bpf hs0 hs k) hs w
    rw [succ_nsmul]
    exact this

theorem pointHt_powFam {a : ℕ} (ha : 0 < a) (s : Fin a → F) (hs : ∀ i, s i ≠ 0)
    (v : Place (AlgebraicClosure ℚ) F) (hv : v.IsRational) :
    ∀ k, pointHt (powFam s k) v = (k + 1) * pointHt s v
  | 0 => by
    have h0 : pointHt (powFam s 0) v = pointHt s v := rfl
    rw [h0]
    push_cast
    ring
  | k + 1 => by
    have h := pointHt_mul_eq_add (psz_pos ha k) ha (powFam s k) s (powFam_ne_zero hs k) hs v hv
    have h' : pointHt (powFam s (k + 1)) v = pointHt (powFam s k) v + pointHt s v := h
    rw [h', pointHt_powFam ha s hs v hv k]
    push_cast
    ring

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

theorem pos_of_span_eq {a : ℕ} (x : Fin a → modularFunctionFieldBar N)
    {D : Divisor (AlgebraicClosure ℚ) (modularFunctionFieldBar N)}
    (hspan : Submodule.span (AlgebraicClosure ℚ) (Set.range x) = riemannRochSpace D)
    (hD : 2 * (genusFF (AlgebraicClosure ℚ) (modularFunctionFieldBar N) : ℤ) ≤ Divisor.degree D) : 0 < a := by
  by_contra ha
  have ha0 : a = 0 := by omega
  subst ha0
  obtain ⟨f, hf, hf'⟩ := exists_mem_notMem_bar N D hD (cuspInftyBar N)
  have : f ∈ Submodule.span (AlgebraicClosure ℚ) (Set.range x) := hspan ▸ hf
  rw [Set.range_eq_empty, Submodule.span_empty, Submodule.mem_bot] at this
  exact ne_zero_of_notMem hf' this

end Bar

end P2MS4
p2m_reactivate "P2MW.S_ModularCurve_JZero_exists_pointHt_le_degree_mul_baseHt_of_mem_riemannRochSpace.P2MS4"

namespace P2MS4

section Chord

variable {N : ℕ} [NeZero N]

theorem degree_embDivisor : (embDivisor N).degree = (embDegree N : ℤ) := by
  rw [ModularCurve.embDivisor, map_zsmul, Divisor.degree_single, deg_eq_one_modularFunctionFieldBar N]
  simp

variable {r : ℕ}

end Chord
p2m_reactivate "P2MW.S_ModularCurve_JZero_exists_pointHt_le_degree_mul_baseHt_of_mem_riemannRochSpace.P2MS4"

end P2MS4
p2m_reactivate "P2MW.S_ModularCurve_JZero_exists_pointHt_le_degree_mul_baseHt_of_mem_riemannRochSpace.P2MS4"

end
p2m_reactivate "P2MW.S_ModularCurve_JZero_exists_pointHt_le_degree_mul_baseHt_of_mem_riemannRochSpace.P2MS4"

end P2MPiece0
p2m_reactivate "P2MW.S_ModularCurve_JZero_exists_pointHt_le_degree_mul_baseHt_of_mem_riemannRochSpace.P2MS4"

section P2MPiece1

open AlgebraicCurve ModularCurve

noncomputable section

namespace P2MS4b

open P2MS4

variable {N : ℕ} [NeZero N] {r : ℕ}

local notation "FF" => modularFunctionFieldBar N
local notation "QQ" => AlgebraicClosure ℚ

local notation "gN" => genusFF (AlgebraicClosure ℚ) (modularFunctionFieldBar N)

theorem embDegree_eq : embDegree N = 2 * gN + 1 := rfl

theorem degree_nsmul (n : ℕ) (D : Divisor QQ FF) : Divisor.degree (n • D) = n • Divisor.degree D :=
  map_nsmul _ _ _

theorem pointHt_sub_le {a b : ℕ} (ha : 0 < a) (hb : 0 < b) (w : Fin a → FF) (g : Fin b → FF)
    (hw : ∀ i, w i ≠ 0) (hg : ∀ j, g j ≠ 0) (D : Divisor QQ FF)
    (hwD : Submodule.span QQ (Set.range w) = riemannRochSpace D) (hgD : ∀ j, g j ∈ riemannRochSpace D)
    (hbpf : ∀ v : Place QQ FF, ∃ i, v.ord (w i) + D v = 0)
    (M : Fin b → Fin a → QQ) (hM : ∀ j, ∑ i, M j i • w i = g j)
    (v : Place QQ FF) (hv : ∃ j, v.ord (g j) + D v = 0) :
    pointHt g v ≤ Real.log (Fintype.card (Fin a)) + absLogHeight (fun q : Fin b × Fin a => M q.1 q.2) + pointHt w v := by
  have hordw : v.ord (w (pivotIndex w v ha)) = -D v :=
    ord_pivot_eq ha w hw D (mem_of_span_eq w hwD) v (hbpf v)
  have hordg : v.ord (g (pivotIndex g v hb)) = -D v := ord_pivot_eq hb g hg D hgD v hv
  obtain ⟨c, hc, hev⟩ := evalVec_eq_smul_linear ha hb w g hw hg M hM v (isRational_bar N v)
    (by rw [hordw, hordg])
  exact pointHt_le_of_linear ha hb w g M v hc hev

theorem main (s : Fin r → FF) (hs : IsEmbBasis N s)
    (A : Divisor QQ FF) (hA : 0 < A.degree)
    {m : ℕ} (f : Fin m → FF) (hf0 : ∀ j, f j ≠ 0) (hfA : ∀ j, f j ∈ riemannRochSpace A)
    (ε : ℝ) (hε : 0 < ε) :
    ∃ C : ℝ, ∀ u : Place QQ FF, u ≠ cuspInftyBar N →
      pointHt f u ≤ (A.degree : ℝ) * (1 + ε) * baseHt s (cuspInftyBar N) u + C := by
  classical

  obtain ⟨Cfl, hCfl0, hfl⟩ := AlgebraicCurve.exists_forall_neg_le_baseHt s
  set dN : ℕ := A.degree.toNat with hdN
  have hdNz : (dN : ℤ) = A.degree := Int.toNat_of_nonneg hA.le
  have hdNpos : 0 < dN := by omega
  have hdR : (A.degree : ℝ) = dN := by exact_mod_cast hdNz.symm

  by_cases hm : m = 0
  · subst hm
    refine ⟨pointHt f (cuspInftyBar N) + dN * (1 + ε) * Cfl, fun u _ => ?_⟩
    have hconst : pointHt f u = pointHt f (cuspInftyBar N) := by
      unfold pointHt; exact congrArg absLogHeight (funext fun i => i.elim0)
    have h1 : -Cfl ≤ baseHt s (cuspInftyBar N) u := hfl _ _
    have h2 : 0 ≤ (dN : ℝ) * (1 + ε) := by positivity
    rw [hconst, hdR]
    linarith [mul_le_mul_of_nonneg_left h1 h2]
  have hmpos : 0 < m := Nat.pos_of_ne_zero hm

  have hr : 0 < r := pos_of_span_eq N s hs.2 (by rw [degree_embDivisor (N := N), embDegree_eq]; push_cast; omega)

  set k := 2 * gN with hk
  have hk1 : (k : ℝ) + 1 = embDegree N := by rw [embDegree_eq, hk]; push_cast; ring
  set G := powFam f k with hG
  have hG0 : ∀ j, G j ≠ 0 := powFam_ne_zero hf0 k
  have hGmem : ∀ j, G j ∈ riemannRochSpace ((k + 1) • A) := powFam_mem hfA k
  have hGpt : ∀ v : Place QQ FF, pointHt G v = (k + 1) * pointHt f v :=
    fun v => pointHt_powFam hmpos f hf0 v (isRational_bar N v) k

  set D₁ : Divisor QQ FF := (k + 1) • A with hD₁
  have hdegD₁ : Divisor.degree D₁ = (k + 1 : ℕ) * A.degree := by
    rw [hD₁, degree_nsmul]; simp
  have hD₁big : 2 * (gN : ℤ) + 1 ≤ Divisor.degree D₁ := by
    rw [hdegD₁]; push_cast; rw [hk]; push_cast; nlinarith
  obtain ⟨a, w, hw0, hwD, -⟩ := exists_family_span_eq (K := QQ) D₁
  have ha : 0 < a := pos_of_span_eq N w hwD (by omega)
  have hwbpf := bpf_of_span_eq N w hwD (by omega)

  have hcoef : ∀ j, ∃ c : Fin a → QQ, ∑ i, c i • w i = G j := fun j =>
    (Submodule.mem_span_range_iff_exists_fun (AlgebraicClosure ℚ)).mp (by rw [hwD]; exact hGmem j)
  choose M hM using hcoef

  obtain ⟨P, hP, -⟩ :=
    (ModularCurve.hasPrincipalDivisors_modularFunctionFieldBar_unconditional N).exists_divisor
      (G ⟨0, psz_pos hmpos k⟩) (hG0 _)
  set Bfin : Finset (Place QQ FF) := (P + D₁).support with hBfin
  have hgood : ∀ v : Place QQ FF, v ∉ Bfin → ∃ j, v.ord (G j) + D₁ v = 0 := by
    intro v hv
    refine ⟨⟨0, psz_pos hmpos k⟩, ?_⟩
    have : (P + D₁) v = 0 := Finsupp.notMem_support_iff.mp hv
    rwa [Finsupp.add_apply, hP] at this

  set D₂ : Divisor QQ FF := dN • embDivisor N with hD₂
  have hdegD₂ : Divisor.degree D₂ = (dN : ℤ) * embDegree N := by
    rw [hD₂, degree_nsmul, degree_embDivisor (N := N)]; simp
  have hdeg12 : Divisor.degree D₁ = Divisor.degree D₂ := by
    rw [hdegD₁, hdegD₂, ← hdNz, embDegree_eq, hk]; push_cast; ring
  obtain ⟨a', w', hw'0, hw'D, -⟩ := exists_family_span_eq (K := QQ) D₂

  set η : ℝ := ε / (1 + ε) with hη
  have hη0 : 0 < η := by rw [hη]; positivity
  have hη1 : η < 1 := by rw [hη, div_lt_one (by linarith)]; linarith
  obtain ⟨C₁, hC₁⟩ := ModularCurve.JZero.exists_abs_pointHt_sub_pointHt_le_mul_add_of_degree_eq N w w' hw0 hw'0
    D₁ D₂ hD₁big hdeg12 hwD hw'D η hη0

  have hsne : ∀ i, s i ≠ 0 := fun i => hs.1.ne_zero i
  have hsmem : ∀ i, s i ∈ riemannRochSpace (embDivisor N) := mem_of_span_eq s hs.2
  have hsbpf := bpf_of_span_eq N s hs.2 (by rw [degree_embDivisor (N := N), embDegree_eq]; push_cast; omega)
  set S := powFam s (dN - 1) with hS
  have hS0 : ∀ j, S j ≠ 0 := powFam_ne_zero hsne _
  have hdN1 : dN - 1 + 1 = dN := Nat.sub_add_cancel hdNpos
  have hSmem : ∀ j, S j ∈ riemannRochSpace D₂ := by
    intro j; have := powFam_mem hsmem (dN - 1) j; rwa [hdN1] at this
  have hSbpf : ∀ v : Place QQ FF, ∃ j, v.ord (S j) + D₂ v = 0 := by
    intro v; have := powFam_bpf hsne hsbpf (dN - 1) v; rwa [hdN1] at this
  have hD₂big : 2 * (gN : ℤ) + 1 ≤ Divisor.degree D₂ := hdeg12 ▸ hD₁big
  obtain ⟨C₂, hC₂⟩ := ModularCurve.JZero.exists_abs_pointHt_sub_pointHt_le_of_forall_exists_ord_add_eq_zero N
    w' S hw'0 hS0 D₂ hD₂big hw'D hSmem hSbpf
  have hSpt : ∀ v : Place QQ FF, pointHt S v = dN * pointHt s v := by
    intro v
    have := pointHt_powFam hr s hsne v (isRational_bar N v) (dN - 1)
    rw [hS, this]
    congr 1
    exact_mod_cast hdN1

  obtain ⟨C₃, hC₃⟩ := ModularCurve.JZero.exists_pointHt_le_mul_baseHt N s hs

  set K₁ : ℝ := Real.log (Fintype.card (Fin a)) + absLogHeight (fun q : Fin (psz m k) × Fin a => M q.1 q.2) with hK₁
  set Cgood : ℝ := (K₁ + (1 + ε) * (C₁ + C₂ + dN * C₃)) / (embDegree N : ℝ) with hCgood
  set Cbad : ℝ := ∑ v ∈ Bfin, |pointHt f v - (dN : ℝ) * (1 + ε) * baseHt s (cuspInftyBar N) v| with hCbad
  refine ⟨max Cgood Cbad, fun u hu => ?_⟩
  rw [hdR]
  by_cases hub : u ∈ Bfin
  ·
    have hle : pointHt f u - (dN : ℝ) * (1 + ε) * baseHt s (cuspInftyBar N) u ≤ Cbad := by
      rw [hCbad]
      refine le_trans (le_abs_self _) ?_
      exact Finset.single_le_sum (f := fun v => |pointHt f v - (dN : ℝ) * (1 + ε) * baseHt s (cuspInftyBar N) v|)
        (fun v _ => abs_nonneg _) hub
    have := le_max_right Cgood Cbad
    linarith
  ·
    have hed : (0 : ℝ) < embDegree N := by
      have : 0 < embDegree N := by unfold embDegree; omega
      exact_mod_cast this
    have e1 : (embDegree N : ℝ) * pointHt f u = pointHt G u := by rw [hGpt, hk1]
    have e2 : pointHt G u ≤ K₁ + pointHt w u :=
      pointHt_sub_le ha (psz_pos hmpos k) w G hw0 hG0 D₁ hwD hGmem hwbpf M hM u (hgood u hub)
    have e3 := hC₁ u
    have e4 := hC₂ u
    have e5 : pointHt S u = dN * pointHt s u := hSpt u
    have e6 := hC₃ u hu
    have hw_le : (1 - η) * pointHt w u ≤ pointHt w' u + C₁ := by
      have := (abs_le.mp e3).2; linarith
    have hw'_le : pointHt w' u ≤ dN * pointHt s u + C₂ := by
      have := (abs_le.mp e4).2; linarith
    have hpos1 : (0 : ℝ) < 1 + ε := by linarith
    have hprod : (1 + ε) * (1 - η) = 1 := by
      rw [hη]; field_simp; ring

    have hw_le' : pointHt w u ≤ (1 + ε) * (pointHt w' u + C₁) := by
      calc pointHt w u = (1 + ε) * ((1 - η) * pointHt w u) := by rw [← mul_assoc, hprod, one_mul]
        _ ≤ (1 + ε) * (pointHt w' u + C₁) := mul_le_mul_of_nonneg_left hw_le hpos1.le
    have hdNnn : (0 : ℝ) ≤ dN := Nat.cast_nonneg _
    have i0 : (dN : ℝ) * pointHt s u ≤ dN * ((embDegree N : ℝ) * baseHt s (cuspInftyBar N) u + C₃) :=
      mul_le_mul_of_nonneg_left e6 hdNnn
    have i1 : (1 + ε) * (pointHt w' u + C₁)
        ≤ (1 + ε) * (dN * ((embDegree N : ℝ) * baseHt s (cuspInftyBar N) u + C₃) + C₂ + C₁) :=
      mul_le_mul_of_nonneg_left (by linarith) hpos1.le
    have hchain : (embDegree N : ℝ) * pointHt f u
        ≤ K₁ + (1 + ε) * (dN * ((embDegree N : ℝ) * baseHt s (cuspInftyBar N) u + C₃) + C₂ + C₁) := by
      linarith
    have hR : K₁ + (1 + ε) * (dN * ((embDegree N : ℝ) * baseHt s (cuspInftyBar N) u + C₃) + C₂ + C₁)
        = (embDegree N : ℝ) * ((dN : ℝ) * (1 + ε) * baseHt s (cuspInftyBar N) u + Cgood) := by
      rw [hCgood]; field_simp; ring
    have hgoal : pointHt f u ≤ (dN : ℝ) * (1 + ε) * baseHt s (cuspInftyBar N) u + Cgood :=
      le_of_mul_le_mul_left (hR ▸ hchain) hed
    linarith [le_max_left Cgood Cbad]

end P2MS4b
p2m_reactivate "P2MW.S_ModularCurve_JZero_exists_pointHt_le_degree_mul_baseHt_of_mem_riemannRochSpace.P2MS4"

end
p2m_reactivate "P2MW.S_ModularCurve_JZero_exists_pointHt_le_degree_mul_baseHt_of_mem_riemannRochSpace.P2MS4"

open AlgebraicCurve ModularCurve in
theorem solution (N : ℕ) [NeZero N]
    {r : ℕ} (s : Fin r → modularFunctionFieldBar N) (hs : IsEmbBasis N s)
    (A : Divisor (AlgebraicClosure ℚ) (modularFunctionFieldBar N)) (hA : 0 < A.degree)
    {m : ℕ} (f : Fin m → modularFunctionFieldBar N) (hf0 : ∀ j, f j ≠ 0)
    (hfA : ∀ j, f j ∈ riemannRochSpace A)
    (ε : ℝ) (hε : 0 < ε) :
    ∃ C : ℝ, ∀ u : Place (AlgebraicClosure ℚ) (modularFunctionFieldBar N), u ≠ cuspInftyBar N →
      pointHt f u ≤ (A.degree : ℝ) * (1 + ε) * baseHt s (cuspInftyBar N) u + C :=
  P2MS4b.main s hs A hA f hf0 hfA ε hε

end P2MPiece1
p2m_reactivate "P2MW.S_ModularCurve_JZero_exists_pointHt_le_degree_mul_baseHt_of_mem_riemannRochSpace.P2MS4"
