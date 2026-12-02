import Definitions.Def_LanglandsTunnell_CubicInduction_ArchCentre3
import Definitions.Def_LanglandsTunnell_CubicInduction_AutomorphyDatum31
import Definitions.Def_NumberField_StandardGlobalAddCharRat
import Definitions.Def_LanglandsTunnell_CubicInduction_SlabL2Cusp
import Theorems.Thm_LanglandsTunnell_CubicInduction_SlabL2_exists_expansion_whittaker3_smoothingOperator
import Theorems.Thm_LanglandsTunnell_CubicInduction_SlabL2_hasDerivAt_integral_mul_comp_archRealLift3_smoothingKernel
import Theorems.Thm_LanglandsTunnell_CubicInduction_expLogSum_coeff_eq_zero_of_re_lt_of_norm_le_rpow
import Theorems.Thm_LanglandsTunnell_CubicInduction_SlabL2_archDeriv_smoothingOperator
import Theorems.Thm_LanglandsTunnell_CubicInduction_SlabL2_continuous_and_isArchSmooth3_smoothingOperator
import Theorems.Thm_LanglandsTunnell_CubicInduction_seed_package_of_mem_span_archDeriv_translate
import Definitions.Def_LanglandsTunnell_CubicInduction_ArchSmoothSpace3

import Theorems.Thm_LanglandsTunnell_CubicInduction_SlabL2_leftOrthFinite_archDerivKernel
import Theorems.Thm_LanglandsTunnell_CubicInduction_SlabL2_continuous_and_hasCompactSupport_of_isSmoothingKernel

import Theorems.Thm_LanglandsTunnell_CubicInduction_whittaker3_iterate_archDeriv_eq_iterate_archDeriv_whittaker3
import Theorems.Thm_LanglandsTunnell_CubicInduction_gauge3_mul_le_of_isCompact_and_norm_smoothingOperator_le_gauge3_pow

