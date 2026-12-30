module
public import Definitions.Def_AutomorphicForm_TranslateSpanOccurrence
public import Definitions.Def_LanglandsTunnell_JLConverse
public import Definitions.Def_LanglandsTunnell_RankinSelbergEuler
public import Definitions.Def_AutomorphicForm_IsotypicCuspSpace
public import Definitions.Def_AutomorphicForm_FormalBaseChange
public import Definitions.Def_AutomorphicForm_FactorizableTestFn
public import Mathlib.Analysis.MellinTransform
public import Definitions.Def_LanglandsTunnell_ArchBaseChange
public import Definitions.Def_LanglandsTunnell_ArchCasimirCompanion
public import Definitions.Def_AutomorphicForm_WhittakerModelLocal
public import Definitions.Def_AutomorphicForm_CuspidalConstituent
public import Theorems.Thm_AutomorphicForm_exists_isFactorizableTestFn_isArchBiFinite_forall_rightConv_eq_self_of_finiteDimensional_of_isCompact
public import Theorems.Thm_AutomorphicForm_finiteDimensional_inf_levelInvariantSubmodule_inf_archCutSubmodule_of_isCuspConstituent
public import P2M.Sol.S_AutomorphicForm_CuspidalConstituent_exists_isFactorizableTestFn_isArchBiFinite_conj
public import P2M.Sol.S_ContinuousLinearMap_eq_zero_of_forall_exists_mem_sub_real_smul_eq
public import P2M.Sol.S_LinearMap_exists_forall_eq_zero_of_tendsto_apply_of_finiteDimensional
public import P2M.Sol.S_Representation_pairing_eq_zero_of_invariant_of_isSimpleOrder_of_exists_ne_zero
public import Theorems.Thm_AutomorphicForm_CuspidalConstituent_exists_inf_archCutSubmodule_le_iSup_isIrreducible_of_isCuspSubrep
public import Theorems.Thm_AutomorphicForm_CuspidalConstituent_exists_isFactorizableTestFn_isArchBiFinite_conj
public import Theorems.Thm_AutomorphicForm_CuspidalConstituent_inf_iSup_archTypeSubmoduleAt_le_iSup_inf_of_continuous
public import Theorems.Thm_AutomorphicForm_CuspidalConstituent_isCuspConstituent_productionPinsOf_mono
public import Theorems.Thm_AutomorphicForm_CuspidalConstituent_isCuspSubrep_span_cyclic_and_mem_and_le
public import Theorems.Thm_AutomorphicForm_CuspidalConstituent_rightConv_mem_levelInvariantSubmodule_inf_archCutSubmodule_of_isArchBiFinite
public import Theorems.Thm_AutomorphicForm_CuspidalSpectrum_eq_zero_of_toCarrier_eq_zero
public import Theorems.Thm_AutomorphicForm_CuspidalSpectrum_exists_hasModulus_of_isCuspConstituent
public import Theorems.Thm_AutomorphicForm_CuspidalSpectrum_exists_isLift_rightConv
public import Theorems.Thm_AutomorphicForm_CuspidalSpectrum_exists_isSlabFundamentalDomain
public import Theorems.Thm_AutomorphicForm_CuspidalSpectrum_exists_rightConv_ne_zero_of_ne_bot
public import Theorems.Thm_AutomorphicForm_adjoint_rightConv_weightedPairing_of_isLsXiFunction
public import Theorems.Thm_AutomorphicForm_continuous_rightConv_of_continuous_of_hasCompactSupport
public import Theorems.Thm_AutomorphicForm_cosetSum_rightConv_of_isLevelSphericalOfType
public import Theorems.Thm_AutomorphicForm_coversModCentre_of_le_of_lt_of_coversModCentre
public import Theorems.Thm_AutomorphicForm_eq_zero_of_isAutomorphicFnAt_of_continuous_of_nonpos_of_lt_of_coversModCentre
public import Theorems.Thm_AutomorphicForm_exists_integral_rightConv_eq_rightConv
public import Theorems.Thm_AutomorphicForm_exists_integral_rightTranslate_eq_inv_card_mul_sum
public import Theorems.Thm_AutomorphicForm_exists_linearMap_archCutProjector_comm_rightTranslate
public import Theorems.Thm_AutomorphicForm_finiteDimensional_span_rightTranslate_of_mem_archCutSubmodule
public import Theorems.Thm_AutomorphicForm_finiteDimensional_span_rightTranslate_of_mem_archDualCutSubmodule
public import Theorems.Thm_AutomorphicForm_isFactorizableTestFn_comp_inv_mul
public import Theorems.Thm_AutomorphicForm_isFactorizableTestFn_sum_mul_comp_mul_mul
public import Theorems.Thm_AutomorphicForm_le_iSup_typeSubmodule_dual_of_invariant_pairing
public import Theorems.Thm_AutomorphicForm_le_iSup_typeSubmodule_of_surjective_of_le_iSup_typeSubmodule
public import Theorems.Thm_AutomorphicForm_rightConv_mem_archCutSubmodule_of_isArchBiFinite
public import Theorems.Thm_AutomorphicForm_rightConv_rightConv_eq_rightConv_rightConv_comp_inv
public import Theorems.Thm_AutomorphicForm_rightTranslate_rightConv_of_isLevelSphericalOfType
public import Theorems.Thm_AutomorphicForm_typeSubmodule_inf_typeSubmodule_eq_bot
public import Theorems.Thm_HeckeIntegralSeam_heckeCosetSum_eq_of_isHeckeCosetSystem
public import Theorems.Thm_NumberField_TateGlobal_exists_norm_apply_eq_ideleNorm_rpow
public import Theorems.Thm_AutomorphicForm_isCompact_levelOne_inf_finiteAdelicGL2Subgroup
public import Theorems.Thm_NumberField_AdelicLevel_exists_globalPoints_mul_mem_finiteIntegralGL2_rat
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_AutomorphicForm_CuspidalConstituent_exists_isFactorizableTestFn_rightConv_eq_self_of_mem_inf_levelInvariantSubmodule_inf_archCutSubmodule
attribute [-instance] AutomorphicForm.compactSpace_maximalCompactAway AutomorphicForm.compactSpace_adelicMaximalCompact AutomorphicForm.isProbabilityMeasure_maximalCompactHaar AutomorphicForm.isHaarMeasure_maximalCompactHaar AutomorphicForm.compactSpace_maximalCompactAt AutomorphicForm.isProbabilityMeasure_maximalCompactAwayHaar AutomorphicForm.isHaarMeasure_maximalCompactAwayHaar AutomorphicForm.isProbabilityMeasure_maximalCompactAtHaar AutomorphicForm.isHaarMeasure_maximalCompactAtHaar instCountableOfNumberField_definitions RestrictedProduct.SecondCountableTopology_of_principal instCountableElemSetSetsCofinite_definitions instFiniteResidueFieldAdicCompletionRingOfIntegersWithZeroMultiplicativeInt_definitions NumberField.instCompactSpaceAdicCompletionIntegers Rat.adicCompletion.locallyCompactSpace NumberField.instFiniteResidueFieldAdicCompletionIntegers instWeaklyLocallyCompactSpaceAdicCompletionRingOfIntegers_definitions instLocallyCompactSpaceAdicCompletionRingOfIntegers_definitions IsDedekindDomain.HeightOneSpectrum.adicCompletion.instIsDiscreteValuationRingSubtypeMemValuationSubringAdicCompletionIntegers_definitions IsDedekindDomain.HeightOneSpectrum.adicCompletion.instDimensionLEOneSubtypeMemValuationSubringAdicCompletionIntegers_definitions IsDedekindDomain.HeightOneSpectrum.instLiesOverSubtypeAdicCompletionMemValuationSubringAdicCompletionIntegersCompletionIdealAsIdeal IsDedekindDomain.HeightOneSpectrum.adicCompletion.instIsPrincipalIdealRingSubtypeMemValuationSubringAdicCompletionIntegers_definitions IsDedekindDomain.HeightOneSpectrum.adicCompletion.instIsDiscreteValuationRingSubtypeMemSubringIntegerWithZeroMultiplicativeInt_definitions IsDedekindDomain.HeightOneSpectrum.instIsRankOneDiscreteWithZeroMultiplicativeIntAdicCompletionV_definitions
attribute [-simp] ContinuousAddEquiv.restrictedProductPi_apply RestrictedProduct.flatten_homeomorph_apply RestrictedProduct.flatten_homeomorph'_symm_apply ContinuousMulEquiv.restrictedProductPi_symm_apply RestrictedProduct.flatten_homeomorph'_apply RestrictedProduct.flatten_homeomorph_symm_apply ContinuousMulEquiv.restrictedProductPi_apply ContinuousAddEquiv.restrictedProductPi_symm_apply RingEquiv.restrictedProductCongr_symm_apply RingEquiv.restrictedProductCongrRight_apply MulEquiv.restrictedProductCongrRight_apply Equiv.restrictedProductProd_symm_apply_coe Equiv.restrictedProductCongrRight_apply AddEquiv.restrictedProductCongr_apply Equiv.restrictedProductCongrLeft'_symm_apply_apply Equiv.restrictedProductCongr_apply_apply Equiv.restrictedProductCongrLeft_apply_apply RestrictedProduct.flatten_equiv'_apply AddEquiv.restrictedProductCongrRight_apply Equiv.restrictedProductCongr_symm_apply Equiv.restrictedProductCongrRight_symm_apply RestrictedProduct.flatten_equiv'_symm_apply AddEquiv.restrictedProductCongrLeft'_apply Equiv.restrictedProductCongrLeft'_apply RestrictedProduct.flatten_apply RingEquiv.restrictedProductCongr_apply_apply RingEquiv.restrictedProductCongrLeft'_apply Equiv.restrictedProductProd_apply RestrictedProduct.flatten_equiv_apply RestrictedProduct.flatten_equiv_symm_apply LinearEquiv.restrictedProductCongrLeft'_apply RestrictedProduct.not_mem_support RestrictedProduct.mem_structureSubring_iff RestrictedProduct.not_mem_mulSupport RestrictedProduct.support_neg RestrictedProduct.mem_indexSupport_iff RestrictedProduct.mulSupport_inv RestrictedProduct.mapAlongLinearMap_apply AutomorphicForm.fnTwist_zero AutomorphicForm.fnTwist_apply

