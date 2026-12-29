module
public import Definitions.Def_AutomorphicForm_TwistedOrbital
public import Definitions.Def_NumberField_TateGlobalZeta
public import Theorems.Thm_AutomorphicForm_setIntegral_fundamentalDomain_slab_eq_measureReal_smul_integral_of_forall_integral_eq_one
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_AutomorphicForm_setIntegral_fundamentalDomain_slab_sigmaCentralizer_eq_measureReal_mul_integral_of_forall_exists_mem_center
attribute [-instance] instCountableOfNumberField_definitions RestrictedProduct.SecondCountableTopology_of_principal instCountableElemSetSetsCofinite_definitions instFiniteResidueFieldAdicCompletionRingOfIntegersWithZeroMultiplicativeInt_definitions NumberField.instCompactSpaceAdicCompletionIntegers Rat.adicCompletion.locallyCompactSpace NumberField.instFiniteResidueFieldAdicCompletionIntegers instWeaklyLocallyCompactSpaceAdicCompletionRingOfIntegers_definitions instLocallyCompactSpaceAdicCompletionRingOfIntegers_definitions
attribute [-simp] ContinuousAddEquiv.restrictedProductPi_apply RestrictedProduct.flatten_homeomorph_apply RestrictedProduct.flatten_homeomorph'_symm_apply ContinuousMulEquiv.restrictedProductPi_symm_apply RestrictedProduct.flatten_homeomorph'_apply RestrictedProduct.flatten_homeomorph_symm_apply ContinuousMulEquiv.restrictedProductPi_apply ContinuousAddEquiv.restrictedProductPi_symm_apply RingEquiv.restrictedProductCongr_symm_apply RingEquiv.restrictedProductCongrRight_apply MulEquiv.restrictedProductCongrRight_apply Equiv.restrictedProductProd_symm_apply_coe Equiv.restrictedProductCongrRight_apply AddEquiv.restrictedProductCongr_apply Equiv.restrictedProductCongrLeft'_symm_apply_apply Equiv.restrictedProductCongr_apply_apply Equiv.restrictedProductCongrLeft_apply_apply RestrictedProduct.flatten_equiv'_apply AddEquiv.restrictedProductCongrRight_apply Equiv.restrictedProductCongr_symm_apply Equiv.restrictedProductCongrRight_symm_apply RestrictedProduct.flatten_equiv'_symm_apply AddEquiv.restrictedProductCongrLeft'_apply Equiv.restrictedProductCongrLeft'_apply RestrictedProduct.flatten_apply RingEquiv.restrictedProductCongr_apply_apply RingEquiv.restrictedProductCongrLeft'_apply Equiv.restrictedProductProd_apply RestrictedProduct.flatten_equiv_apply RestrictedProduct.flatten_equiv_symm_apply LinearEquiv.restrictedProductCongrLeft'_apply RestrictedProduct.not_mem_support RestrictedProduct.mem_structureSubring_iff RestrictedProduct.not_mem_mulSupport RestrictedProduct.support_neg RestrictedProduct.mem_indexSupport_iff RestrictedProduct.mulSupport_inv RestrictedProduct.mapAlongLinearMap_apply

set_option autoImplicit false

open MeasureTheory NumberField

namespace SolTwistedSlab

variable (L : Type) [Field L] [NumberField L]

attribute [local instance] NumberField.AdelicHaar.glBorel

local notation "𝔾" => AutomorphicForm.AdelicGL2 (𝓞 L) L

theorem apply_twistedOrbit_mul_eq (σA : 𝔾 →* 𝔾) (d : 𝔾) (φ : 𝔾 → ℂ)
    (t : 𝔾) (ht : t ∈ AutomorphicForm.sigmaCentralizer σA d) (x : 𝔾) :
    φ ((t * x)⁻¹ * d * σA (t * x)) = φ (x⁻¹ * d * σA x) := by
  have key : t⁻¹ * d * σA t = d := AutomorphicForm.mem_sigmaCentralizer_iff_inv.mp ht
  have hconj : (t * x)⁻¹ * d * σA (t * x) = x⁻¹ * (t⁻¹ * d * σA t) * σA x := by
    simp only [mul_inv_rev, map_mul, mul_assoc]
  rw [hconj, key]