import Theorems.Thm_LanglandsTunnell_CubicInduction_smoothingOperator_mem_cuspFunctions_of_isCuspidalAlong
import Theorems.Thm_LanglandsTunnell_CubicInduction_exists_mul_eq_unipotent_mul_diagonal_mul_compact
import Theorems.Thm_LanglandsTunnell_CubicInduction_eq_zero_of_toL2_eq_zero_of_continuous
import Theorems.Thm_LanglandsTunnell_CubicInduction_SlabL2_exists_isCuspLift3_translateRight_norm_eq
import Theorems.Thm_LanglandsTunnell_CubicInduction_SlabL2_integral_archDeriv_smoothingOperator_mul_conj_eq_neg
import Theorems.Thm_LanglandsTunnell_CubicInduction_smoothingModule_orthFinite_and_archDeriv_mem
import Theorems.Thm_LanglandsTunnell_CubicInduction_smoothingModule_expansion_leadingCoeff
import Definitions.Def_LanglandsTunnell_CubicInduction_SpectralOperators3
import P2M.Util
namespace P2MW.S_LanglandsTunnell_CubicInduction_smoothingModule_slabForm
attribute [-instance] instCountableHeightOneSpectrumRingOfIntegers_definitions instCountableHeightOneSpectrumRingOfIntegersRat_definitions WhittakerBlock.sigmaCompactSpace_adelicGL3 M4aHerbrand.Bridge.sigmaCompactSpace_finiteAdeleRing M4aHerbrand.Bridge.sigmaCompactSpace_adeleRing M4aHerbrand.Bridge.sigmaCompactSpace_infiniteAdeleRing M4aHerbrand.Bridge.sigmaCompactSpace_completion M4aHerbrand.Bridge.instT2SpaceAdeleRing instFiniteResidueFieldAdicCompletionRingOfIntegersWithZeroMultiplicativeInt_definitions NumberField.instCompactSpaceAdicCompletionIntegers Rat.adicCompletion.locallyCompactSpace NumberField.instFiniteResidueFieldAdicCompletionIntegers instWeaklyLocallyCompactSpaceAdicCompletionRingOfIntegers_definitions instLocallyCompactSpaceAdicCompletionRingOfIntegers_definitions IsDedekindDomain.HeightOneSpectrum.adicCompletion.instIsDiscreteValuationRingSubtypeMemValuationSubringAdicCompletionIntegers_definitions IsDedekindDomain.HeightOneSpectrum.adicCompletion.instDimensionLEOneSubtypeMemValuationSubringAdicCompletionIntegers_definitions IsDedekindDomain.HeightOneSpectrum.instLiesOverSubtypeAdicCompletionMemValuationSubringAdicCompletionIntegersCompletionIdealAsIdeal IsDedekindDomain.HeightOneSpectrum.adicCompletion.instIsPrincipalIdealRingSubtypeMemValuationSubringAdicCompletionIntegers_definitions IsDedekindDomain.HeightOneSpectrum.adicCompletion.instIsDiscreteValuationRingSubtypeMemSubringIntegerWithZeroMultiplicativeInt_definitions IsDedekindDomain.HeightOneSpectrum.instIsRankOneDiscreteWithZeroMultiplicativeIntAdicCompletionV_definitions instCountableOfNumberField_definitions FLT.SmoothVectors.RightTranslationFn.instAddCommMonoid FLT.SmoothVectors.RightTranslationFn.instMulAction FLT.SmoothVectors.RightTranslationFn.instDistribMulAction instContinuousSMulOfDiscreteTopologyOfContinuousSMulDiscrete AutomorphicForm.compactSpace_maximalCompactAway AutomorphicForm.compactSpace_adelicMaximalCompact AutomorphicForm.isProbabilityMeasure_maximalCompactHaar AutomorphicForm.isHaarMeasure_maximalCompactHaar AutomorphicForm.compactSpace_maximalCompactAt AutomorphicForm.isProbabilityMeasure_maximalCompactAwayHaar AutomorphicForm.isHaarMeasure_maximalCompactAwayHaar AutomorphicForm.isProbabilityMeasure_maximalCompactAtHaar AutomorphicForm.isHaarMeasure_maximalCompactAtHaar RestrictedProduct.SecondCountableTopology_of_principal instCountableElemSetSetsCofinite_definitions
attribute [-simp] IsLocalization.map_moduleTensorEquiv_symm_tmul IsLocalization.leftModuleTensorEquiv_apply IsLocalization.moduleLid_symm_apply IsLocalization.leftModuleTensorEquiv_symm_apply IsLocalization.map_moduleTensorEquiv_tmul AutomorphicForm.classSq_apply AutomorphicForm.classRepEmbedding_one AutomorphicForm.finIdeleExponentAt_one AutomorphicForm.classRepFinIdele_one AutomorphicForm.productionPinsGeneralOf_D AutomorphicForm.productionPinsGeneral_D AutomorphicForm.productionPinsGeneralOf_μ AutomorphicForm.productionPinsGeneralOf_U AutomorphicForm.productionPinsCompact_ν AutomorphicForm.productionPinsCompact_U AutomorphicForm.productionPinsCompact_D AutomorphicForm.productionPinsCompact_nS AutomorphicForm.productionPinsCompact_gen AutomorphicForm.productionPinsCompact_Z AutomorphicForm.productionPinsCompact_mS AutomorphicForm.productionPinsCompact_μ AutomorphicForm.productionPins_nS AutomorphicForm.productionPins_mS AutomorphicForm.productionPins_ν AutomorphicForm.productionPins_Z AutomorphicForm.productionPins_U AutomorphicForm.productionPins_μ AutomorphicForm.productionPins_gen AutomorphicForm.productionPins_D AutomorphicForm.SiegelCoordinates.upperUnit_apply_zero_zero AutomorphicForm.SiegelCoordinates.upperUnit_apply_one_zero AutomorphicForm.SiegelCoordinates.upperUnit_apply_one_one AutomorphicForm.SiegelCoordinates.upperUnit_apply_zero_one FLT.SmoothVectors.RightTranslationFn.toFun_smul FLT.SmoothVectors.RightTranslationFn.mk_toFun FLT.SmoothVectors.RightTranslationFn.toFun_mk FLT.SmoothVectors.mem_smoothVectors_iff AutomorphicForm.HeckeEigensystem.ofRawCentral_toRawCentral AutomorphicForm.HeckeEigensystem.toRawCentral_ofRawCentral AutomorphicForm.HeckeEigensystem.ofRawCentral_a
attribute [-simp] AutomorphicForm.HeckeEigensystem.ofRawCentral_b AutomorphicForm.HeckeEigensystem.toRawCentral_level AutomorphicForm.HeckeEigensystem.toRawCentral_a AutomorphicForm.HeckeEigensystem.ofRawCentral_level AutomorphicForm.HeckeEigensystem.toRawCentral_b AutomorphicForm.SmoothCuspRealizationAt.mk.injEq AutomorphicForm.degenerateEigensystem_a AutomorphicForm.SmoothCuspRealizationAt.mk.sizeOf_spec AutomorphicForm.degenerateEigensystem_b AutomorphicForm.HeckeEigensystem.map_b AutomorphicForm.HeckeEigensystem.map_a AutomorphicForm.HeckeEigensystem.map_level ContinuousAddEquiv.restrictedProductPi_apply RestrictedProduct.flatten_homeomorph_apply RestrictedProduct.flatten_homeomorph'_symm_apply ContinuousMulEquiv.restrictedProductPi_symm_apply RestrictedProduct.flatten_homeomorph'_apply RestrictedProduct.flatten_homeomorph_symm_apply ContinuousMulEquiv.restrictedProductPi_apply ContinuousAddEquiv.restrictedProductPi_symm_apply RingEquiv.restrictedProductCongr_symm_apply RingEquiv.restrictedProductCongrRight_apply MulEquiv.restrictedProductCongrRight_apply Equiv.restrictedProductProd_symm_apply_coe Equiv.restrictedProductCongrRight_apply AddEquiv.restrictedProductCongr_apply Equiv.restrictedProductCongrLeft'_symm_apply_apply Equiv.restrictedProductCongr_apply_apply Equiv.restrictedProductCongrLeft_apply_apply RestrictedProduct.flatten_equiv'_apply AddEquiv.restrictedProductCongrRight_apply Equiv.restrictedProductCongr_symm_apply Equiv.restrictedProductCongrRight_symm_apply RestrictedProduct.flatten_equiv'_symm_apply AddEquiv.restrictedProductCongrLeft'_apply Equiv.restrictedProductCongrLeft'_apply RestrictedProduct.flatten_apply RingEquiv.restrictedProductCongr_apply_apply RingEquiv.restrictedProductCongrLeft'_apply Equiv.restrictedProductProd_apply
attribute [-simp] RestrictedProduct.flatten_equiv_apply RestrictedProduct.flatten_equiv_symm_apply LinearEquiv.restrictedProductCongrLeft'_apply RestrictedProduct.not_mem_support RestrictedProduct.mem_structureSubring_iff RestrictedProduct.not_mem_mulSupport RestrictedProduct.support_neg RestrictedProduct.mem_indexSupport_iff RestrictedProduct.mulSupport_inv RestrictedProduct.mapAlongLinearMap_apply LanglandsTunnell.CubicInduction.diagonal3_coe LanglandsTunnell.CubicInduction.halfModulus3_one LanglandsTunnell.CubicInduction.torusChar3_one LanglandsTunnell.CubicInduction.fnTwist3_apply

set_option autoImplicit false

p2m_open "IsDedekindDomain NumberField AutomorphicForm~isProbabilityMeasure_productionPins_ν MeasureTheory"
open LanglandsTunnell.CubicInduction LanglandsTunnell.CubicInduction.SlabL2
open LanglandsTunnell.CubicInduction.WhittakerBlock (IsCentreFinite)
open Matrix

noncomputable section

namespace MemB48

section WhittakerLinearity

open MeasureTheory

end WhittakerLinearity

attribute [local instance] NumberField.AdelicHaar.glBorel

scoped instance borelSpace_G48 : BorelSpace (AdelicGL 3 (𝓞 ℚ) ℚ) := NumberField.AdelicHaar.borelSpace_glBorel (Fin 3) (𝓞 ℚ) ℚ

attribute [local instance] NumberField.AdelicHaar.glBorel

def LeftOrthFinite (φ : AdelicGL 3 (𝓞 ℚ) ℚ → ℂ) : Prop :=
  ∃ S : Finset (AdelicGL 3 (𝓞 ℚ) ℚ → ℂ), ∀ k : AdelicGL 3 (𝓞 ℚ) ℚ,
    (∀ p : HeightOneSpectrum (𝓞 ℚ), componentAt3 (𝓞 ℚ) ℚ p k = 1) → archComponent3 (𝓞 ℚ) ℚ k ∈ orth3 →
      (fun g => φ (k⁻¹ * g)) ∈ Submodule.span ℂ (S : Set (AdelicGL 3 (𝓞 ℚ) ℚ → ℂ))

