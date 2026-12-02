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
import Theorems.Thm_LanglandsTunnell_CubicInduction_smoothingModule_regularity_and_growth
import Definitions.Def_LanglandsTunnell_CubicInduction_ArchSmoothSpace3

import Theorems.Thm_LanglandsTunnell_CubicInduction_SlabL2_leftOrthFinite_archDerivKernel
import Theorems.Thm_LanglandsTunnell_CubicInduction_SlabL2_continuous_and_hasCompactSupport_of_isSmoothingKernel
import P2M.Util
namespace P2MW.S_LanglandsTunnell_CubicInduction_smoothingModule_orthFinite_and_archDeriv_mem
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

namespace MemStab48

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

def archHom : AdeleRing (𝓞 ℚ) ℚ →+* ℝ :=
  realCoordinate.comp (RingHom.fst (InfiniteAdeleRing ℚ) (FiniteAdeleRing (𝓞 ℚ) ℚ) : AdeleRing (𝓞 ℚ) ℚ →+* InfiniteAdeleRing ℚ)

theorem archEntries_eq (g : AdelicGL 3 (𝓞 ℚ) ℚ) (i j : Fin 3) :
    archEntries g i j = archHom ((g : Matrix (Fin 3) (Fin 3) (AdeleRing (𝓞 ℚ) ℚ)) i j) := rfl

theorem archEntries_mul (x y : AdelicGL 3 (𝓞 ℚ) ℚ) :
    Matrix.of (archEntries (x * y)) = Matrix.of (archEntries x) * Matrix.of (archEntries y) := by
  ext i j
  simp only [Matrix.of_apply, Matrix.mul_apply, archEntries_eq, Units.val_mul, map_sum, map_mul]

theorem archEntries_one : Matrix.of (archEntries (1 : AdelicGL 3 (𝓞 ℚ) ℚ)) = 1 := by
  ext i j
  simp only [Matrix.of_apply, archEntries_eq, Units.val_one, Matrix.one_apply]
  split_ifs with h
  · exact map_one _
  · exact map_zero _

theorem det_archEntries_ne_zero (x : AdelicGL 3 (𝓞 ℚ) ℚ) : (Matrix.of (archEntries x)).det ≠ 0 := by
  have h : Matrix.of (archEntries x) * Matrix.of (archEntries x⁻¹) = 1 := by
    rw [← archEntries_mul, mul_inv_cancel, archEntries_one]
  intro h0
  have := congrArg Matrix.det h
  rw [Matrix.det_mul, h0, zero_mul, Matrix.det_one] at this
  exact zero_ne_one this

def mulLeftEquiv (P : Matrix (Fin 3) (Fin 3) ℝ) (hP : P.det ≠ 0) : (Fin 3 → Fin 3 → ℝ) ≃L[ℝ] (Fin 3 → Fin 3 → ℝ) :=
  LinearEquiv.toContinuousLinearEquiv
    { toFun := fun M a b => (P * Matrix.of M) a b
      map_add' := fun M N => by
        funext a b
        show (P * (Matrix.of M + Matrix.of N)) a b = (P * Matrix.of M) a b + (P * Matrix.of N) a b
        rw [Matrix.mul_add]; rfl
      map_smul' := fun c M => by
        funext a b
        show (P * (c • Matrix.of M)) a b = c * (P * Matrix.of M) a b
        rw [Matrix.mul_smul, Matrix.smul_apply, smul_eq_mul]
      invFun := fun M a b => (P⁻¹ * Matrix.of M) a b
      left_inv := fun M => by
        funext a b
        have : (P⁻¹ * (P * Matrix.of M)) = Matrix.of M := by
          rw [← Matrix.mul_assoc, Matrix.nonsing_inv_mul _ (isUnit_iff_ne_zero.mpr hP), Matrix.one_mul]
        exact congrFun (congrFun this a) b
      right_inv := fun M => by
        funext a b
        have : (P * (P⁻¹ * Matrix.of M)) = Matrix.of M := by
          rw [← Matrix.mul_assoc, Matrix.mul_nonsing_inv _ (isUnit_iff_ne_zero.mpr hP), Matrix.one_mul]
        exact congrFun (congrFun this a) b }

