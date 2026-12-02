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
import P2M.Util
namespace P2MW.S_LanglandsTunnell_CubicInduction_smoothingModule_regularity_and_growth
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

namespace MemReg48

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

theorem archDeriv_zero (i j : Fin 3) : WhittakerBlock.archDeriv i j (0 : AdelicGL 3 (𝓞 ℚ) ℚ → ℂ) = 0 := by
  funext g
  simp [WhittakerBlock.archDeriv]

theorem exists_kernel_foldr_smoothingOperator (u : AdelicGL 3 (𝓞 ℚ) ℚ → ℂ) (hUli : LocallyIntegrable u (NumberField.AdelicHaar.adelicGLHaar (Fin 3) (𝓞 ℚ) ℚ))
    (φ : AdelicGL 3 (𝓞 ℚ) ℚ → ℂ) (hφ : IsSmoothingKernel φ) (wd : List (Fin 3 × Fin 3)) :
    ∃ ψ : AdelicGL 3 (𝓞 ℚ) ℚ → ℂ, IsSmoothingKernel ψ ∧ List.foldr (fun ij ψ => WhittakerBlock.archDeriv ij.1 ij.2 ψ) (smoothingOperator φ u) wd = smoothingOperator ψ u := by
  induction wd with
  | nil => exact ⟨φ, hφ, rfl⟩
  | cons ij wd ih =>
    obtain ⟨ψ, hψ, heq⟩ := ih
    obtain ⟨hK, hE⟩ := LanglandsTunnell.CubicInduction.SlabL2.archDeriv_smoothingOperator ψ u hψ hUli ij.1 ij.2
    refine ⟨_, hK, ?_⟩
    simp only [List.foldr_cons, heq, hE]

theorem isArchSmooth3_foldr {w : AdelicGL 3 (𝓞 ℚ) ℚ → ℂ} (hw : WhittakerBlock.IsArchSmooth3 w) (wd : List (Fin 3 × Fin 3)) :
    WhittakerBlock.IsArchSmooth3 (List.foldr (fun ij ψ => WhittakerBlock.archDeriv ij.1 ij.2 ψ) w wd) := by
  induction wd with
  | nil => exact hw
  | cons ij wd ih => simpa only [List.foldr_cons] using WhittakerBlock.isArchSmooth3_archDeriv ih ij.1 ij.2

theorem foldr_add {w₁ w₂ : AdelicGL 3 (𝓞 ℚ) ℚ → ℂ} (h₁ : WhittakerBlock.IsArchSmooth3 w₁) (h₂ : WhittakerBlock.IsArchSmooth3 w₂)
    (wd : List (Fin 3 × Fin 3)) :
    List.foldr (fun ij ψ => WhittakerBlock.archDeriv ij.1 ij.2 ψ) (w₁ + w₂) wd = List.foldr (fun ij ψ => WhittakerBlock.archDeriv ij.1 ij.2 ψ) w₁ wd + List.foldr (fun ij ψ => WhittakerBlock.archDeriv ij.1 ij.2 ψ) w₂ wd := by
  induction wd with
  | nil => rfl
  | cons ij wd ih =>
    simp only [List.foldr_cons, ih]
    exact archDeriv_add_of_isArchSmooth3 (isArchSmooth3_foldr h₁ wd) (isArchSmooth3_foldr h₂ wd) ij.1 ij.2

theorem foldr_smul {w : AdelicGL 3 (𝓞 ℚ) ℚ → ℂ} (h : WhittakerBlock.IsArchSmooth3 w) (z : ℂ) (wd : List (Fin 3 × Fin 3)) :
    List.foldr (fun ij ψ => WhittakerBlock.archDeriv ij.1 ij.2 ψ) (z • w) wd = z • List.foldr (fun ij ψ => WhittakerBlock.archDeriv ij.1 ij.2 ψ) w wd := by
  induction wd with
  | nil => rfl
  | cons ij wd ih =>
    simp only [List.foldr_cons, ih]
    exact archDeriv_smul_of_isArchSmooth3 (isArchSmooth3_foldr h wd) z ij.1 ij.2

theorem foldr_zero (wd : List (Fin 3 × Fin 3)) : List.foldr (fun ij ψ => WhittakerBlock.archDeriv ij.1 ij.2 ψ) (0 : AdelicGL 3 (𝓞 ℚ) ℚ → ℂ) wd = 0 := by
  induction wd with
  | nil => rfl
  | cons ij wd ih => simp only [List.foldr_cons, ih, archDeriv_zero]

def WordsCont (w : AdelicGL 3 (𝓞 ℚ) ℚ → ℂ) : Prop := ∀ wd : List (Fin 3 × Fin 3), Continuous (List.foldr (fun ij ψ => WhittakerBlock.archDeriv ij.1 ij.2 ψ) w wd)

