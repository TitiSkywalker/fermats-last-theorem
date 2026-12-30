module
public import Definitions.Def_LanglandsTunnell_RS22GlobalIntegral
public import Definitions.Def_AutomorphicForm_RationalCentreUnipotentQuotient
public import Mathlib.MeasureTheory.Group.FundamentalDomain
public import Theorems.Thm_HaarQuotient_lintegral_density_mul_eq_one
public import Theorems.Thm_AutomorphicForm_isHaarMeasure_rationalCentreUnipotentHaar_and_isMulRightInvariant
public import Theorems.Thm_AutomorphicForm_isClosed_rationalCentreUnipotent
public import Theorems.Thm_AutomorphicForm_isHaarMeasure_and_isMulRightInvariant_unipotentHaar
public import Theorems.Thm_AutomorphicForm_isClosed_adelicUnipotent
public import Theorems.Thm_NumberField_TateGlobal_measurableSet_setOf_ideleNorm_det_mem_Icc
public import P2M.Sol.S_NumberField_AdeleRing_secondCountableTopology
public import P2M.Sol.S_NumberField_AdeleRing_secondCountableTopology_generalLinearGroup_finTwo
public import Theorems.Thm_NumberField_AdeleRing_distribHaarChar_algebraMap
public import Theorems.Thm_NumberField_TateGlobal_exists_pos_forall_measure_inter_setOf_ideleNorm_mem_Icc_eq_ofReal_mul_log
public import Theorems.Thm_NumberField_AdeleRing_distribHaarChar_eq_prod_norm_pow_mult_of_snd_eq_one
public import Theorems.Thm_NumberField_TateGlobal_setIntegral_mul_apply_ideleNorm_eq_zero_of_isIdeleClassChar_of_exists_ideleNorm_eq_one_ne
public import P2M.Sol.S_NumberField_TateGlobal_exists_measurableSet_forall_isFundamentalDomain_range_unitsMap_algebraMap
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_LanglandsTunnell_RankinSelberg_exists_pos_forall_lintegral_adelicUnipotent_lintegral_indicator_slab_mul_density_centralScalar_inv_mul_eq
attribute [-instance] instFiniteResidueFieldAdicCompletionRingOfIntegersWithZeroMultiplicativeInt_definitions NumberField.instCompactSpaceAdicCompletionIntegers Rat.adicCompletion.locallyCompactSpace NumberField.instFiniteResidueFieldAdicCompletionIntegers instWeaklyLocallyCompactSpaceAdicCompletionRingOfIntegers_definitions instLocallyCompactSpaceAdicCompletionRingOfIntegers_definitions IsDedekindDomain.HeightOneSpectrum.adicCompletion.instIsDiscreteValuationRingSubtypeMemValuationSubringAdicCompletionIntegers_definitions IsDedekindDomain.HeightOneSpectrum.adicCompletion.instDimensionLEOneSubtypeMemValuationSubringAdicCompletionIntegers_definitions IsDedekindDomain.HeightOneSpectrum.instLiesOverSubtypeAdicCompletionMemValuationSubringAdicCompletionIntegersCompletionIdealAsIdeal IsDedekindDomain.HeightOneSpectrum.adicCompletion.instIsPrincipalIdealRingSubtypeMemValuationSubringAdicCompletionIntegers_definitions IsDedekindDomain.HeightOneSpectrum.adicCompletion.instIsDiscreteValuationRingSubtypeMemSubringIntegerWithZeroMultiplicativeInt_definitions IsDedekindDomain.HeightOneSpectrum.instIsRankOneDiscreteWithZeroMultiplicativeIntAdicCompletionV_definitions instCountableOfNumberField_definitions RestrictedProduct.SecondCountableTopology_of_principal instCountableElemSetSetsCofinite_definitions FixedPoints.instMulActionElemFixedPointsOfSMulCommClass_definitions FixedPoints.module FixedPoints.instSMulElemFixedPointsOfSMulCommClass_definitions FixedPoints.instAddCommMonoidElemFixedPoints_definitions
attribute [-simp] ContinuousAddEquiv.restrictedProductPi_apply RestrictedProduct.flatten_homeomorph_apply RestrictedProduct.flatten_homeomorph'_symm_apply ContinuousMulEquiv.restrictedProductPi_symm_apply RestrictedProduct.flatten_homeomorph'_apply RestrictedProduct.flatten_homeomorph_symm_apply ContinuousMulEquiv.restrictedProductPi_apply ContinuousAddEquiv.restrictedProductPi_symm_apply RingEquiv.restrictedProductCongr_symm_apply RingEquiv.restrictedProductCongrRight_apply MulEquiv.restrictedProductCongrRight_apply Equiv.restrictedProductProd_symm_apply_coe Equiv.restrictedProductCongrRight_apply AddEquiv.restrictedProductCongr_apply Equiv.restrictedProductCongrLeft'_symm_apply_apply Equiv.restrictedProductCongr_apply_apply Equiv.restrictedProductCongrLeft_apply_apply RestrictedProduct.flatten_equiv'_apply AddEquiv.restrictedProductCongrRight_apply Equiv.restrictedProductCongr_symm_apply Equiv.restrictedProductCongrRight_symm_apply RestrictedProduct.flatten_equiv'_symm_apply AddEquiv.restrictedProductCongrLeft'_apply Equiv.restrictedProductCongrLeft'_apply RestrictedProduct.flatten_apply RingEquiv.restrictedProductCongr_apply_apply RingEquiv.restrictedProductCongrLeft'_apply Equiv.restrictedProductProd_apply RestrictedProduct.flatten_equiv_apply RestrictedProduct.flatten_equiv_symm_apply LinearEquiv.restrictedProductCongrLeft'_apply RestrictedProduct.not_mem_support RestrictedProduct.mem_structureSubring_iff RestrictedProduct.not_mem_mulSupport RestrictedProduct.support_neg RestrictedProduct.mem_indexSupport_iff RestrictedProduct.mulSupport_inv RestrictedProduct.mapAlongLinearMap_apply M4aHerbrand.IdeleGaloisDescent.mk.sizeOf_spec M4aHerbrand.IdeleGaloisDescent.mk.injEq
attribute [-simp] AutomorphicForm.rightTranslationEmbed_smul_apply AutomorphicForm.CuspidalityNotion.mk.injEq AutomorphicForm.HeckeEigensystem.twist_b AutomorphicForm.satakePow_zero AutomorphicForm.HeckeEigensystem.twist_a AutomorphicForm.HeckeEigensystem.mk.injEq AutomorphicForm.HeckeEigensystem.mk.sizeOf_spec AutomorphicForm.DescentPackage.mk.injEq AutomorphicForm.DescentPackage.mk.sizeOf_spec AutomorphicForm.CuspidalityNotion.mk.sizeOf_spec AutomorphicForm.satakePow_one FixedPoints.coe_zero FixedPoints.coe_smul FixedPoints.coe_add AutomorphicForm.whittakerCoefficient_zero