theorem mulLeftEquiv_apply (P : Matrix (Fin 3) (Fin 3) ℝ) (hP : P.det ≠ 0) (M : Fin 3 → Fin 3 → ℝ) :
    Matrix.of (mulLeftEquiv P hP M) = P * Matrix.of M := by
  ext a b; rfl

theorem isSmoothingKernel_comp_mul_left (φ : AdelicGL 3 (𝓞 ℚ) ℚ → ℂ) (hφ : IsSmoothingKernel φ) (k : AdelicGL 3 (𝓞 ℚ) ℚ)
    (hk : ∀ p : HeightOneSpectrum (𝓞 ℚ), componentAt3 (𝓞 ℚ) ℚ p k = 1) :
    IsSmoothingKernel (fun g => φ (k⁻¹ * g)) := by
  obtain ⟨α, K', ⟨hαs, hαc, hαt⟩, hK', hcof, hφ⟩ := hφ
  set P : Matrix (Fin 3) (Fin 3) ℝ := Matrix.of (archEntries k⁻¹) with hP
  have hPdet : P.det ≠ 0 := det_archEntries_ne_zero k⁻¹
  let L := mulLeftEquiv P hPdet
  have hL : ∀ g : AdelicGL 3 (𝓞 ℚ) ℚ, archEntries (k⁻¹ * g) = L (archEntries g) := by
    intro g
    have h1 := archEntries_mul k⁻¹ g
    have h2 := mulLeftEquiv_apply P hPdet (archEntries g)
    have : Matrix.of (archEntries (k⁻¹ * g)) = Matrix.of (L (archEntries g)) := by rw [h1, h2]
    exact Matrix.of.injective this
  refine ⟨α ∘ L, K', ⟨hαs.comp L.contDiff, ?_, ?_⟩, hK', hcof, fun g => ?_⟩
  · exact hαc.comp_homeomorph L.toHomeomorph
  · intro M hM
    have hsub : tsupport (α ∘ L) ⊆ L ⁻¹' tsupport α := by
      rw [tsupport, tsupport, Function.support_comp_eq_preimage]
      exact closure_minimal (Set.preimage_mono subset_closure) (isClosed_closure.preimage L.continuous)
    have hdet : (Matrix.of (L M)).det ≠ 0 := hαt (hsub hM)
    rw [mulLeftEquiv_apply, Matrix.det_mul] at hdet
    exact fun h0 => hdet (by rw [show (Matrix.of M).det = 0 from h0, mul_zero])
  · show φ (k⁻¹ * g) = _
    rw [hφ (k⁻¹ * g)]
    have hind : (k⁻¹ * g ∈ {x : AdelicGL 3 (𝓞 ℚ) ℚ | ∀ p, componentAt3 (𝓞 ℚ) ℚ p x ∈ K' p}) ↔
        (g ∈ {x : AdelicGL 3 (𝓞 ℚ) ℚ | ∀ p, componentAt3 (𝓞 ℚ) ℚ p x ∈ K' p}) := by
      simp only [Set.mem_setOf_eq, map_mul, map_inv, hk, inv_one, one_mul]
    simp only [Function.comp_apply, hL g]
    congr 1
    by_cases hg : g ∈ {x : AdelicGL 3 (𝓞 ℚ) ℚ | ∀ p, componentAt3 (𝓞 ℚ) ℚ p x ∈ K' p}
    · rw [Set.indicator_of_mem hg, Set.indicator_of_mem (hind.mpr hg)]
    · rw [Set.indicator_of_notMem hg, Set.indicator_of_notMem (mt hind.mp hg)]

theorem smoothingOperator_mul_right (φ u : AdelicGL 3 (𝓞 ℚ) ℚ → ℂ) (k x : AdelicGL 3 (𝓞 ℚ) ℚ) :
    smoothingOperator φ u (x * k) = smoothingOperator (fun g => φ (k⁻¹ * g)) u x := by
  haveI := NumberField.AdelicHaar.isHaarMeasure_adelicGLHaar (Fin 3) (𝓞 ℚ) ℚ
  rw [smoothingOperator_apply, smoothingOperator_apply]
  rw [← integral_mul_left_eq_self (fun g => φ (k⁻¹ * g) * u (x * g)) k]
  simp only [inv_mul_cancel_left, mul_assoc]

theorem smoothingOperator_finset_sum_smul {ι : Type*} (T : Finset ι) (c : ι → ℂ) (t : ι → AdelicGL 3 (𝓞 ℚ) ℚ → ℂ)
    (ht : ∀ i ∈ T, Continuous (t i) ∧ HasCompactSupport (t i)) (u : AdelicGL 3 (𝓞 ℚ) ℚ → ℂ) (hu : Continuous u) :
    smoothingOperator (fun g => ∑ i ∈ T, c i * t i g) u = fun x => ∑ i ∈ T, c i * smoothingOperator (t i) u x := by
  haveI := NumberField.AdelicHaar.isHaarMeasure_adelicGLHaar (Fin 3) (𝓞 ℚ) ℚ
  funext x
  rw [smoothingOperator_apply]
  have hint : ∀ i ∈ T, Integrable (fun g => c i * (t i g * u (x * g))) (NumberField.AdelicHaar.adelicGLHaar (Fin 3) (𝓞 ℚ) ℚ) := by
    intro i hi
    refine Integrable.const_mul ?_ (c i)
    refine Continuous.integrable_of_hasCompactSupport ((ht i hi).1.mul (hu.comp (continuous_const.mul continuous_id))) ?_
    exact (ht i hi).2.mul_right
  simp_rw [Finset.sum_mul, mul_assoc]
  rw [integral_finset_sum _ (fun i hi => hint i hi)]
  refine Finset.sum_congr rfl fun i _ => ?_
  rw [integral_const_mul, smoothingOperator_apply]

end MemStab48
p2m_reactivate "P2MW.S_LanglandsTunnell_CubicInduction_smoothingModule_orthFinite_and_archDeriv_mem.MemStab48"

end
p2m_reactivate "P2MW.S_LanglandsTunnell_CubicInduction_smoothingModule_orthFinite_and_archDeriv_mem.MemStab48"

attribute [local instance] NumberField.AdelicHaar.glBorel

open MemStab48 in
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
            (fun g => φ (k⁻¹ * g)) ∈ Submodule.span ℂ (S : Set (AdelicGL 3 (𝓞 ℚ) ℚ → ℂ))}), ∃ s : Finset (AdelicGL 3 (𝓞 ℚ) ℚ → ℂ), ∀ k : AdelicGL 3 (𝓞 ℚ) ℚ,
        (∀ p : HeightOneSpectrum (𝓞 ℚ), componentAt3 (𝓞 ℚ) ℚ p k = 1) → archComponent3 (𝓞 ℚ) ℚ k ∈ orth3 →
          (fun g => w (g * k)) ∈ Submodule.span ℂ (s : Set (AdelicGL 3 (𝓞 ℚ) ℚ → ℂ))) ∧
    (∀ w ∈ Submodule.span ℂ ((fun φ => smoothingOperator φ u) '' {φ : AdelicGL 3 (𝓞 ℚ) ℚ → ℂ | IsSmoothingKernel φ ∧
        ∃ S : Finset (AdelicGL 3 (𝓞 ℚ) ℚ → ℂ), ∀ k : AdelicGL 3 (𝓞 ℚ) ℚ,
          (∀ p : HeightOneSpectrum (𝓞 ℚ), componentAt3 (𝓞 ℚ) ℚ p k = 1) → archComponent3 (𝓞 ℚ) ℚ k ∈ orth3 →
            (fun g => φ (k⁻¹ * g)) ∈ Submodule.span ℂ (S : Set (AdelicGL 3 (𝓞 ℚ) ℚ → ℂ))}), ∀ i j : Fin 3, WhittakerBlock.archDeriv i j w ∈ Submodule.span ℂ ((fun φ => smoothingOperator φ u) '' {φ : AdelicGL 3 (𝓞 ℚ) ℚ → ℂ | IsSmoothingKernel φ ∧
        ∃ S : Finset (AdelicGL 3 (𝓞 ℚ) ℚ → ℂ), ∀ k : AdelicGL 3 (𝓞 ℚ) ℚ,
          (∀ p : HeightOneSpectrum (𝓞 ℚ), componentAt3 (𝓞 ℚ) ℚ p k = 1) → archComponent3 (𝓞 ℚ) ℚ k ∈ orth3 →
            (fun g => φ (k⁻¹ * g)) ∈ Submodule.span ℂ (S : Set (AdelicGL 3 (𝓞 ℚ) ℚ → ℂ))})) := by
  classical
  haveI := NumberField.AdelicHaar.isHaarMeasure_adelicGLHaar (Fin 3) (𝓞 ℚ) ℚ
  haveI : IsLocallyFiniteMeasure (NumberField.AdelicHaar.adelicGLHaar (Fin 3) (𝓞 ℚ) ℚ) := isLocallyFiniteMeasure_of_isFiniteMeasureOnCompacts
  obtain ⟨hUc, hUaut, hUcen, hUmg, hUP21, hUP12, hUsa, hUcw⟩ :=
    LanglandsTunnell.CubicInduction.seed_package_of_mem_span_archDeriv_translate ω hω f hc haut hcen hmg hP21 hP12 hsa hKf n c t
      ht hz u hu m J e he a hcont τ hτ hexp i₀ hD
  have hUli : LocallyIntegrable u (NumberField.AdelicHaar.adelicGLHaar (Fin 3) (𝓞 ℚ) ℚ) := hUc.locallyIntegrable
  refine ⟨?C3, ?C5⟩
  case C5 =>
    intro w hw
    have key : WhittakerBlock.IsArchSmooth3 w ∧ ∀ i j : Fin 3, WhittakerBlock.archDeriv i j w ∈ modl u := by
      refine Submodule.span_induction
        (p := fun w _ => WhittakerBlock.IsArchSmooth3 w ∧ ∀ i j : Fin 3, WhittakerBlock.archDeriv i j w ∈ modl u)
        ?_ ?_ ?_ ?_ hw
      · rintro _ ⟨φ, hφ, rfl⟩
        refine ⟨(LanglandsTunnell.CubicInduction.SlabL2.continuous_and_isArchSmooth3_smoothingOperator φ u hφ.1 hUli).2,
          fun i j => ?_⟩
        obtain ⟨hXK, hXeq⟩ := LanglandsTunnell.CubicInduction.SlabL2.archDeriv_smoothingOperator φ u hφ.1 hUli i j
        rw [hXeq]
        exact Submodule.subset_span ⟨_, ⟨hXK,
          LanglandsTunnell.CubicInduction.SlabL2.leftOrthFinite_archDerivKernel φ hφ.1 hφ.2 i j⟩, rfl⟩
      · exact ⟨WhittakerBlock.smoothFunctions3.zero_mem, fun i j => by rw [archDeriv_zero]; exact (modl u).zero_mem⟩
      · rintro w₁ w₂ - - ⟨hs₁, hm₁⟩ ⟨hs₂, hm₂⟩
        exact ⟨WhittakerBlock.smoothFunctions3.add_mem hs₁ hs₂, fun i j => by
          rw [archDeriv_add_of_isArchSmooth3 hs₁ hs₂]; exact (modl u).add_mem (hm₁ i j) (hm₂ i j)⟩
      · rintro z w - ⟨hs, hm⟩
        exact ⟨WhittakerBlock.smoothFunctions3.smul_mem z hs, fun i j => by
          rw [archDeriv_smul_of_isArchSmooth3 hs]; exact (modl u).smul_mem z (hm i j)⟩
    exact key.2
  case C3 =>
    intro w hw
    refine Submodule.span_induction (p := fun w _ => ∃ s : Finset (AdelicGL 3 (𝓞 ℚ) ℚ → ℂ), ∀ k : AdelicGL 3 (𝓞 ℚ) ℚ,
        (∀ p : HeightOneSpectrum (𝓞 ℚ), componentAt3 (𝓞 ℚ) ℚ p k = 1) → archComponent3 (𝓞 ℚ) ℚ k ∈ orth3 →
          (fun g => w (g * k)) ∈ Submodule.span ℂ (s : Set (AdelicGL 3 (𝓞 ℚ) ℚ → ℂ))) ?_ ?_ ?_ ?_ hw
    · rintro _ ⟨φ, ⟨hφK, S, hS⟩, rfl⟩

      let V : Submodule ℂ (AdelicGL 3 (𝓞 ℚ) ℚ → ℂ) := Submodule.span ℂ {ψ | ∃ k : AdelicGL 3 (𝓞 ℚ) ℚ,
        (∀ p : HeightOneSpectrum (𝓞 ℚ), componentAt3 (𝓞 ℚ) ℚ p k = 1) ∧ archComponent3 (𝓞 ℚ) ℚ k ∈ orth3 ∧
          ψ = fun g => φ (k⁻¹ * g)}
      have hVle : V ≤ Submodule.span ℂ (S : Set (AdelicGL 3 (𝓞 ℚ) ℚ → ℂ)) :=
        Submodule.span_le.mpr (by rintro ψ ⟨k, hk1, hk2, rfl⟩; exact hS k hk1 hk2)
      haveI : FiniteDimensional ℂ V := Submodule.finiteDimensional_of_le hVle
      obtain ⟨T, hT⟩ := (Submodule.fg_iff_finiteDimensional V).mpr inferInstance

      have hVprop : ∀ ψ ∈ V, Continuous ψ ∧ HasCompactSupport ψ := by
        intro ψ hψ
        refine Submodule.span_induction (p := fun ψ _ => Continuous ψ ∧ HasCompactSupport ψ) ?_ ?_ ?_ ?_ hψ
        · rintro _ ⟨k, hk1, -, rfl⟩
          exact LanglandsTunnell.CubicInduction.SlabL2.continuous_and_hasCompactSupport_of_isSmoothingKernel _
            (isSmoothingKernel_comp_mul_left φ hφK k hk1)
        · exact ⟨continuous_const, HasCompactSupport.zero⟩
        · rintro ψ₁ ψ₂ - - ⟨h₁, h₁'⟩ ⟨h₂, h₂'⟩
          exact ⟨h₁.add h₂, h₁'.add h₂'⟩
        · rintro z ψ - ⟨h, h'⟩
          exact ⟨h.const_smul z, h'.smul_left⟩
      have hTV : ∀ t ∈ T, t ∈ V := fun t ht => hT ▸ Submodule.subset_span ht
      refine ⟨T.image (fun t => smoothingOperator t u), fun k hk1 hk2 => ?_⟩
      have hmem : (fun g => φ (k⁻¹ * g)) ∈ Submodule.span ℂ (T : Set (AdelicGL 3 (𝓞 ℚ) ℚ → ℂ)) := by
        rw [hT]; exact Submodule.subset_span ⟨k, hk1, hk2, rfl⟩
      obtain ⟨c, -, hc⟩ := Submodule.mem_span_finset.1 hmem
      have heq : (fun g => smoothingOperator φ u (g * k)) = smoothingOperator (fun g => φ (k⁻¹ * g)) u := by
        funext x; exact smoothingOperator_mul_right φ u k x
      have hsum : (fun g => φ (k⁻¹ * g)) = fun g => ∑ t ∈ T, c t * t g := by
        rw [← hc]; funext g; simp [Finset.sum_apply]
      rw [heq, hsum, smoothingOperator_finset_sum_smul T c (fun t => t) (fun t ht => hVprop t (hTV t ht)) u hUc]
      have hfun : (fun x => ∑ t ∈ T, c t * smoothingOperator t u x) = ∑ t ∈ T, c t • smoothingOperator t u := by
        funext x; simp [Finset.sum_apply]
      rw [hfun]
      refine Submodule.sum_mem _ fun t ht => Submodule.smul_mem _ _ (Submodule.subset_span ?_)
      exact Finset.mem_coe.mpr (Finset.mem_image_of_mem _ ht)
    · refine ⟨∅, fun k _ _ => ?_⟩
      have e0 : (fun g : AdelicGL 3 (𝓞 ℚ) ℚ => (0 : AdelicGL 3 (𝓞 ℚ) ℚ → ℂ) (g * k)) = 0 := rfl
      rw [e0]
      exact Submodule.zero_mem _
    · rintro w₁ w₂ - - ⟨s₁, h₁⟩ ⟨s₂, h₂⟩
      refine ⟨s₁ ∪ s₂, fun k hk1 hk2 => ?_⟩
      have e1 : (fun g => (w₁ + w₂) (g * k)) = (fun g => w₁ (g * k)) + (fun g => w₂ (g * k)) := rfl
      rw [e1]
      refine Submodule.add_mem _ ?_ ?_
      · exact Submodule.span_mono (by simp) (h₁ k hk1 hk2)
      · exact Submodule.span_mono (by simp) (h₂ k hk1 hk2)
    · rintro z w - ⟨s, h⟩
      refine ⟨s, fun k hk1 hk2 => ?_⟩
      have e1 : (fun g => (z • w) (g * k)) = z • (fun g => w (g * k)) := rfl
      rw [e1]
      exact Submodule.smul_mem _ z (h k hk1 hk2)