set_option autoImplicit false

open IsDedekindDomain NumberField AutomorphicForm LanglandsTunnell LanglandsTunnell.Converse
open NumberField.TateGlobal NumberField.AdelicLevel NumberField.AdelicBox NumberField.InfinitePlace.Completion
open AutomorphicForm.WindowedSiegel AutomorphicForm.SiegelCovering NumberField.InfinitePlace LanglandsTunnell.RealArchParam
open scoped nonZeroDivisors

namespace Ws47
namespace C6

open AutomorphicForm.CuspidalConstituent

theorem continuous_of_mem_cuspKFiniteSubmodule (pins : CarrierPins ℚ) (ξ : pins.Z →* ℂˣ)
    {φ : AdelicGL2 (𝓞 ℚ) ℚ → ℂ} (h : φ ∈ cuspKFiniteSubmodule ℚ pins ξ) : Continuous φ := by
  unfold cuspKFiniteSubmodule at h
  refine Submodule.span_induction (p := fun ψ _ => Continuous ψ) ?_ ?_ ?_ ?_ h
  · rintro ψ ⟨-, hc, -⟩
    exact hc
  · exact continuous_zero
  · rintro ψ₁ ψ₂ - - h₁ h₂
    exact h₁.add h₂
  · rintro a ψ - h
    exact h.const_smul a