set_option autoImplicit false

attribute [local instance] NumberField.AdelicHaar.glBorel NumberField.AdelicHaar.borelSpace_glBorel
  NumberField.AdelicHaar.adeleBorel NumberField.AdelicHaar.borelSpace_adeleBorel

open MeasureTheory NumberField NumberField.AdelicHaar NumberField.AdelicLevel NumberField.AdelicBox
open NumberField.AdelicFourier IsDedekindDomain NumberField.TateGlobal
open AutomorphicForm LanglandsTunnell.RankinSelberg
open scoped ENNReal

noncomputable section

namespace CAvgFurniture

open HaarQuotient

section GenericFurniture

section Unipotent

variable {R : Type*} [CommRing R] [TopologicalSpace R] [T2Space R]

end Unipotent

section Density

variable {G : Type*} [Group G] [TopologicalSpace G] [MeasurableSpace G] [OpensMeasurableSpace G]

theorem measurable_weight (H : Subgroup G) (μH : Measure H) : Measurable (HaarQuotient.weight H μH) := by
  unfold HaarQuotient.weight
  split_ifs with h
  · refine Measurable.tsum fun n => ?_
    exact (measurable_const.indicator isOpen_interior.measurableSet).const_mul _
  · exact measurable_const

theorem measurable_lintegral_weight_mul [BorelSpace G] [IsTopologicalGroup G] [SecondCountableTopology G]
    (H : Subgroup G) (μH : Measure H) [SFinite μH] :
    Measurable fun g : G => ∫⁻ x : H, HaarQuotient.weight H μH ((x : G) * g) ∂μH := by
  have hm : Measurable fun p : H × G => HaarQuotient.weight H μH ((p.1 : G) * p.2) :=
    (measurable_weight H μH).comp ((measurable_subtype_coe.comp measurable_fst).mul measurable_snd)
  exact hm.lintegral_prod_left

theorem measurable_density [BorelSpace G] [IsTopologicalGroup G] [SecondCountableTopology G] (H : Subgroup G)
    (μH : Measure H) [SFinite μH] : Measurable (HaarQuotient.density H μH) := by
  unfold HaarQuotient.density
  exact (measurable_weight H μH).div (measurable_lintegral_weight_mul H μH)

end Density

end GenericFurniture

namespace Unimodular

variable {K : Type*} [Group K] [TopologicalSpace K] [IsTopologicalGroup K] [LocallyCompactSpace K]
  [MeasurableSpace K] [BorelSpace K]

end Unimodular

namespace Abelian

end Abelian

namespace DensNorm

open scoped Pointwise

section Norm

variable {G : Type*} [Group G] [TopologicalSpace G] [IsTopologicalGroup G] [MeasurableSpace G] [BorelSpace G]
  [SigmaCompactSpace G] [WeaklyLocallyCompactSpace G]
  (H : Subgroup G) (μH : Measure H)

def coeff (n : ℕ) : ℝ≥0∞ :=
  (2⁻¹ : ℝ≥0∞) ^ n *
    (1 + μH (((↑) : H → G) ⁻¹'
      ((CompactExhaustion.choice G (n + 1) : Set G) * (CompactExhaustion.choice G (n + 1) : Set G)⁻¹)))⁻¹

end Norm

end DensNorm

section Instances

variable (F : Type) [Field F] [NumberField F]

theorem secondCountableTopology_units : SecondCountableTopology (AdeleRing (𝓞 F) F)ˣ := by
  haveI : SecondCountableTopology (AdeleRing (𝓞 F) F) := NumberField.AdeleRing.secondCountableTopology F
  haveI : SecondCountableTopology (AdeleRing (𝓞 F) F)ᵐᵒᵖ :=
    MulOpposite.opHomeomorph.symm.isInducing.secondCountableTopology
  exact Units.isInducing_embedProduct.secondCountableTopology

theorem secondCountableTopology_gl : SecondCountableTopology (AdelicGL2 (𝓞 F) F) :=
  NumberField.AdeleRing.secondCountableTopology_generalLinearGroup_finTwo F

end Instances

section Algebra

variable (F : Type) [Field F] [NumberField F]

theorem centralScalar_coe (z : (AdeleRing (𝓞 F) F)ˣ) :
    ((centralScalar (𝓞 F) F z : AdelicGL2 (𝓞 F) F) : Matrix (Fin 2) (Fin 2) (AdeleRing (𝓞 F) F)) =
      (z : AdeleRing (𝓞 F) F) • (1 : Matrix (Fin 2) (Fin 2) (AdeleRing (𝓞 F) F)) := by
  show ((Units.map (Matrix.scalar (Fin 2)).toMonoidHom z : (Matrix (Fin 2) (Fin 2) (AdeleRing (𝓞 F) F))ˣ) :
      Matrix (Fin 2) (Fin 2) (AdeleRing (𝓞 F) F)) = _
  rw [Units.coe_map, RingHom.toMonoidHom_eq_coe, MonoidHom.coe_coe, Matrix.scalar_apply,
    Matrix.smul_one_eq_diagonal]