def kernels : Set (AdelicGL 3 (𝓞 ℚ) ℚ → ℂ) := {φ | IsSmoothingKernel φ ∧ LeftOrthFinite φ}

def modl (u : AdelicGL 3 (𝓞 ℚ) ℚ → ℂ) : Submodule ℂ (AdelicGL 3 (𝓞 ℚ) ℚ → ℂ) :=
  Submodule.span ℂ ((fun φ => smoothingOperator φ u) '' kernels)

theorem archDeriv_add_of_isArchSmooth3 {φ ψ : AdelicGL 3 (𝓞 ℚ) ℚ → ℂ} (hφ : WhittakerBlock.IsArchSmooth3 φ)
    (hψ : WhittakerBlock.IsArchSmooth3 ψ) (i j : Fin 3) :
    WhittakerBlock.archDeriv i j (φ + ψ) = WhittakerBlock.archDeriv i j φ + WhittakerBlock.archDeriv i j ψ :=
  congrArg Subtype.val ((WhittakerBlock.archDerivₗ i j).map_add ⟨φ, hφ⟩ ⟨ψ, hψ⟩)

theorem archDeriv_smul_of_isArchSmooth3 {φ : AdelicGL 3 (𝓞 ℚ) ℚ → ℂ} (hφ : WhittakerBlock.IsArchSmooth3 φ) (c : ℂ) (i j : Fin 3) :
    WhittakerBlock.archDeriv i j (c • φ) = c • WhittakerBlock.archDeriv i j φ :=
  congrArg Subtype.val ((WhittakerBlock.archDerivₗ i j).map_smul c ⟨φ, hφ⟩)

open scoped InnerProductSpace in