theorem coversModCentre_classRepSiegelSet_rat :
    CoversModCentre ℚ (classRepSiegelSet ℚ (1/2 : ℝ) 1 (1/2) 2) := by
  have hfin : FiniteIntegralCovering ℚ := fun g =>
    NumberField.AdelicLevel.exists_globalPoints_mul_mem_finiteIntegralGL2_rat g
  have h3 : (1 / 2 : ℝ) ≤ Real.sqrt 3 / 2 := by
    have h1 : (1 : ℝ) ≤ Real.sqrt 3 := by
      rw [show (1 : ℝ) = Real.sqrt 1 from Real.sqrt_one.symm]
      exact Real.sqrt_le_sqrt (by norm_num)
    linarith
  have h := coversModCentre_centreCutSiegelSet_rat hfin (c := (1/2 : ℝ)) (u := (1 : ℝ)) (d₁ := (1/2 : ℝ))
    (d₂ := (2 : ℝ)) h3 (by norm_num) (by norm_num) (by norm_num)
  exact h.mono (centreCutSiegelSet_subset_classRepSiegelSet ℚ _ _ _ _)

end Ws47.C6

open Ws47.C6 AutomorphicForm.CuspidalConstituent in
theorem solution
    (ξ : (productionPinsGeneral ℚ).Z →* ℂˣ)
    (V : Submodule ℂ (AdelicGL2 (𝓞 ℚ) ℚ → ℂ))
    (hV : CuspidalConstituent.IsCuspConstituent ℚ (productionPinsGeneral ℚ) ξ V)
    (N : Ideal (𝓞 ℚ)) (hN : N ≠ ⊥) (tys : ArchTypeFamily ℚ)
    (φ : AdelicGL2 (𝓞 ℚ) ℚ → ℂ)
    (hφ : φ ∈ V ⊓ CuspidalConstituent.levelInvariantSubmodule ℚ (productionPinsGeneral ℚ) N ⊓ archCutSubmodule ℚ tys) :
    ∃ α : AdelicGL2 (𝓞 ℚ) ℚ → ℂ, IsFactorizableTestFn ℚ α ∧ rightConv ℚ φ α = φ := by
  classical
  let U : Subgroup (AdelicGL2 (𝓞 ℚ) ℚ) := levelOne (𝓞 ℚ) ℚ N ⊓ finiteAdelicGL2Subgroup ℚ
  let Y : Submodule ℂ (AdelicGL2 (𝓞 ℚ) ℚ → ℂ) :=
    V ⊓ CuspidalConstituent.levelInvariantSubmodule ℚ (productionPinsGeneral ℚ) N ⊓ archCutSubmodule ℚ tys

  have hY : FiniteDimensional ℂ ↥Y :=
    AutomorphicForm.finiteDimensional_inf_levelInvariantSubmodule_inf_archCutSubmodule_of_isCuspConstituent
      ℚ (1/2 : ℝ) 1 (1/2) 2 (classRepTranslates ℚ) (by norm_num) coversModCentre_classRepSiegelSet_rat ξ N hN tys V hV

  have hYc : ∀ y ∈ Y, Continuous y := fun y hy =>
    continuous_of_mem_cuspKFiniteSubmodule _ ξ (hV.1.le hy.1.1)

  have hYU : ∀ y ∈ Y, ∀ g : AdelicGL2 (𝓞 ℚ) ℚ, ∀ k ∈ U, y (g * k) = y g :=
    fun y hy g k hk => hy.1.2 g k hk

  have hYt : Y ≤ archCutSubmodule ℚ tys := fun y hy => hy.2

  have hYs : ∀ f : AdelicGL2 (𝓞 ℚ) ℚ → ℂ, IsFactorizableTestFn ℚ f → IsLevelSphericalOfType ℚ tys U f →
      ∀ y ∈ Y, rightConv ℚ y f ∈ Y := by
    intro f hfT hsph y hy
    obtain ⟨fa, hfa1, hfa2, hfa3, hfac⟩ := hsph
    have hbf : IsArchBiFinite ℚ tys f := IsArchBiFinite.of_factorization ℚ hfac hfa2
    have hV' : rightConv ℚ y f ∈ V := hV.1.rightConv_mem f tys hfT hbf y hy.1.1
    have hfs : ∀ x, f x ≠ 0 → ∃ a k : AdelicGL2 (𝓞 ℚ) ℚ,
        glFin (𝓞 ℚ) ℚ a = 1 ∧ k ∈ (productionPinsGeneral ℚ).U N ∧ x = a * k := by
      intro x hx
      rw [hfac x] at hx
      have hind : Set.indicator ((glFin (𝓞 ℚ) ℚ) '' (U : Set (AdelicGL2 (𝓞 ℚ) ℚ))) (fun _ => (1 : ℂ))
          (glFin (𝓞 ℚ) ℚ x) ≠ 0 := fun h0 => hx (by rw [h0, mul_zero])
      obtain ⟨k, hkU, hk⟩ := Set.mem_of_indicator_ne_zero hind
      refine ⟨x * k⁻¹, k, ?_, hkU, (inv_mul_cancel_right x k).symm⟩
      rw [map_mul, map_inv, hk, mul_inv_cancel]
    have h2 :=
      AutomorphicForm.CuspidalConstituent.rightConv_mem_levelInvariantSubmodule_inf_archCutSubmodule_of_isArchBiFinite
        ℚ (classRepSiegelSet ℚ (1/2 : ℝ) 1 (1/2) 2) N tys f hfT hbf hfs y (hYc y hy) hy.1.2
    exact ⟨⟨hV', h2.1⟩, h2.2⟩

  obtain ⟨f, hfT, -, -, hrep⟩ :=
    AutomorphicForm.exists_isFactorizableTestFn_isArchBiFinite_forall_rightConv_eq_self_of_finiteDimensional_of_isCompact
      ℚ U (AutomorphicForm.isCompact_levelOne_inf_finiteAdelicGL2Subgroup ℚ N) (levelOne (𝓞 ℚ) ℚ N)
      (isOpen_levelOne (𝓞 ℚ) ℚ hN) rfl tys Y hY hYc hYU hYt hYs
  exact ⟨f, hfT, hrep φ hφ⟩