theorem continuous_centralScalar : Continuous (centralScalar (𝓞 F) F : (AdeleRing (𝓞 F) F)ˣ → AdelicGL2 (𝓞 F) F) := by
  refine Units.continuous_iff.mpr ⟨?_, ?_⟩
  · have h1 : Continuous fun z : (AdeleRing (𝓞 F) F)ˣ =>
        (z : AdeleRing (𝓞 F) F) • (1 : Matrix (Fin 2) (Fin 2) (AdeleRing (𝓞 F) F)) :=
      Units.continuous_val.smul continuous_const
    exact h1.congr fun z => (centralScalar_coe F z).symm
  · have h1 : Continuous fun z : (AdeleRing (𝓞 F) F)ˣ =>
        ((z⁻¹ : (AdeleRing (𝓞 F) F)ˣ) : AdeleRing (𝓞 F) F) • (1 : Matrix (Fin 2) (Fin 2) (AdeleRing (𝓞 F) F)) :=
      (Units.continuous_val.comp continuous_inv).smul continuous_const
    refine h1.congr fun z => ?_
    show _ = ((↑(centralScalar (𝓞 F) F z)⁻¹ : Matrix (Fin 2) (Fin 2) (AdeleRing (𝓞 F) F)))
    rw [← map_inv]
    exact (centralScalar_coe F z⁻¹).symm

theorem centralScalar_mul_comm (z : (AdeleRing (𝓞 F) F)ˣ) (g : AdelicGL2 (𝓞 F) F) :
    centralScalar (𝓞 F) F z * g = g * centralScalar (𝓞 F) F z := by
  apply Units.ext
  rw [Units.val_mul, Units.val_mul, centralScalar_coe, smul_one_mul, Matrix.mul_smul, mul_one]

theorem det_centralScalar (z : (AdeleRing (𝓞 F) F)ˣ) :
    Matrix.GeneralLinearGroup.det (centralScalar (𝓞 F) F z) = z * z := by
  apply Units.ext
  rw [Matrix.GeneralLinearGroup.val_det_apply, centralScalar_coe, Matrix.det_smul, Matrix.det_one, mul_one,
    Fintype.card_fin, Units.val_mul, pow_two]

theorem globalPoints_scalar_eq_centralScalar (a : Fˣ) :
    globalPoints (𝓞 F) F (Units.map (Matrix.scalar (Fin 2) : F →+* Matrix (Fin 2) (Fin 2) F).toMonoidHom a) =
      centralScalar (𝓞 F) F (Units.map (algebraMap F (AdeleRing (𝓞 F) F) : F →* AdeleRing (𝓞 F) F) a) := by
  apply Units.ext
  rw [centralScalar_coe]
  ext i j
  change algebraMap F (AdeleRing (𝓞 F) F) ((Matrix.scalar (Fin 2) (a : F)) i j) = _
  rw [Matrix.scalar_apply, Matrix.smul_apply, Matrix.one_apply, Matrix.diagonal_apply]
  split_ifs <;> simp

theorem det_unipotent (n : adelicUnipotent F) :
    Matrix.GeneralLinearGroup.det (n : AdelicGL2 (𝓞 F) F) = 1 := by
  obtain ⟨y, hy⟩ := n.2
  apply Units.ext
  rw [← hy]
  simp [unipotentGL2Hom, unipotentGL2]

def slab (e₁ e₂ : ℝ) : Set (AdelicGL2 (𝓞 F) F) :=
  {x | ideleNorm F (Matrix.GeneralLinearGroup.det x) ∈ Set.Icc e₁ e₂}

theorem measurableSet_slab (e₁ e₂ : ℝ) : MeasurableSet (slab F e₁ e₂) :=
  NumberField.TateGlobal.measurableSet_setOf_ideleNorm_det_mem_Icc F e₁ e₂

theorem unipotent_mul_mem_slab_iff {e₁ e₂ : ℝ} (n : adelicUnipotent F) (g : AdelicGL2 (𝓞 F) F) :
    (n : AdelicGL2 (𝓞 F) F) * g ∈ slab F e₁ e₂ ↔ g ∈ slab F e₁ e₂ := by
  simp only [slab, Set.mem_setOf_eq, map_mul, det_unipotent, one_mul]

theorem principal_mul_mem_slab_iff {e₁ e₂ : ℝ} (a : Fˣ) (g : AdelicGL2 (𝓞 F) F) :
    centralScalar (𝓞 F) F (Units.map (algebraMap F (AdeleRing (𝓞 F) F) : F →* AdeleRing (𝓞 F) F) a) * g ∈
        slab F e₁ e₂ ↔ g ∈ slab F e₁ e₂ := by
  have h1 : ideleNorm F (Units.map (algebraMap F (AdeleRing (𝓞 F) F) : F →* AdeleRing (𝓞 F) F) a) = 1 := by
    have h := NumberField.AdeleRing.distribHaarChar_algebraMap F a
    rw [RingHom.toMonoidHom_eq_coe] at h
    simp [ideleNorm, h]
  simp only [slab, Set.mem_setOf_eq, map_mul, det_centralScalar, ideleNorm_mul, h1, one_mul]

end Algebra

end CAvgFurniture