theorem formB_eq_inner (ω : (AdeleRing (𝓞 ℚ) ℚ)ˣ →* ℂˣ) (a b : ℝ) (Φ₀ : Set (AdelicGL 3 (𝓞 ℚ) ℚ))
    (w w' : AdelicGL 3 (𝓞 ℚ) ℚ → ℂ) (hw : w ∈ automorphicSubmodule ω a b Φ₀) (hw' : w' ∈ automorphicSubmodule ω a b Φ₀) :
    ∫ g, w g * (starRingEnd ℂ) (w' g) ∂(domainMeasure a b Φ₀) =
      ⟪toL2 ω a b Φ₀ ⟨w', hw'⟩, toL2 ω a b Φ₀ ⟨w, hw⟩⟫_ℂ := by
  rw [toL2_apply, toL2_apply, MeasureTheory.L2.inner_def]
  refine integral_congr_ae ?_
  filter_upwards [hw.2.2.coeFn_toLp, hw'.2.2.coeFn_toLp] with g hg hg'
  simp only [hg, hg', RCLike.inner_apply]

end MemB48
p2m_reactivate "P2MW.S_LanglandsTunnell_CubicInduction_smoothingModule_slabForm.MemB48"

end
p2m_reactivate "P2MW.S_LanglandsTunnell_CubicInduction_smoothingModule_slabForm.MemB48"

attribute [local instance] NumberField.AdelicHaar.glBorel

open MemB48 in
open scoped Classical InnerProductSpace in
theorem solution
    (ω : (AdeleRing (𝓞 ℚ) ℚ)ˣ →* ℂˣ) (hω : ∀ z : (AdeleRing (𝓞 ℚ) ℚ)ˣ, ‖(ω z : ℂ)‖ = 1)
    (f : AdelicGL 3 (𝓞 ℚ) ℚ → ℂ) (hc : Continuous f)
    (haut : ∀ (γ : GL (Fin 3) ℚ) (g : AdelicGL 3 (𝓞 ℚ) ℚ), f (globalPointsGL 3 (𝓞 ℚ) ℚ γ * g) = f g)
    (hcen : ∀ (z : (AdeleRing (𝓞 ℚ) ℚ)ˣ) (g : AdelicGL 3 (𝓞 ℚ) ℚ),
      f (centralScalarGL 3 (𝓞 ℚ) ℚ z * g) = (ω z : ℂ) * f g)
    (hmg : IsModerateGrowth3 ℚ f)
    (hP21 : IsCuspidalAlongP21 (productionPinsOf ℚ ∅ (fun _ => ⊥) (fun _ => 1) (AdelicBox.adelicBox ℚ)) f)
    (hP12 : IsCuspidalAlongP12 (productionPinsOf ℚ ∅ (fun _ => ⊥) (fun _ => 1) (AdelicBox.adelicBox ℚ)) f)
    (hsa : WhittakerBlock.IsArchSmooth3 f)
    (hKf : ∃ s : Finset (AdelicGL 3 (𝓞 ℚ) ℚ → ℂ), ∀ k : AdelicGL 3 (𝓞 ℚ) ℚ,
      (∀ p : HeightOneSpectrum (𝓞 ℚ), componentAt3 (𝓞 ℚ) ℚ p k = 1) → archComponent3 (𝓞 ℚ) ℚ k ∈ orth3 →
        (fun g => f (g * k)) ∈ Submodule.span ℂ (s : Set (AdelicGL 3 (𝓞 ℚ) ℚ → ℂ)))
    (n : ℕ) (c : Fin n → ℂ) (t : Fin n → AdelicGL 3 (𝓞 ℚ) ℚ) (ht : ∀ i, archComponent3 (𝓞 ℚ) ℚ (t i) = 1)
    (hz : IsCentreFinite fun x => ∑ i, c i * f (x * t i))
    (u : AdelicGL 3 (𝓞 ℚ) ℚ → ℂ)
    (hu : u ∈ Submodule.span ℂ {φ : AdelicGL 3 (𝓞 ℚ) ℚ → ℂ | ∃ (w : List (Fin 3 × Fin 3)) (h : AdelicGL 3 (𝓞 ℚ) ℚ),
          φ = List.foldr (fun ij φ => WhittakerBlock.archDeriv ij.1 ij.2 φ)
            (fun g => ∑ i, c i * f (g * h * t i)) w})
    (m J : ℕ) (e : Fin m → ℂ) (he : Function.Injective e)
    (a : Fin m → Fin J → ℝ → AdelicGL 3 (𝓞 ℚ) ℚ → ℂ)
    (hcont : ∀ i j, ContinuousOn (fun p : ℝ × AdelicGL 3 (𝓞 ℚ) ℚ => a i j p.1 p.2) {p | 0 < p.1})
    (τ : ℝ) (hτ : 1 / 2 < τ)
    (hexp : ∀ K : Set (AdelicGL 3 (𝓞 ℚ) ℚ), IsCompact K → ∀ b : ℝ, 1 ≤ b → ∃ C : ℝ, ∀ k ∈ K,
          ∀ y₂ : ℝ, b⁻¹ ≤ y₂ → y₂ ≤ b → ∀ y₁ : ℝ, 0 < y₁ → y₁ ≤ 1 →
          ‖whittaker3 (productionPinsOf ℚ ∅ (fun _ => ⊥) (fun _ => 1) (AdelicBox.adelicBox ℚ))
              NumberField.StandardAddChar.psiQ u
              (WhittakerBlock.archRealLift3 (fun i j => if i = j then ![y₁ * y₂, y₂, 1] i else 0) * k) -
            (∑ i : Fin m, ∑ j : Fin J, a i j y₂ k * ((y₁ : ℂ) ^ e i * ((Real.log y₁ : ℝ) : ℂ) ^ (j : ℕ)))‖ ≤
          C * y₁ ^ τ)
    (i₀ : Fin m) (hD : (e i₀).re = 1 / 2)
    (Φ₀ : Set (AdelicGL 3 (𝓞 ℚ) ℚ)) (hΦ₀ : IsSlabDomain 1 2 Φ₀) :
    (∀ (z : ℂ), ∀ w₁ ∈ Submodule.span ℂ ((fun φ => smoothingOperator φ u) '' {φ : AdelicGL 3 (𝓞 ℚ) ℚ → ℂ | IsSmoothingKernel φ ∧
        ∃ S : Finset (AdelicGL 3 (𝓞 ℚ) ℚ → ℂ), ∀ k : AdelicGL 3 (𝓞 ℚ) ℚ,
          (∀ p : HeightOneSpectrum (𝓞 ℚ), componentAt3 (𝓞 ℚ) ℚ p k = 1) → archComponent3 (𝓞 ℚ) ℚ k ∈ orth3 →
            (fun g => φ (k⁻¹ * g)) ∈ Submodule.span ℂ (S : Set (AdelicGL 3 (𝓞 ℚ) ℚ → ℂ))}), ∀ w₂ ∈ Submodule.span ℂ ((fun φ => smoothingOperator φ u) '' {φ : AdelicGL 3 (𝓞 ℚ) ℚ → ℂ | IsSmoothingKernel φ ∧
        ∃ S : Finset (AdelicGL 3 (𝓞 ℚ) ℚ → ℂ), ∀ k : AdelicGL 3 (𝓞 ℚ) ℚ,
          (∀ p : HeightOneSpectrum (𝓞 ℚ), componentAt3 (𝓞 ℚ) ℚ p k = 1) → archComponent3 (𝓞 ℚ) ℚ k ∈ orth3 →
            (fun g => φ (k⁻¹ * g)) ∈ Submodule.span ℂ (S : Set (AdelicGL 3 (𝓞 ℚ) ℚ → ℂ))}), ∀ w' ∈ Submodule.span ℂ ((fun φ => smoothingOperator φ u) '' {φ : AdelicGL 3 (𝓞 ℚ) ℚ → ℂ | IsSmoothingKernel φ ∧
        ∃ S : Finset (AdelicGL 3 (𝓞 ℚ) ℚ → ℂ), ∀ k : AdelicGL 3 (𝓞 ℚ) ℚ,
          (∀ p : HeightOneSpectrum (𝓞 ℚ), componentAt3 (𝓞 ℚ) ℚ p k = 1) → archComponent3 (𝓞 ℚ) ℚ k ∈ orth3 →
            (fun g => φ (k⁻¹ * g)) ∈ Submodule.span ℂ (S : Set (AdelicGL 3 (𝓞 ℚ) ℚ → ℂ))}), (fun w w' : AdelicGL 3 (𝓞 ℚ) ℚ → ℂ => ∫ g, w g * (starRingEnd ℂ) (w' g) ∂(domainMeasure 1 2 Φ₀)) (z • w₁ + w₂) w' = z * (fun w w' : AdelicGL 3 (𝓞 ℚ) ℚ → ℂ => ∫ g, w g * (starRingEnd ℂ) (w' g) ∂(domainMeasure 1 2 Φ₀)) w₁ w' + (fun w w' : AdelicGL 3 (𝓞 ℚ) ℚ → ℂ => ∫ g, w g * (starRingEnd ℂ) (w' g) ∂(domainMeasure 1 2 Φ₀)) w₂ w') ∧
    (∀ w ∈ Submodule.span ℂ ((fun φ => smoothingOperator φ u) '' {φ : AdelicGL 3 (𝓞 ℚ) ℚ → ℂ | IsSmoothingKernel φ ∧
        ∃ S : Finset (AdelicGL 3 (𝓞 ℚ) ℚ → ℂ), ∀ k : AdelicGL 3 (𝓞 ℚ) ℚ,
          (∀ p : HeightOneSpectrum (𝓞 ℚ), componentAt3 (𝓞 ℚ) ℚ p k = 1) → archComponent3 (𝓞 ℚ) ℚ k ∈ orth3 →
            (fun g => φ (k⁻¹ * g)) ∈ Submodule.span ℂ (S : Set (AdelicGL 3 (𝓞 ℚ) ℚ → ℂ))}), w ≠ 0 → 0 < ((fun w w' : AdelicGL 3 (𝓞 ℚ) ℚ → ℂ => ∫ g, w g * (starRingEnd ℂ) (w' g) ∂(domainMeasure 1 2 Φ₀)) w w).re) ∧
    (∀ w ∈ Submodule.span ℂ ((fun φ => smoothingOperator φ u) '' {φ : AdelicGL 3 (𝓞 ℚ) ℚ → ℂ | IsSmoothingKernel φ ∧
        ∃ S : Finset (AdelicGL 3 (𝓞 ℚ) ℚ → ℂ), ∀ k : AdelicGL 3 (𝓞 ℚ) ℚ,
          (∀ p : HeightOneSpectrum (𝓞 ℚ), componentAt3 (𝓞 ℚ) ℚ p k = 1) → archComponent3 (𝓞 ℚ) ℚ k ∈ orth3 →
            (fun g => φ (k⁻¹ * g)) ∈ Submodule.span ℂ (S : Set (AdelicGL 3 (𝓞 ℚ) ℚ → ℂ))}), ∀ w' ∈ Submodule.span ℂ ((fun φ => smoothingOperator φ u) '' {φ : AdelicGL 3 (𝓞 ℚ) ℚ → ℂ | IsSmoothingKernel φ ∧
        ∃ S : Finset (AdelicGL 3 (𝓞 ℚ) ℚ → ℂ), ∀ k : AdelicGL 3 (𝓞 ℚ) ℚ,
          (∀ p : HeightOneSpectrum (𝓞 ℚ), componentAt3 (𝓞 ℚ) ℚ p k = 1) → archComponent3 (𝓞 ℚ) ℚ k ∈ orth3 →
            (fun g => φ (k⁻¹ * g)) ∈ Submodule.span ℂ (S : Set (AdelicGL 3 (𝓞 ℚ) ℚ → ℂ))}), ∀ i j : Fin 3,
          (fun w w' : AdelicGL 3 (𝓞 ℚ) ℚ → ℂ => ∫ g, w g * (starRingEnd ℂ) (w' g) ∂(domainMeasure 1 2 Φ₀)) (WhittakerBlock.archDeriv i j w) w' = - (fun w w' : AdelicGL 3 (𝓞 ℚ) ℚ → ℂ => ∫ g, w g * (starRingEnd ℂ) (w' g) ∂(domainMeasure 1 2 Φ₀)) w (WhittakerBlock.archDeriv i j w')) ∧
    ∀ k : AdelicGL 3 (𝓞 ℚ) ℚ,
          (∀ p : HeightOneSpectrum (𝓞 ℚ), componentAt3 (𝓞 ℚ) ℚ p k = 1) → archComponent3 (𝓞 ℚ) ℚ k ∈ orth3 →
            ∀ w ∈ Submodule.span ℂ ((fun φ => smoothingOperator φ u) '' {φ : AdelicGL 3 (𝓞 ℚ) ℚ → ℂ | IsSmoothingKernel φ ∧
        ∃ S : Finset (AdelicGL 3 (𝓞 ℚ) ℚ → ℂ), ∀ k : AdelicGL 3 (𝓞 ℚ) ℚ,
          (∀ p : HeightOneSpectrum (𝓞 ℚ), componentAt3 (𝓞 ℚ) ℚ p k = 1) → archComponent3 (𝓞 ℚ) ℚ k ∈ orth3 →
            (fun g => φ (k⁻¹ * g)) ∈ Submodule.span ℂ (S : Set (AdelicGL 3 (𝓞 ℚ) ℚ → ℂ))}), ∀ w' ∈ Submodule.span ℂ ((fun φ => smoothingOperator φ u) '' {φ : AdelicGL 3 (𝓞 ℚ) ℚ → ℂ | IsSmoothingKernel φ ∧
        ∃ S : Finset (AdelicGL 3 (𝓞 ℚ) ℚ → ℂ), ∀ k : AdelicGL 3 (𝓞 ℚ) ℚ,
          (∀ p : HeightOneSpectrum (𝓞 ℚ), componentAt3 (𝓞 ℚ) ℚ p k = 1) → archComponent3 (𝓞 ℚ) ℚ k ∈ orth3 →
            (fun g => φ (k⁻¹ * g)) ∈ Submodule.span ℂ (S : Set (AdelicGL 3 (𝓞 ℚ) ℚ → ℂ))}), (fun w w' : AdelicGL 3 (𝓞 ℚ) ℚ → ℂ => ∫ g, w g * (starRingEnd ℂ) (w' g) ∂(domainMeasure 1 2 Φ₀)) (fun g => w (g * k)) (fun g => w' (g * k)) = (fun w w' : AdelicGL 3 (𝓞 ℚ) ℚ → ℂ => ∫ g, w g * (starRingEnd ℂ) (w' g) ∂(domainMeasure 1 2 Φ₀)) w w' := by
  classical
  haveI := NumberField.AdelicHaar.isHaarMeasure_adelicGLHaar (Fin 3) (𝓞 ℚ) ℚ
  haveI : IsLocallyFiniteMeasure (NumberField.AdelicHaar.adelicGLHaar (Fin 3) (𝓞 ℚ) ℚ) := isLocallyFiniteMeasure_of_isFiniteMeasureOnCompacts
  obtain ⟨hUc, hUaut, hUcen, hUmg, hUP21, hUP12, hUsa, hUcw⟩ :=
    LanglandsTunnell.CubicInduction.seed_package_of_mem_span_archDeriv_translate ω hω f hc haut hcen hmg hP21 hP12 hsa hKf n c t
      ht hz u hu m J e he a hcont τ hτ hexp i₀ hD
  have hUli : LocallyIntegrable u (NumberField.AdelicHaar.adelicGLHaar (Fin 3) (𝓞 ℚ) ℚ) := hUc.locallyIntegrable
  have hSiegel := LanglandsTunnell.CubicInduction.exists_mul_eq_unipotent_mul_diagonal_mul_compact

  have gen_cusp : ∀ φ ∈ kernels, smoothingOperator φ u ∈ cuspFunctions ω 1 2 Φ₀ := fun φ hφ =>
    LanglandsTunnell.CubicInduction.smoothingOperator_mem_cuspFunctions_of_isCuspidalAlong ω 1 2 Φ₀ hΦ₀ hSiegel u hUc
      hUaut hUcen hUmg hUP21 hUP12 φ hφ.1
  have hMle : modl u ≤ automorphicSubmodule ω 1 2 Φ₀ :=
    Submodule.span_le.mpr (by rintro _ ⟨φ, hφ, rfl⟩; exact (gen_cusp φ hφ).1)
  have hMcont : ∀ w ∈ modl u, Continuous w := by
    intro w hw
    refine Submodule.span_induction (p := fun w _ => Continuous w) ?_ ?_ ?_ ?_ hw
    · rintro _ ⟨φ, hφ, rfl⟩; exact (gen_cusp φ hφ).2.1
    · exact continuous_const
    · intro _ _ _ _ h₁ h₂; exact h₁.add h₂
    · intro z _ _ h; exact h.const_smul z

  have hB : ∀ (w : AdelicGL 3 (𝓞 ℚ) ℚ → ℂ) (hw : w ∈ modl u) (w' : AdelicGL 3 (𝓞 ℚ) ℚ → ℂ) (hw' : w' ∈ modl u),
      ∫ g, w g * (starRingEnd ℂ) (w' g) ∂(domainMeasure 1 2 Φ₀) =
        ⟪toL2 ω 1 2 Φ₀ ⟨w', hMle hw'⟩, toL2 ω 1 2 Φ₀ ⟨w, hMle hw⟩⟫_ℂ :=
    fun w hw w' hw' => formB_eq_inner ω 1 2 Φ₀ w w' (hMle hw) (hMle hw')

  obtain ⟨-, hC5⟩ := LanglandsTunnell.CubicInduction.smoothingModule_orthFinite_and_archDeriv_mem ω hω f hc haut hcen hmg hP21
    hP12 hsa hKf n c t ht hz u hu m J e he a hcont τ hτ hexp i₀ hD
  obtain ⟨hC4, -⟩ := LanglandsTunnell.CubicInduction.smoothingModule_expansion_leadingCoeff ω hω f hc haut hcen hmg hP21
    hP12 hsa hKf n c t ht hz u hu m J e he a hcont τ hτ hexp i₀ hD
  have hDm : ∀ w ∈ modl u, ∀ i j : Fin 3, WhittakerBlock.archDeriv i j w ∈ modl u := fun w hw => hC5 w hw
  have hRm : ∀ w ∈ modl u, ∀ k : AdelicGL 3 (𝓞 ℚ) ℚ, (∀ p : HeightOneSpectrum (𝓞 ℚ), componentAt3 (𝓞 ℚ) ℚ p k = 1) →
      archComponent3 (𝓞 ℚ) ℚ k ∈ orth3 → (fun g => w (g * k)) ∈ modl u := fun w hw k hk1 hk2 => (hC4 w hw k hk1 hk2).1
  have hSm : ∀ w ∈ modl u, WhittakerBlock.IsArchSmooth3 w := by
    intro w hw
    refine Submodule.span_induction (p := fun w _ => WhittakerBlock.IsArchSmooth3 w) ?_ ?_ ?_ ?_ hw
    · rintro _ ⟨φ, hφ, rfl⟩
      exact (LanglandsTunnell.CubicInduction.SlabL2.continuous_and_isArchSmooth3_smoothingOperator φ u hφ.1 hUli).2
    · exact WhittakerBlock.smoothFunctions3.zero_mem
    · intro _ _ _ _ h₁ h₂; exact WhittakerBlock.smoothFunctions3.add_mem h₁ h₂
    · intro z _ _ h; exact WhittakerBlock.smoothFunctions3.smul_mem z h

  let T : ↥(modl u) →ₗ[ℂ] Carrier 1 2 Φ₀ := (toL2 ω 1 2 Φ₀).comp (Submodule.inclusion hMle)
  have hT : ∀ (w : AdelicGL 3 (𝓞 ℚ) ℚ → ℂ) (hw : w ∈ modl u), T ⟨w, hw⟩ = toL2 ω 1 2 Φ₀ ⟨w, hMle hw⟩ := fun w hw => rfl
  let D : Fin 3 → Fin 3 → ↥(modl u) →ₗ[ℂ] ↥(modl u) := fun i j =>
    { toFun := fun w => ⟨WhittakerBlock.archDeriv i j w, hDm w w.2 i j⟩
      map_add' := fun w₁ w₂ => Subtype.ext (archDeriv_add_of_isArchSmooth3 (hSm _ w₁.2) (hSm _ w₂.2) i j)
      map_smul' := fun z w => Subtype.ext (archDeriv_smul_of_isArchSmooth3 (hSm _ w.2) z i j) }
  have hD : ∀ i j (w : AdelicGL 3 (𝓞 ℚ) ℚ → ℂ) (hw : w ∈ modl u), (D i j ⟨w, hw⟩ : AdelicGL 3 (𝓞 ℚ) ℚ → ℂ) = WhittakerBlock.archDeriv i j w :=
    fun i j w hw => rfl
  refine ⟨?B2, ?B3, ?B4, ?B5⟩
  case B2 =>
    intro z w₁ hw₁ w₂ hw₂ w' hw'
    have h12 : z • w₁ + w₂ ∈ modl u := (modl u).add_mem ((modl u).smul_mem z hw₁) hw₂
    show ∫ g, (z • w₁ + w₂) g * (starRingEnd ℂ) (w' g) ∂(domainMeasure 1 2 Φ₀) =
      z * ∫ g, w₁ g * (starRingEnd ℂ) (w' g) ∂(domainMeasure 1 2 Φ₀) + ∫ g, w₂ g * (starRingEnd ℂ) (w' g) ∂(domainMeasure 1 2 Φ₀)
    rw [hB _ h12 _ hw', hB _ hw₁ _ hw', hB _ hw₂ _ hw']
    have hlin : (toL2 ω 1 2 Φ₀ ⟨z • w₁ + w₂, hMle h12⟩ : Carrier 1 2 Φ₀) =
        z • toL2 ω 1 2 Φ₀ ⟨w₁, hMle hw₁⟩ + toL2 ω 1 2 Φ₀ ⟨w₂, hMle hw₂⟩ := by
      rw [← map_smul, ← map_add]; rfl
    rw [hlin, inner_add_right, inner_smul_right]
  case B3 =>
    intro w hw hne
    show 0 < (∫ g, w g * (starRingEnd ℂ) (w g) ∂(domainMeasure 1 2 Φ₀)).re
    rw [hB _ hw _ hw, inner_self_eq_norm_sq_to_K]
    have hne' : toL2 ω 1 2 Φ₀ ⟨w, hMle hw⟩ ≠ 0 := fun h0 =>
      hne (LanglandsTunnell.CubicInduction.eq_zero_of_toL2_eq_zero_of_continuous ω 1 2 Φ₀ hΦ₀ w (hMle hw) (hMcont w hw) h0)
    have hpos : 0 < ‖toL2 ω 1 2 Φ₀ ⟨w, hMle hw⟩‖ := norm_pos_iff.mpr hne'
    norm_cast
    exact pow_pos hpos 2
  case B4 =>
    intro w hw w' hw' i j
    show ∫ g, WhittakerBlock.archDeriv i j w g * (starRingEnd ℂ) (w' g) ∂(domainMeasure 1 2 Φ₀) =
      - ∫ g, w g * (starRingEnd ℂ) (WhittakerBlock.archDeriv i j w' g) ∂(domainMeasure 1 2 Φ₀)
    rw [hB _ (hDm w hw i j) _ hw', hB _ hw _ (hDm w' hw' i j)]

    suffices key : ∀ (x y : ↥(modl u)), ⟪T y, T (D i j x)⟫_ℂ = - ⟪T (D i j y), T x⟫_ℂ by
      have := key ⟨w, hw⟩ ⟨w', hw'⟩
      simpa only [hT, hD] using this

    have gen : ∀ (φ : AdelicGL 3 (𝓞 ℚ) ℚ → ℂ) (hφ : φ ∈ kernels) (φ' : AdelicGL 3 (𝓞 ℚ) ℚ → ℂ) (hφ' : φ' ∈ kernels)
        (hg : smoothingOperator φ u ∈ modl u) (hg' : smoothingOperator φ' u ∈ modl u),
        ⟪T ⟨smoothingOperator φ' u, hg'⟩, T (D i j ⟨smoothingOperator φ u, hg⟩)⟫_ℂ =
          - ⟪T (D i j ⟨smoothingOperator φ' u, hg'⟩), T ⟨smoothingOperator φ u, hg⟩⟫_ℂ := by
      intro φ hφ φ' hφ' hg hg'
      have e := LanglandsTunnell.CubicInduction.SlabL2.integral_archDeriv_smoothingOperator_mul_conj_eq_neg ω hω 1 2 Φ₀ hΦ₀
        hSiegel u hUc hUaut hUcen hUmg hUP21 hUP12 φ φ' hφ.1 hφ'.1 i j
      rw [hB _ (hDm _ hg i j) _ hg', hB _ hg _ (hDm _ hg' i j)] at e
      simpa only [hT, hD] using e

    intro x y
    obtain ⟨x, hx⟩ := x
    revert y
    refine Submodule.span_induction (p := fun x hx => ∀ y : ↥(modl u),
      ⟪T y, T (D i j ⟨x, hx⟩)⟫_ℂ = - ⟪T (D i j y), T ⟨x, hx⟩⟫_ℂ) ?_ ?_ ?_ ?_ hx
    · rintro _ ⟨φ, hφ, rfl⟩ y
      obtain ⟨y, hy⟩ := y
      refine Submodule.span_induction (p := fun y hy =>
        ⟪T ⟨y, hy⟩, T (D i j ⟨smoothingOperator φ u, Submodule.subset_span ⟨φ, hφ, rfl⟩⟩)⟫_ℂ =
          - ⟪T (D i j ⟨y, hy⟩), T ⟨smoothingOperator φ u, Submodule.subset_span ⟨φ, hφ, rfl⟩⟩⟫_ℂ) ?_ ?_ ?_ ?_ hy
      · rintro _ ⟨φ', hφ', rfl⟩
        exact gen φ hφ φ' hφ' _ _
      · have h0 : (⟨0, (modl u).zero_mem⟩ : ↥(modl u)) = 0 := rfl
        simp only [h0, map_zero, inner_zero_left, neg_zero]
      · intro y₁ y₂ hy₁ hy₂ h₁ h₂
        have h12 : (⟨y₁ + y₂, (modl u).add_mem hy₁ hy₂⟩ : ↥(modl u)) = ⟨y₁, hy₁⟩ + ⟨y₂, hy₂⟩ := rfl
        rw [h12, map_add, map_add, map_add, inner_add_left, inner_add_left, h₁, h₂, neg_add]
      · intro z y hy h
        have hz : (⟨z • y, (modl u).smul_mem z hy⟩ : ↥(modl u)) = z • ⟨y, hy⟩ := rfl
        rw [hz, map_smul, map_smul, map_smul, inner_smul_left, inner_smul_left, h, mul_neg]
    · intro y
      have h0 : (⟨0, (modl u).zero_mem⟩ : ↥(modl u)) = 0 := rfl
      simp only [h0, map_zero, inner_zero_right, inner_zero_right, neg_zero]
    · intro x₁ x₂ hx₁ hx₂ h₁ h₂ y
      have h12 : (⟨x₁ + x₂, (modl u).add_mem hx₁ hx₂⟩ : ↥(modl u)) = ⟨x₁, hx₁⟩ + ⟨x₂, hx₂⟩ := rfl
      rw [h12, map_add, map_add, map_add, inner_add_right, inner_add_right, h₁ y, h₂ y, neg_add]
    · intro z x hx h y
      have hz : (⟨z • x, (modl u).smul_mem z hx⟩ : ↥(modl u)) = z • ⟨x, hx⟩ := rfl
      rw [hz, map_smul, map_smul, map_smul, inner_smul_right, inner_smul_right, h y, mul_neg]
  case B5 =>
    intro k hk1 hk2 w hw w' hw'
    obtain ⟨U, hlift, hnorm, -, -, -⟩ :=
      LanglandsTunnell.CubicInduction.SlabL2.exists_isCuspLift3_translateRight_norm_eq ω hω 1 2 Φ₀ hΦ₀

    have key : ∀ (w : AdelicGL 3 (𝓞 ℚ) ℚ → ℂ) (hw : w ∈ modl u), ∃ hc : toL2 ω 1 2 Φ₀ ⟨w, hMle hw⟩ ∈ cuspidalSubspace ω 1 2 Φ₀,
        ((U k) ⟨toL2 ω 1 2 Φ₀ ⟨w, hMle hw⟩, hc⟩ : Carrier 1 2 Φ₀) =
          toL2 ω 1 2 Φ₀ ⟨fun g => w (g * k), hMle (hRm w hw k hk1 hk2)⟩ := by
      intro w hw
      refine Submodule.span_induction (p := fun w hw => ∃ hc : toL2 ω 1 2 Φ₀ ⟨w, hMle hw⟩ ∈ cuspidalSubspace ω 1 2 Φ₀,
        ((U k) ⟨toL2 ω 1 2 Φ₀ ⟨w, hMle hw⟩, hc⟩ : Carrier 1 2 Φ₀) =
          toL2 ω 1 2 Φ₀ ⟨fun g => w (g * k), hMle (hRm w hw k hk1 hk2)⟩) ?_ ?_ ?_ ?_ hw
      · rintro _ ⟨φ, hφ, rfl⟩
        have hF := gen_cusp φ hφ
        obtain ⟨hRF, e⟩ := hlift k (smoothingOperator φ u) hF
        exact ⟨toL2_mem_cuspidalSubspace_of_mem_cuspFunctions ω 1 2 Φ₀ hF, e⟩
      · have h0 : (⟨(0 : AdelicGL 3 (𝓞 ℚ) ℚ → ℂ), hMle (modl u).zero_mem⟩ : ↥(automorphicSubmodule ω 1 2 Φ₀)) = 0 := rfl
        have h0' : (⟨(fun g => (0 : AdelicGL 3 (𝓞 ℚ) ℚ → ℂ) (g * k)), hMle (hRm 0 (modl u).zero_mem k hk1 hk2)⟩ :
            ↥(automorphicSubmodule ω 1 2 Φ₀)) = 0 := rfl
        refine ⟨by rw [h0, map_zero]; exact (cuspidalSubspace ω 1 2 Φ₀).zero_mem, ?_⟩
        have : (⟨toL2 ω 1 2 Φ₀ ⟨0, hMle (modl u).zero_mem⟩, by rw [h0, map_zero]; exact (cuspidalSubspace ω 1 2 Φ₀).zero_mem⟩ :
            ↥(cuspidalSubspace ω 1 2 Φ₀)) = 0 := by
          apply Subtype.ext; show toL2 ω 1 2 Φ₀ ⟨0, hMle (modl u).zero_mem⟩ = 0; rw [h0, map_zero]
        rw [this, map_zero, h0', map_zero]; rfl
      · rintro w₁ w₂ hw₁ hw₂ ⟨hc₁, e₁⟩ ⟨hc₂, e₂⟩
        have h12 : (⟨w₁ + w₂, hMle ((modl u).add_mem hw₁ hw₂)⟩ : ↥(automorphicSubmodule ω 1 2 Φ₀)) =
            ⟨w₁, hMle hw₁⟩ + ⟨w₂, hMle hw₂⟩ := rfl
        have h12' : (⟨(fun g => (w₁ + w₂) (g * k)), hMle (hRm _ ((modl u).add_mem hw₁ hw₂) k hk1 hk2)⟩ :
            ↥(automorphicSubmodule ω 1 2 Φ₀)) =
            ⟨fun g => w₁ (g * k), hMle (hRm w₁ hw₁ k hk1 hk2)⟩ + ⟨fun g => w₂ (g * k), hMle (hRm w₂ hw₂ k hk1 hk2)⟩ := rfl
        have hc : toL2 ω 1 2 Φ₀ ⟨w₁ + w₂, hMle ((modl u).add_mem hw₁ hw₂)⟩ ∈ cuspidalSubspace ω 1 2 Φ₀ := by
          rw [h12, map_add]; exact (cuspidalSubspace ω 1 2 Φ₀).add_mem hc₁ hc₂
        refine ⟨hc, ?_⟩
        have hsum : (⟨toL2 ω 1 2 Φ₀ ⟨w₁ + w₂, hMle ((modl u).add_mem hw₁ hw₂)⟩, hc⟩ : ↥(cuspidalSubspace ω 1 2 Φ₀)) =
            ⟨toL2 ω 1 2 Φ₀ ⟨w₁, hMle hw₁⟩, hc₁⟩ + ⟨toL2 ω 1 2 Φ₀ ⟨w₂, hMle hw₂⟩, hc₂⟩ := by
          apply Subtype.ext
          show toL2 ω 1 2 Φ₀ ⟨w₁ + w₂, hMle ((modl u).add_mem hw₁ hw₂)⟩ = _
          rw [h12, map_add]; rfl
        rw [hsum, map_add, Submodule.coe_add, e₁, e₂, h12', map_add]
      · rintro z w hw ⟨hc, e⟩
        have hz : (⟨z • w, hMle ((modl u).smul_mem z hw)⟩ : ↥(automorphicSubmodule ω 1 2 Φ₀)) = z • ⟨w, hMle hw⟩ := rfl
        have hz' : (⟨(fun g => (z • w) (g * k)), hMle (hRm _ ((modl u).smul_mem z hw) k hk1 hk2)⟩ :
            ↥(automorphicSubmodule ω 1 2 Φ₀)) = z • ⟨fun g => w (g * k), hMle (hRm w hw k hk1 hk2)⟩ := rfl
        have hc' : toL2 ω 1 2 Φ₀ ⟨z • w, hMle ((modl u).smul_mem z hw)⟩ ∈ cuspidalSubspace ω 1 2 Φ₀ := by
          rw [hz, map_smul]; exact (cuspidalSubspace ω 1 2 Φ₀).smul_mem z hc
        refine ⟨hc', ?_⟩
        have hsm : (⟨toL2 ω 1 2 Φ₀ ⟨z • w, hMle ((modl u).smul_mem z hw)⟩, hc'⟩ : ↥(cuspidalSubspace ω 1 2 Φ₀)) =
            z • ⟨toL2 ω 1 2 Φ₀ ⟨w, hMle hw⟩, hc⟩ := by
          apply Subtype.ext
          show toL2 ω 1 2 Φ₀ ⟨z • w, hMle ((modl u).smul_mem z hw)⟩ = _
          rw [hz, map_smul]; rfl
        rw [hsm, map_smul, Submodule.coe_smul, e, hz', map_smul]
    obtain ⟨hc, e⟩ := key w hw
    obtain ⟨hc', e'⟩ := key w' hw'
    show ∫ g, (fun g => w (g * k)) g * (starRingEnd ℂ) ((fun g => w' (g * k)) g) ∂(domainMeasure 1 2 Φ₀) =
      ∫ g, w g * (starRingEnd ℂ) (w' g) ∂(domainMeasure 1 2 Φ₀)
    rw [hB _ (hRm w hw k hk1 hk2) _ (hRm w' hw' k hk1 hk2), hB w hw w' hw', ← e, ← e']
    exact (LinearMap.norm_map_iff_inner_map_map (U k)).1 (hnorm k) ⟨_, hc'⟩ ⟨_, hc⟩