theorem map_sigmaCentralizer_le (σ : L →+* L) (σA : 𝔾 →* 𝔾)
    (hσA : ∀ γ : GL (Fin 2) L, σA (AutomorphicForm.globalPoints (𝓞 L) L γ) =
      AutomorphicForm.globalPoints (𝓞 L) L (Matrix.GeneralLinearGroup.map σ γ))
    (δ₀ : GL (Fin 2) L) :
    (AutomorphicForm.sigmaCentralizer (Matrix.GeneralLinearGroup.map σ) δ₀).map
        (AutomorphicForm.globalPoints (𝓞 L) L) ≤
      AutomorphicForm.sigmaCentralizer σA (AutomorphicForm.globalPoints (𝓞 L) L δ₀) := by
  rintro _ ⟨g, hg, rfl⟩
  rw [AutomorphicForm.mem_sigmaCentralizer_iff, hσA, ← map_inv, ← map_mul, ← map_mul,
    AutomorphicForm.mem_sigmaCentralizer_iff.mp hg]

end SolTwistedSlab

attribute [local instance] NumberField.AdelicHaar.glBorel

theorem solution
    (L : Type) [Field L] [NumberField L]
    (μ : Measure (AutomorphicForm.AdelicGL2 (𝓞 L) L)) [SFinite μ] [μ.IsMulLeftInvariant]
    (σ : L →+* L) (σA : AutomorphicForm.AdelicGL2 (𝓞 L) L →* AutomorphicForm.AdelicGL2 (𝓞 L) L)
    (hσA : ∀ γ : GL (Fin 2) L, σA (AutomorphicForm.globalPoints (𝓞 L) L γ) =
      AutomorphicForm.globalPoints (𝓞 L) L (Matrix.GeneralLinearGroup.map σ γ))
    (hσAc : Continuous σA)
    (δ₀ : GL (Fin 2) L)
    [MeasurableSpace (AutomorphicForm.sigmaCentralizer σA (AutomorphicForm.globalPoints (𝓞 L) L δ₀))]
    [BorelSpace (AutomorphicForm.sigmaCentralizer σA (AutomorphicForm.globalPoints (𝓞 L) L δ₀))]
    (τ' : Measure (AutomorphicForm.sigmaCentralizer σA (AutomorphicForm.globalPoints (𝓞 L) L δ₀)))
    [SFinite τ'] [τ'.IsMulRightInvariant]
    (hT' : ∀ c : ℝ, 0 < c →
      ∃ t : AutomorphicForm.sigmaCentralizer σA (AutomorphicForm.globalPoints (𝓞 L) L δ₀),
        t ∈ Subgroup.center
            (AutomorphicForm.sigmaCentralizer σA (AutomorphicForm.globalPoints (𝓞 L) L δ₀)) ∧
          NumberField.TateGlobal.ideleNorm L
            (Matrix.GeneralLinearGroup.det (t : AutomorphicForm.AdelicGL2 (𝓞 L) L)) = c)
    (α β : ℝ) (hα : 0 < α)
    (Ψ : Set (AutomorphicForm.AdelicGL2 (𝓞 L) L))
    (hΨ : IsFundamentalDomain
      ((AutomorphicForm.sigmaCentralizer (Matrix.GeneralLinearGroup.map σ) δ₀).map
        (AutomorphicForm.globalPoints (𝓞 L) L)) Ψ
      (μ.restrict {g | NumberField.TateGlobal.ideleNorm L (Matrix.GeneralLinearGroup.det g) ∈ Set.Icc α β}))
    (D' : Set (AutomorphicForm.sigmaCentralizer σA (AutomorphicForm.globalPoints (𝓞 L) L δ₀)))
    (hD' : IsFundamentalDomain
      (((AutomorphicForm.sigmaCentralizer (Matrix.GeneralLinearGroup.map σ) δ₀).map
        (AutomorphicForm.globalPoints (𝓞 L) L)).subgroupOf
        (AutomorphicForm.sigmaCentralizer σA (AutomorphicForm.globalPoints (𝓞 L) L δ₀))).op D' τ')
    (φ : AutomorphicForm.AdelicGL2 (𝓞 L) L → ℂ) (hφm : Measurable φ)
    (w : AutomorphicForm.AdelicGL2 (𝓞 L) L → ℝ) (hw0 : ∀ x, 0 ≤ w x) (hwm : Measurable w)
    (hwc : HasCompactSupport w)
    (hw1 : ∀ x, φ (x⁻¹ * AutomorphicForm.globalPoints (𝓞 L) L δ₀ * σA x) ≠ 0 →
      ∫ t : AutomorphicForm.sigmaCentralizer σA (AutomorphicForm.globalPoints (𝓞 L) L δ₀),
        w ((t : AutomorphicForm.AdelicGL2 (𝓞 L) L) * x) ∂τ' = 1) :
    ∫ x in Ψ, φ (x⁻¹ * AutomorphicForm.globalPoints (𝓞 L) L δ₀ * σA x)
        ∂(μ.restrict {g | NumberField.TateGlobal.ideleNorm L (Matrix.GeneralLinearGroup.det g) ∈
          Set.Icc α β}) =
      (τ'.real (D' ∩ {t | NumberField.TateGlobal.ideleNorm L (Matrix.GeneralLinearGroup.det
        (t : AutomorphicForm.AdelicGL2 (𝓞 L) L)) ∈ Set.Icc α β}) : ℂ) *
        ∫ x, φ (x⁻¹ * AutomorphicForm.globalPoints (𝓞 L) L δ₀ * σA x) * (w x : ℂ) ∂μ := by
  have _hwc := hwc
  clear _hwc hwc
  haveI : BorelSpace (AutomorphicForm.AdelicGL2 (𝓞 L) L) :=
    NumberField.AdelicHaar.borelSpace_glBorel (Fin 2) (𝓞 L) L

  set h : AutomorphicForm.AdelicGL2 (𝓞 L) L → ℂ :=
    fun x => φ (x⁻¹ * AutomorphicForm.globalPoints (𝓞 L) L δ₀ * σA x) with hh_def
  have hcont : Continuous fun x : AutomorphicForm.AdelicGL2 (𝓞 L) L =>
      x⁻¹ * AutomorphicForm.globalPoints (𝓞 L) L δ₀ * σA x :=
    (continuous_inv.mul continuous_const).mul hσAc
  have hhm : StronglyMeasurable h := (hφm.comp hcont.measurable).stronglyMeasurable
  have hhT : ∀ t ∈ AutomorphicForm.sigmaCentralizer σA (AutomorphicForm.globalPoints (𝓞 L) L δ₀),
      ∀ x, h (t * x) = h x := fun t ht x =>
    SolTwistedSlab.apply_twistedOrbit_mul_eq L σA _ φ t ht x
  have hΓ := SolTwistedSlab.map_sigmaCentralizer_le L σ σA hσA δ₀
  have main :=
    AutomorphicForm.setIntegral_fundamentalDomain_slab_eq_measureReal_smul_integral_of_forall_integral_eq_one
      L μ _ τ' hT'
      (AutomorphicForm.sigmaCentralizer (Matrix.GeneralLinearGroup.map σ) δ₀) hΓ α β hα Ψ hΨ D' hD'
      h hhm hhT w hw0 hwm (fun x hx => hw1 x hx)
  rw [main, Complex.real_smul]
  congr 1
  refine integral_congr_ae (ae_of_all _ fun x => ?_)
  simp only [hh_def, Complex.real_smul, mul_comm]