namespace FibreVolAux
theorem indicator_one_preimage {α β : Type*} (f : α → β) (s : Set β) (x : α) :
    (f ⁻¹' s).indicator (1 : α → ENNReal) x = s.indicator (1 : β → ENNReal) (f x) := by
  by_cases h : f x ∈ s
  · rw [Set.indicator_of_mem h, Set.indicator_of_mem (Set.mem_preimage.2 h)]; rfl
  · rw [Set.indicator_of_notMem h, Set.indicator_of_notMem (fun h' => h (Set.mem_preimage.1 h'))]
end FibreVolAux

namespace CAvgMain

open MeasureTheory NumberField NumberField.AdelicHaar NumberField.AdelicLevel NumberField.AdelicBox
open NumberField.AdelicFourier IsDedekindDomain NumberField.TateGlobal
open AutomorphicForm LanglandsTunnell.RankinSelberg CAvgFurniture
open scoped ENNReal

attribute [local instance] NumberField.AdelicHaar.glBorel NumberField.AdelicHaar.borelSpace_glBorel
  NumberField.AdelicHaar.adeleBorel NumberField.AdelicHaar.borelSpace_adeleBorel

variable (F : Type) [Field F] [NumberField F]

theorem injective_unitsMap_algebraMap_adeleRing :
    Function.Injective (Units.map (algebraMap F (AdeleRing (𝓞 F) F) : F →* AdeleRing (𝓞 F) F)) := by
  haveI : Nontrivial (AdeleRing (𝓞 F) F) := by
    show Nontrivial (InfiniteAdeleRing F × FiniteAdeleRing (𝓞 F) F)
    haveI : Nontrivial (InfiniteAdeleRing F) := by
      show Nontrivial ((w : InfinitePlace F) → w.Completion)
      letI : Inhabited (InfinitePlace F) := Classical.inhabited_of_nonempty inferInstance
      exact Pi.nontrivial
    infer_instance
  intro u v huv
  apply Units.ext
  have h := congrArg Units.val huv
  simp only [Units.coe_map] at h
  exact (algebraMap F (AdeleRing (𝓞 F) F)).injective h

theorem lintegral_rationalCentreUnipotentHaar (G : rationalCentreUnipotent F → ℝ≥0∞) (hG : Measurable G) :
    ∫⁻ x, G x ∂(rationalCentreUnipotentHaar F) =
      ∑' a : Fˣ, ∫⁻ n : adelicUnipotent F,
        G ⟨globalPoints (𝓞 F) F (Units.map (Matrix.scalar (Fin 2) : F →+* Matrix (Fin 2) (Fin 2) F).toMonoidHom a) *
            (n : AdelicGL2 (𝓞 F) F), Subgroup.mul_mem_sup ⟨a, rfl⟩ n.2⟩ ∂(unipotentHaar F) := by
  rw [rationalCentreUnipotentHaar, lintegral_sum_measure]
  refine tsum_congr fun a => ?_
  have hι : Measurable (fun n : adelicUnipotent F =>
      (⟨globalPoints (𝓞 F) F (Units.map (Matrix.scalar (Fin 2) : F →+* Matrix (Fin 2) (Fin 2) F).toMonoidHom a) *
          (n : AdelicGL2 (𝓞 F) F), Subgroup.mul_mem_sup ⟨a, rfl⟩ n.2⟩ : rationalCentreUnipotent F)) :=
    ((continuous_const.mul continuous_subtype_val).measurable).subtype_mk
  rw [lintegral_map hG hι]

theorem ideleNorm_inv (t : (AdeleRing (𝓞 F) F)ˣ) : ideleNorm F t⁻¹ = (ideleNorm F t)⁻¹ := by
  have h1 : ideleNorm F (1 : (AdeleRing (𝓞 F) F)ˣ) = 1 := by
    have := ideleNorm_mul (1 : (AdeleRing (𝓞 F) F)ˣ) 1
    rw [one_mul] at this
    have hp := ideleNorm_pos (1 : (AdeleRing (𝓞 F) F)ˣ)
    field_simp at this
    linarith [this, hp]
  have := ideleNorm_mul t⁻¹ t
  rw [inv_mul_cancel, h1] at this
  have hp := ideleNorm_pos t
  field_simp
  linarith

theorem centralScalar_inv_mul_mem_slab_iff {e₁ e₂ : ℝ} (he₁ : 0 < e₁) (he : e₁ < e₂)
    (t : (AdeleRing (𝓞 F) F)ˣ) (g : AdelicGL2 (𝓞 F) F) :
    (centralScalar (𝓞 F) F t)⁻¹ * g ∈ slab F e₁ e₂ ↔
      ideleNorm F t ∈ Set.Icc (Real.sqrt (ideleNorm F (Matrix.GeneralLinearGroup.det g) / e₂))
        (Real.sqrt (ideleNorm F (Matrix.GeneralLinearGroup.det g) / e₁)) := by
  have hu := ideleNorm_pos t
  have hdpos := ideleNorm_pos (Matrix.GeneralLinearGroup.det g)
  have hdet : Matrix.GeneralLinearGroup.det ((centralScalar (𝓞 F) F t)⁻¹ * g) =
      (t * t)⁻¹ * Matrix.GeneralLinearGroup.det g := by
    rw [map_mul, map_inv, det_centralScalar]
  simp only [slab, Set.mem_setOf_eq, Set.mem_Icc]
  rw [hdet, ideleNorm_mul, ideleNorm_inv F, ideleNorm_mul]
  have hu2 : 0 < ideleNorm F t * ideleNorm F t := mul_pos hu hu
  rw [Real.sqrt_le_left hu.le, Real.le_sqrt hu.le (div_pos hdpos he₁).le, pow_two,
    div_le_iff₀ (he₁.trans he), le_div_iff₀ he₁, inv_mul_eq_div, le_div_iff₀ hu2, div_le_iff₀ hu2]
  constructor
  · rintro ⟨h1, h2⟩; exact ⟨by linarith, by linarith⟩
  · rintro ⟨h1, h2⟩; exact ⟨by linarith, by linarith⟩