def WordsBdd (N : ℕ) (w : AdelicGL 3 (𝓞 ℚ) ℚ → ℂ) : Prop :=
  ∀ wd : List (Fin 3 × Fin 3), ∃ C : ℝ, ∀ g : AdelicGL 3 (𝓞 ℚ) ℚ, ‖List.foldr (fun ij ψ => WhittakerBlock.archDeriv ij.1 ij.2 ψ) w wd g‖ ≤ C * gauge3 ℚ g ^ N

end MemReg48
p2m_reactivate "P2MW.S_LanglandsTunnell_CubicInduction_smoothingModule_regularity_and_growth.MemReg48"

end
p2m_reactivate "P2MW.S_LanglandsTunnell_CubicInduction_smoothingModule_regularity_and_growth.MemReg48"

attribute [local instance] NumberField.AdelicHaar.glBorel

open MemReg48 in
open scoped Classical in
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
    (i₀ : Fin m) (hD : (e i₀).re = 1 / 2) :
    (∀ w ∈ Submodule.span ℂ ((fun φ => smoothingOperator φ u) '' {φ : AdelicGL 3 (𝓞 ℚ) ℚ → ℂ | IsSmoothingKernel φ ∧
        ∃ S : Finset (AdelicGL 3 (𝓞 ℚ) ℚ → ℂ), ∀ k : AdelicGL 3 (𝓞 ℚ) ℚ,
          (∀ p : HeightOneSpectrum (𝓞 ℚ), componentAt3 (𝓞 ℚ) ℚ p k = 1) → archComponent3 (𝓞 ℚ) ℚ k ∈ orth3 →
            (fun g => φ (k⁻¹ * g)) ∈ Submodule.span ℂ (S : Set (AdelicGL 3 (𝓞 ℚ) ℚ → ℂ))}), WhittakerBlock.IsArchSmooth3 w ∧
        WhittakerBlock.IsArchSmooth3
          (whittaker3 (productionPinsOf ℚ ∅ (fun _ => ⊥) (fun _ => 1) (AdelicBox.adelicBox ℚ))
            NumberField.StandardAddChar.psiQ w) ∧
        (∀ wd : List (Fin 3 × Fin 3),
          Continuous (List.foldr (fun ij ψ => WhittakerBlock.archDeriv ij.1 ij.2 ψ) w wd)) ∧
        ∀ (γ : GL (Fin 3) ℚ) (g : AdelicGL 3 (𝓞 ℚ) ℚ), w (globalPointsGL 3 (𝓞 ℚ) ℚ γ * g) = w g) ∧
    (∀ v ∈ Submodule.span ℂ ((fun φ => smoothingOperator φ u) '' {φ : AdelicGL 3 (𝓞 ℚ) ℚ → ℂ | IsSmoothingKernel φ ∧
        ∃ S : Finset (AdelicGL 3 (𝓞 ℚ) ℚ → ℂ), ∀ k : AdelicGL 3 (𝓞 ℚ) ℚ,
          (∀ p : HeightOneSpectrum (𝓞 ℚ), componentAt3 (𝓞 ℚ) ℚ p k = 1) → archComponent3 (𝓞 ℚ) ℚ k ∈ orth3 →
            (fun g => φ (k⁻¹ * g)) ∈ Submodule.span ℂ (S : Set (AdelicGL 3 (𝓞 ℚ) ℚ → ℂ))}), ∃ N : ℕ, ∀ w : List (Fin 3 × Fin 3), ∃ C : ℝ, ∀ g : AdelicGL 3 (𝓞 ℚ) ℚ,
        ‖List.foldr (fun ij φ => WhittakerBlock.archDeriv ij.1 ij.2 φ) v w g‖ ≤ C * gauge3 ℚ g ^ N) := by
  classical
  haveI := NumberField.AdelicHaar.isHaarMeasure_adelicGLHaar (Fin 3) (𝓞 ℚ) ℚ
  haveI : IsLocallyFiniteMeasure (NumberField.AdelicHaar.adelicGLHaar (Fin 3) (𝓞 ℚ) ℚ) := isLocallyFiniteMeasure_of_isFiniteMeasureOnCompacts
  obtain ⟨hUc, hUaut, hUcen, hUmg, hUP21, hUP12, hUsa, hUcw⟩ :=
    LanglandsTunnell.CubicInduction.seed_package_of_mem_span_archDeriv_translate ω hω f hc haut hcen hmg hP21 hP12 hsa hKf n c t
      ht hz u hu m J e he a hcont τ hτ hexp i₀ hD
  have hUli : LocallyIntegrable u (NumberField.AdelicHaar.adelicGLHaar (Fin 3) (𝓞 ℚ) ℚ) := hUc.locallyIntegrable
  obtain ⟨Cu, Nu, hUbd⟩ := hUmg
  have hUbd' : ∃ C : ℝ, ∀ g : AdelicGL 3 (𝓞 ℚ) ℚ, ‖u g‖ ≤ C * gauge3 ℚ g ^ Nu := ⟨Cu, fun g => hUbd g (Set.mem_univ g)⟩

  have key : ∀ w ∈ modl u,
      WhittakerBlock.IsArchSmooth3 w ∧
      WordsCont w ∧
      (∀ (γ : GL (Fin 3) ℚ) (g : AdelicGL 3 (𝓞 ℚ) ℚ), w (globalPointsGL 3 (𝓞 ℚ) ℚ γ * g) = w g) ∧
      WordsBdd Nu w := by
    intro w hw
    refine Submodule.span_induction (p := fun w _ =>
      WhittakerBlock.IsArchSmooth3 w ∧
      WordsCont w ∧
      (∀ (γ : GL (Fin 3) ℚ) (g : AdelicGL 3 (𝓞 ℚ) ℚ), w (globalPointsGL 3 (𝓞 ℚ) ℚ γ * g) = w g) ∧
      WordsBdd Nu w) ?_ ?_ ?_ ?_ hw
    · rintro _ ⟨φ, hφ, rfl⟩
      refine ⟨(LanglandsTunnell.CubicInduction.SlabL2.continuous_and_isArchSmooth3_smoothingOperator φ u hφ.1 hUli).2,
        fun wd => ?_, fun γ g => ?_, fun wd => ?_⟩
      · obtain ⟨ψ, hψ, heq⟩ := exists_kernel_foldr_smoothingOperator u hUli φ hφ.1 wd
        rw [heq]
        exact (LanglandsTunnell.CubicInduction.SlabL2.continuous_and_isArchSmooth3_smoothingOperator ψ u hψ hUli).1
      · show smoothingOperator φ u (globalPointsGL 3 (𝓞 ℚ) ℚ γ * g) = smoothingOperator φ u g
        rw [smoothingOperator_apply, smoothingOperator_apply]
        congr 1
        funext h
        rw [mul_assoc, hUaut γ (g * h)]
      · obtain ⟨ψ, hψ, heq⟩ := exists_kernel_foldr_smoothingOperator u hUli φ hφ.1 wd
        rw [heq]
        exact LanglandsTunnell.CubicInduction.gauge3_mul_le_of_isCompact_and_norm_smoothingOperator_le_gauge3_pow.2 Nu u ψ
          hUbd' hψ
    · refine ⟨WhittakerBlock.smoothFunctions3.zero_mem, fun wd => ?_, fun γ g => rfl, fun wd => ⟨0, fun g => ?_⟩⟩
      · rw [foldr_zero]; exact continuous_const
      · rw [foldr_zero]; simp
    · rintro w₁ w₂ - - ⟨hs₁, hc₁, ha₁, hg₁⟩ ⟨hs₂, hc₂, ha₂, hg₂⟩
      refine ⟨WhittakerBlock.smoothFunctions3.add_mem hs₁ hs₂, fun wd => ?_, fun γ g => ?_, fun wd => ?_⟩
      · rw [foldr_add hs₁ hs₂]; exact (hc₁ wd).add (hc₂ wd)
      · simp only [Pi.add_apply, ha₁, ha₂]
      · obtain ⟨C₁, hC₁⟩ := hg₁ wd
        obtain ⟨C₂, hC₂⟩ := hg₂ wd
        refine ⟨C₁ + C₂, fun g => ?_⟩
        rw [foldr_add hs₁ hs₂, Pi.add_apply, add_mul]
        exact (norm_add_le _ _).trans (add_le_add (hC₁ g) (hC₂ g))
    · rintro z w - ⟨hs, hcw, ha, hg⟩
      refine ⟨WhittakerBlock.smoothFunctions3.smul_mem z hs, fun wd => ?_, fun γ g => ?_, fun wd => ?_⟩
      · rw [foldr_smul hs]; exact (hcw wd).const_smul z
      · simp only [Pi.smul_apply, ha]
      · obtain ⟨C, hC⟩ := hg wd
        refine ⟨‖z‖ * C, fun g => ?_⟩
        rw [foldr_smul hs, Pi.smul_apply, norm_smul, mul_assoc]
        exact mul_le_mul_of_nonneg_left (hC g) (norm_nonneg _)
  refine ⟨fun w hw => ?_, fun w hw => ⟨Nu, (key w hw).2.2.2⟩⟩
  obtain ⟨hs, hcw, ha, -⟩ := key w hw
  exact ⟨hs, (LanglandsTunnell.CubicInduction.whittaker3_iterate_archDeriv_eq_iterate_archDeriv_whittaker3 w hs hcw).2, hcw, ha⟩