theorem measurable_rho [MeasurableSpace (AdeleRing (𝓞 F) F)ˣ] [BorelSpace (AdeleRing (𝓞 F) F)ˣ] :
    Measurable (HaarQuotient.density (rationalCentreUnipotent F) (rationalCentreUnipotentHaar F)) := by
  haveI : SecondCountableTopology (AdelicGL2 (𝓞 F) F) := secondCountableTopology_gl F
  obtain ⟨hHhaar, -⟩ := AutomorphicForm.isHaarMeasure_rationalCentreUnipotentHaar_and_isMulRightInvariant F
  haveI : SigmaCompactSpace (AdelicGL2 (𝓞 F) F) := sigmaCompactSpace_of_locallyCompact_secondCountable
  haveI : SigmaCompactSpace (rationalCentreUnipotent F) :=
    (AutomorphicForm.isClosed_rationalCentreUnipotent F).sigmaCompactSpace
  haveI : SFinite (rationalCentreUnipotentHaar F) := inferInstance
  exact measurable_density _ _

theorem step1 [MeasurableSpace (AdeleRing (𝓞 F) F)ˣ] [BorelSpace (AdeleRing (𝓞 F) F)ˣ]
    (ν₀ : Measure (AdeleRing (𝓞 F) F)ˣ) [ν₀.IsHaarMeasure] (e₁ e₂ : ℝ) (g : AdelicGL2 (𝓞 F) F) :
    ∫⁻ n : adelicUnipotent F, (∫⁻ t : (AdeleRing (𝓞 F) F)ˣ,
        (slab F e₁ e₂).indicator (HaarQuotient.density (rationalCentreUnipotent F) (rationalCentreUnipotentHaar F))
          ((centralScalar (𝓞 F) F t)⁻¹ * ((n : AdelicGL2 (𝓞 F) F) * g)) ∂ν₀) ∂(unipotentHaar F) =
      ∫⁻ t : (AdeleRing (𝓞 F) F)ˣ, (slab F e₁ e₂).indicator 1 ((centralScalar (𝓞 F) F t)⁻¹ * g) *
        (∫⁻ n : adelicUnipotent F, HaarQuotient.density (rationalCentreUnipotent F) (rationalCentreUnipotentHaar F)
          ((n : AdelicGL2 (𝓞 F) F) * ((centralScalar (𝓞 F) F t)⁻¹ * g)) ∂(unipotentHaar F)) ∂ν₀ := by
  haveI : SecondCountableTopology (AdeleRing (𝓞 F) F)ˣ := secondCountableTopology_units F
  haveI : SecondCountableTopology (AdelicGL2 (𝓞 F) F) := secondCountableTopology_gl F
  obtain ⟨hNhaar, -⟩ := AutomorphicForm.isHaarMeasure_and_isMulRightInvariant_unipotentHaar F
  haveI : SigmaCompactSpace (AdelicGL2 (𝓞 F) F) := sigmaCompactSpace_of_locallyCompact_secondCountable
  haveI : SigmaCompactSpace (adelicUnipotent F) := (AutomorphicForm.isClosed_adelicUnipotent F).sigmaCompactSpace
  haveI : SFinite (unipotentHaar F) := inferInstance
  set ρ : AdelicGL2 (𝓞 F) F → ℝ≥0∞ :=
    HaarQuotient.density (rationalCentreUnipotent F) (rationalCentreUnipotentHaar F) with hρ
  have hρm : Measurable ρ := measurable_rho F
  have hSm : MeasurableSet (slab F e₁ e₂) := measurableSet_slab F e₁ e₂
  have hzc : ∀ (t : (AdeleRing (𝓞 F) F)ˣ) (x : AdelicGL2 (𝓞 F) F),
      centralScalar (𝓞 F) F t * x = x * centralScalar (𝓞 F) F t := centralScalar_mul_comm F
  have hmeas : Measurable (Function.uncurry fun (n : adelicUnipotent F) (t : (AdeleRing (𝓞 F) F)ˣ) =>
      (slab F e₁ e₂).indicator ρ ((centralScalar (𝓞 F) F t)⁻¹ * ((n : AdelicGL2 (𝓞 F) F) * g))) := by
    refine (hρm.indicator hSm).comp ?_
    exact (((continuous_centralScalar F).comp continuous_snd).inv.mul
      ((continuous_subtype_val.comp continuous_fst).mul continuous_const)).measurable
  rw [lintegral_lintegral_swap hmeas.aemeasurable]
  refine lintegral_congr fun t => ?_
  have hpt : ∀ n : adelicUnipotent F,
      (slab F e₁ e₂).indicator ρ ((centralScalar (𝓞 F) F t)⁻¹ * ((n : AdelicGL2 (𝓞 F) F) * g)) =
        (slab F e₁ e₂).indicator 1 ((centralScalar (𝓞 F) F t)⁻¹ * g) *
          ρ ((n : AdelicGL2 (𝓞 F) F) * ((centralScalar (𝓞 F) F t)⁻¹ * g)) := by
    intro n
    have hcomm : (centralScalar (𝓞 F) F t)⁻¹ * ((n : AdelicGL2 (𝓞 F) F) * g) =
        (n : AdelicGL2 (𝓞 F) F) * ((centralScalar (𝓞 F) F t)⁻¹ * g) := by
      rw [← map_inv, ← mul_assoc, hzc, mul_assoc]
    rw [hcomm]
    by_cases h : (centralScalar (𝓞 F) F t)⁻¹ * g ∈ slab F e₁ e₂
    · have h' : (n : AdelicGL2 (𝓞 F) F) * ((centralScalar (𝓞 F) F t)⁻¹ * g) ∈ slab F e₁ e₂ :=
        (unipotent_mul_mem_slab_iff F n _).2 h
      rw [Set.indicator_of_mem h', Set.indicator_of_mem h, Pi.one_apply, one_mul]
    · have h' : (n : AdelicGL2 (𝓞 F) F) * ((centralScalar (𝓞 F) F t)⁻¹ * g) ∉ slab F e₁ e₂ :=
        fun hh => h ((unipotent_mul_mem_slab_iff F n _).1 hh)
      rw [Set.indicator_of_notMem h', Set.indicator_of_notMem h, zero_mul]
  simp_rw [hpt]
  have hm2 : Measurable (fun n : adelicUnipotent F =>
      ρ ((n : AdelicGL2 (𝓞 F) F) * ((centralScalar (𝓞 F) F t)⁻¹ * g))) :=
    hρm.comp (measurable_subtype_coe.mul_const _)
  rw [lintegral_const_mul _ hm2]

theorem tsum_lintegral_density_eq_one [MeasurableSpace (AdeleRing (𝓞 F) F)ˣ] [BorelSpace (AdeleRing (𝓞 F) F)ˣ]
    (y : AdelicGL2 (𝓞 F) F) :
    ∑' w : Fˣ, ∫⁻ n : adelicUnipotent F,
        HaarQuotient.density (rationalCentreUnipotent F) (rationalCentreUnipotentHaar F)
          ((n : AdelicGL2 (𝓞 F) F) *
            (centralScalar (𝓞 F) F ((Units.map (algebraMap F (AdeleRing (𝓞 F) F) : F →* AdeleRing (𝓞 F) F)) w) * y))
        ∂(unipotentHaar F) = 1 := by
  haveI : SecondCountableTopology (AdelicGL2 (𝓞 F) F) := secondCountableTopology_gl F
  obtain ⟨hHhaar, hHright⟩ := AutomorphicForm.isHaarMeasure_rationalCentreUnipotentHaar_and_isMulRightInvariant F
  have hHc := AutomorphicForm.isClosed_rationalCentreUnipotent F
  set ρ : AdelicGL2 (𝓞 F) F → ℝ≥0∞ :=
    HaarQuotient.density (rationalCentreUnipotent F) (rationalCentreUnipotentHaar F) with hρ
  have hρm : Measurable ρ := measurable_rho F
  have hzc : ∀ (t : (AdeleRing (𝓞 F) F)ˣ) (x : AdelicGL2 (𝓞 F) F),
      centralScalar (𝓞 F) F t * x = x * centralScalar (𝓞 F) F t := centralScalar_mul_comm F
  have h1 := HaarQuotient.lintegral_density_mul_eq_one (rationalCentreUnipotent F) hHc
    (rationalCentreUnipotentHaar F) y
  have hGm : Measurable (fun x : rationalCentreUnipotent F => ρ ((x : AdelicGL2 (𝓞 F) F) * y)) :=
    hρm.comp (measurable_subtype_coe.mul_const y)
  rw [← hρ] at h1
  rw [lintegral_rationalCentreUnipotentHaar F _ hGm] at h1
  rw [← h1]
  refine tsum_congr fun a => ?_
  refine lintegral_congr fun n => ?_
  show ρ _ = ρ _
  congr 1
  show (n : AdelicGL2 (𝓞 F) F) *
      (centralScalar (𝓞 F) F ((Units.map (algebraMap F (AdeleRing (𝓞 F) F) : F →* AdeleRing (𝓞 F) F)) a) * y) =
    globalPoints (𝓞 F) F (Units.map (Matrix.scalar (Fin 2) : F →+* Matrix (Fin 2) (Fin 2) F).toMonoidHom a) *
      (n : AdelicGL2 (𝓞 F) F) * y
  rw [globalPoints_scalar_eq_centralScalar, ← mul_assoc, hzc]

theorem main
    [MeasurableSpace (AdeleRing (𝓞 F) F)ˣ] [BorelSpace (AdeleRing (𝓞 F) F)ˣ]
    (ν₀ : Measure (AdeleRing (𝓞 F) F)ˣ) [ν₀.IsHaarMeasure]
    (e₁ e₂ : ℝ) (he₁ : 0 < e₁) (he : e₁ < e₂) :
    ∃ C : ℝ, 0 < C ∧ ∀ g : AdelicGL2 (𝓞 F) F,
      ∫⁻ n : adelicUnipotent F,
        (∫⁻ t : (AdeleRing (𝓞 F) F)ˣ,
            {x : AdelicGL2 (𝓞 F) F | ideleNorm F (Matrix.GeneralLinearGroup.det x) ∈ Set.Icc e₁ e₂}.indicator
                (HaarQuotient.density (rationalCentreUnipotent F) (rationalCentreUnipotentHaar F))
              ((centralScalar (𝓞 F) F t)⁻¹ * ((n : AdelicGL2 (𝓞 F) F) * g)) ∂ν₀)
        ∂(unipotentHaar F) = ENNReal.ofReal C := by
  classical
  haveI : SecondCountableTopology (AdeleRing (𝓞 F) F)ˣ := secondCountableTopology_units F
  haveI : SecondCountableTopology (AdelicGL2 (𝓞 F) F) := secondCountableTopology_gl F
  obtain ⟨hNhaar, -⟩ := AutomorphicForm.isHaarMeasure_and_isMulRightInvariant_unipotentHaar F
  haveI : SigmaCompactSpace (AdelicGL2 (𝓞 F) F) := sigmaCompactSpace_of_locallyCompact_secondCountable
  haveI : SigmaCompactSpace (adelicUnipotent F) := (AutomorphicForm.isClosed_adelicUnipotent F).sigmaCompactSpace
  haveI : SFinite (unipotentHaar F) := inferInstance

  set ρ : AdelicGL2 (𝓞 F) F → ℝ≥0∞ :=
    HaarQuotient.density (rationalCentreUnipotent F) (rationalCentreUnipotentHaar F) with hρ
  have hρm : Measurable ρ := measurable_rho F
  have hSm : MeasurableSet (slab F e₁ e₂) := measurableSet_slab F e₁ e₂
  set ι : Fˣ →* (AdeleRing (𝓞 F) F)ˣ := (Units.map (algebraMap F (AdeleRing (𝓞 F) F) : F →* AdeleRing (𝓞 F) F))
    with hι
  haveI : Countable Fˣ := by
    haveI : Countable F := Countable.of_equiv _ (Module.Free.chooseBasis ℚ F).equivFun.toEquiv.symm
    exact Function.Injective.countable (f := (Units.val : Fˣ → F)) Units.val_injective
  haveI : Countable ι.range := (MonoidHom.rangeRestrict_surjective ι).countable

  obtain ⟨CF, hCF, hslab⟩ :=
    NumberField.TateGlobal.exists_pos_forall_measure_inter_setOf_ideleNorm_mem_Icc_eq_ofReal_mul_log F ν₀
  obtain ⟨Ω, hΩm, hΩall⟩ :=
    NumberField.TateGlobal.exists_measurableSet_forall_isFundamentalDomain_range_unitsMap_algebraMap F
  have hΩ := hΩall ν₀
  have hratio : 1 < Real.sqrt (e₂ / e₁) := by
    rw [show (1 : ℝ) = Real.sqrt 1 from Real.sqrt_one.symm]
    exact Real.sqrt_lt_sqrt zero_le_one ((one_lt_div he₁).2 he)
  refine ⟨CF * Real.log (Real.sqrt (e₂ / e₁)), mul_pos hCF (Real.log_pos hratio), fun g => ?_⟩

  set σ : AdelicGL2 (𝓞 F) F → ℝ≥0∞ :=
    fun y => ∫⁻ n : adelicUnipotent F, ρ ((n : AdelicGL2 (𝓞 F) F) * y) ∂(unipotentHaar F) with hσ
  have hρn : Measurable fun p : adelicUnipotent F × AdelicGL2 (𝓞 F) F => ρ ((p.1 : AdelicGL2 (𝓞 F) F) * p.2) :=
    hρm.comp ((continuous_subtype_val.comp continuous_fst).mul continuous_snd).measurable
  have hσm : Measurable σ := hρn.lintegral_prod_left'
  have hzc : ∀ (t : (AdeleRing (𝓞 F) F)ˣ) (x : AdelicGL2 (𝓞 F) F),
      centralScalar (𝓞 F) F t * x = x * centralScalar (𝓞 F) F t := centralScalar_mul_comm F

  have hstep1 := step1 F ν₀ e₁ e₂ g
  change ∫⁻ n : adelicUnipotent F, (∫⁻ t : (AdeleRing (𝓞 F) F)ˣ,
        (slab F e₁ e₂).indicator ρ ((centralScalar (𝓞 F) F t)⁻¹ * ((n : AdelicGL2 (𝓞 F) F) * g)) ∂ν₀)
        ∂(unipotentHaar F) = _
  rw [hstep1]
  change ∫⁻ t : (AdeleRing (𝓞 F) F)ˣ, (slab F e₁ e₂).indicator 1 ((centralScalar (𝓞 F) F t)⁻¹ * g) *
        σ ((centralScalar (𝓞 F) F t)⁻¹ * g) ∂ν₀ = _

  rw [hΩ.lintegral_eq_tsum'']
  have hterm : ∀ (a : ι.range) (t : (AdeleRing (𝓞 F) F)ˣ),
      (slab F e₁ e₂).indicator (1 : AdelicGL2 (𝓞 F) F → ℝ≥0∞) ((centralScalar (𝓞 F) F (a • t))⁻¹ * g) *
          σ ((centralScalar (𝓞 F) F (a • t))⁻¹ * g) =
        (slab F e₁ e₂).indicator 1 ((centralScalar (𝓞 F) F t)⁻¹ * g) *
          σ (centralScalar (𝓞 F) F ((a : (AdeleRing (𝓞 F) F)ˣ)⁻¹) * ((centralScalar (𝓞 F) F t)⁻¹ * g)) := by
    intro a t
    obtain ⟨w, hw⟩ := a.2
    have hzat : (centralScalar (𝓞 F) F (a • t))⁻¹ * g =
        centralScalar (𝓞 F) F ((a : (AdeleRing (𝓞 F) F)ˣ)⁻¹) * ((centralScalar (𝓞 F) F t)⁻¹ * g) := by
      rw [Subgroup.smul_def, smul_eq_mul, map_mul, mul_inv_rev,
        ← map_inv (centralScalar (𝓞 F) F) t, ← map_inv (centralScalar (𝓞 F) F) (a : (AdeleRing (𝓞 F) F)ˣ),
        hzc t⁻¹ (centralScalar (𝓞 F) F ((a : (AdeleRing (𝓞 F) F)ˣ)⁻¹)), mul_assoc,
        map_inv (centralScalar (𝓞 F) F) t]
    rw [hzat]
    congr 1
    have key : centralScalar (𝓞 F) F ((a : (AdeleRing (𝓞 F) F)ˣ)⁻¹) * ((centralScalar (𝓞 F) F t)⁻¹ * g) ∈
          slab F e₁ e₂ ↔ (centralScalar (𝓞 F) F t)⁻¹ * g ∈ slab F e₁ e₂ := by
      have := principal_mul_mem_slab_iff F (e₁ := e₁) (e₂ := e₂) w⁻¹ ((centralScalar (𝓞 F) F t)⁻¹ * g)
      rw [map_inv, hw] at this
      exact this
    by_cases h : (centralScalar (𝓞 F) F t)⁻¹ * g ∈ slab F e₁ e₂
    · rw [Set.indicator_of_mem h, Set.indicator_of_mem (key.2 h), Pi.one_apply, Pi.one_apply]
    · rw [Set.indicator_of_notMem h, Set.indicator_of_notMem (fun hh => h (key.1 hh))]
  simp_rw [hterm]
  have hmeas2 : ∀ a : ι.range, AEMeasurable (fun t : (AdeleRing (𝓞 F) F)ˣ =>
      (slab F e₁ e₂).indicator (1 : AdelicGL2 (𝓞 F) F → ℝ≥0∞) ((centralScalar (𝓞 F) F t)⁻¹ * g) *
        σ (centralScalar (𝓞 F) F ((a : (AdeleRing (𝓞 F) F)ˣ)⁻¹) * ((centralScalar (𝓞 F) F t)⁻¹ * g)))
      (ν₀.restrict Ω) := by
    intro a
    have hc : Continuous fun t : (AdeleRing (𝓞 F) F)ˣ => (centralScalar (𝓞 F) F t)⁻¹ * g :=
      ((continuous_centralScalar F).inv).mul continuous_const
    exact (((measurable_one.indicator hSm).comp hc.measurable).mul
      (hσm.comp ((continuous_const.mul hc).measurable))).aemeasurable
  rw [← lintegral_tsum hmeas2]
  have hsum1 : ∀ y : AdelicGL2 (𝓞 F) F,
      ∑' a : ι.range, σ (centralScalar (𝓞 F) F ((a : (AdeleRing (𝓞 F) F)ˣ)⁻¹) * y) = 1 := by
    intro y
    have hnorm : ∑' w : Fˣ, σ (centralScalar (𝓞 F) F (ι w) * y) = 1 := by
      have := tsum_lintegral_density_eq_one F y
      simp only [hσ]
      convert this using 3
    have hinj : Function.Injective ι := injective_unitsMap_algebraMap_adeleRing F
    rw [← Equiv.tsum_eq ((Equiv.inv Fˣ).trans (MonoidHom.ofInjective hinj).toEquiv), ← hnorm]
    refine tsum_congr fun w => ?_
    congr 2
  simp_rw [ENNReal.tsum_mul_left, hsum1, mul_one]

  set d : ℝ := ideleNorm F (Matrix.GeneralLinearGroup.det g) with hd
  have hdpos : 0 < d := ideleNorm_pos _
  have ha : 0 < Real.sqrt (d / e₂) := Real.sqrt_pos.2 (div_pos hdpos (he₁.trans he))
  have hab : Real.sqrt (d / e₂) ≤ Real.sqrt (d / e₁) :=
    Real.sqrt_le_sqrt (div_le_div_of_nonneg_left hdpos.le he₁ he.le)
  have hset : (fun t : (AdeleRing (𝓞 F) F)ˣ => (centralScalar (𝓞 F) F t)⁻¹ * g) ⁻¹' slab F e₁ e₂ =
      {t | ideleNorm F t ∈ Set.Icc (Real.sqrt (d / e₂)) (Real.sqrt (d / e₁))} := by
    ext t
    exact centralScalar_inv_mul_mem_slab_iff F he₁ he t g
  have hSm' : MeasurableSet ((fun t : (AdeleRing (𝓞 F) F)ˣ => (centralScalar (𝓞 F) F t)⁻¹ * g) ⁻¹' slab F e₁ e₂) :=
    (((continuous_centralScalar F).inv).mul continuous_const).measurable hSm
  rw [lintegral_congr fun t => (FibreVolAux.indicator_one_preimage
      (fun t : (AdeleRing (𝓞 F) F)ˣ => (centralScalar (𝓞 F) F t)⁻¹ * g) (slab F e₁ e₂) t).symm,
    lintegral_indicator_one hSm', Measure.restrict_apply hSm', Set.inter_comm, hset,
    hslab Ω hΩ _ _ ha hab]
  congr 1
  congr 1
  congr 1
  rw [← Real.sqrt_div (div_pos hdpos he₁).le]
  congr 1
  field_simp

end CAvgMain

section Served

attribute [local instance] NumberField.AdelicHaar.glBorel NumberField.AdelicHaar.borelSpace_glBorel
  NumberField.AdelicHaar.adeleBorel NumberField.AdelicHaar.borelSpace_adeleBorel

open MeasureTheory NumberField NumberField.AdelicHaar NumberField.AdelicLevel NumberField.AdelicBox
open NumberField.AdelicFourier IsDedekindDomain NumberField.TateGlobal
open AutomorphicForm LanglandsTunnell.RankinSelberg
open scoped ENNReal

open LanglandsTunnell.RankinSelberg in
theorem solution
    (F : Type) [Field F] [NumberField F]
    [MeasurableSpace (AdeleRing (𝓞 F) F)ˣ] [BorelSpace (AdeleRing (𝓞 F) F)ˣ]
    (ν₀ : Measure (AdeleRing (𝓞 F) F)ˣ) [ν₀.IsHaarMeasure]
    (e₁ e₂ : ℝ) (he₁ : 0 < e₁) (he : e₁ < e₂) :
    ∃ C : ℝ, 0 < C ∧ ∀ g : AdelicGL2 (𝓞 F) F,
      ∫⁻ n : adelicUnipotent F,
        (∫⁻ t : (AdeleRing (𝓞 F) F)ˣ,
            {x : AdelicGL2 (𝓞 F) F | ideleNorm F (Matrix.GeneralLinearGroup.det x) ∈ Set.Icc e₁ e₂}.indicator
                (HaarQuotient.density (rationalCentreUnipotent F) (rationalCentreUnipotentHaar F))
              ((centralScalar (𝓞 F) F t)⁻¹ * ((n : AdelicGL2 (𝓞 F) F) * g)) ∂ν₀)
        ∂(unipotentHaar F) = ENNReal.ofReal C :=
  CAvgMain.main F ν₀ e₁ e₂ he₁ he

end Served

end
