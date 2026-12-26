module
public import Definitions.Def_AutomorphicForm_TwistedOrbital
public import Definitions.Def_AutomorphicForm_FormalBaseChange
public import Definitions.Def_NumberField_PrincipalLevel
public import Definitions.Def_NumberField_TateGlobalZeta
public import Definitions.Def_LanglandsTunnell_ConverseData
public import Definitions.Def_LocalLanglands_HeckeCosetLocal
public import Definitions.Def_M4aHerbrand_GenuineDescent
public import Definitions.Def_TwistedNormClasses
public import Definitions.Def_AdelicDock_LocalEmbedding
public import Definitions.Def_AutomorphicForm_GL2ConjugacyCells
public import Definitions.Def_AutomorphicForm_TruncationOperator
public import Definitions.Def_AutomorphicForm_TwistedAdelicKernel
public import Definitions.Def_NumberField_AdelicHeight
public import Definitions.Def_AutomorphicForm_WeylIntertwining
public import Definitions.Def_HaarQuotient
public import Definitions.Def_AutomorphicForm_BaseChangePlaces
public import Definitions.Def_LanglandsTunnell_CubicInduction_TorusValues
public import Theorems.Thm_NumberField_AdeleRing_secondCountableTopology_generalLinearGroup_finTwo
public import Theorems.Thm_NumberField_Idele_secondCountableTopology_and_semiLocalUnits_and_archUnits_and_integralUnits_and_surjective_and_isCompact_box
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_AutomorphicForm_forall_integral_sigmaCentraliser_eq_mul_integral_prod_centralScalar_mul_baseChangeGL_diagUnits2_of_forall_lintegral_eq_idelesBaseChange
attribute [-instance] instCountableOfNumberField_definitions RestrictedProduct.SecondCountableTopology_of_principal instCountableElemSetSetsCofinite_definitions instFiniteResidueFieldAdicCompletionRingOfIntegersWithZeroMultiplicativeInt_definitions NumberField.instCompactSpaceAdicCompletionIntegers Rat.adicCompletion.locallyCompactSpace NumberField.instFiniteResidueFieldAdicCompletionIntegers instWeaklyLocallyCompactSpaceAdicCompletionRingOfIntegers_definitions instLocallyCompactSpaceAdicCompletionRingOfIntegers_definitions
attribute [-simp] ContinuousAddEquiv.restrictedProductPi_apply RestrictedProduct.flatten_homeomorph_apply RestrictedProduct.flatten_homeomorph'_symm_apply ContinuousMulEquiv.restrictedProductPi_symm_apply RestrictedProduct.flatten_homeomorph'_apply RestrictedProduct.flatten_homeomorph_symm_apply ContinuousMulEquiv.restrictedProductPi_apply ContinuousAddEquiv.restrictedProductPi_symm_apply UnramifiedWhittaker.ProductMeasureData.mk.injEq UnramifiedWhittaker.ProductMeasureData.mk.sizeOf_spec

set_option autoImplicit false

open MeasureTheory NumberField NumberField.AdelicLevel NumberField.AdelicBox NumberField.AdelicHaar
open IsDedekindDomain
open scoped TensorProduct Pointwise ComplexConjugate

attribute [local instance] NumberField.AdelicHaar.glBorel

open scoped TensorProduct.RightActions
open LanglandsTunnell.CubicInduction (diagUnits2)

namespace CPMA9

open AutomorphicForm

variable (K L : Type) [Field K] [NumberField K] [Field L] [NumberField L] [Algebra K L]
  (D : M4aHerbrand.IdeleGaloisDescent (𝓞 L) K L) (σ : L ≃ₐ[K] L)
  (θ : (AdeleRing (𝓞 K) K)ˣ →* (AdeleRing (𝓞 L) L)ˣ)

theorem centralScalar_mem_center (z : (AdeleRing (𝓞 L) L)ˣ) :
    AutomorphicForm.centralScalar (𝓞 L) L z ∈ Subgroup.center (AdelicGL2 (𝓞 L) L) := by
  rw [Matrix.GeneralLinearGroup.center_eq_range_scalar]
  exact ⟨z, rfl⟩

noncomputable def Ψ : (AdeleRing (𝓞 L) L)ˣ × (AdeleRing (𝓞 K) K)ˣ →* (AdelicGL2 (𝓞 L) L) where
  toFun p := AutomorphicForm.centralScalar (𝓞 L) L p.1 * diagOne (θ p.2)
  map_one' := by simp
  map_mul' p q := by
    simp only [Prod.fst_mul, Prod.snd_mul, map_mul]
    have hc := Subgroup.mem_center_iff.mp (centralScalar_mem_center L q.1) (diagOne (θ p.2))

    simp only [mul_assoc]
    congr 1
    rw [← mul_assoc, ← hc, mul_assoc]

theorem Ψ_apply (p : (AdeleRing (𝓞 L) L)ˣ × (AdeleRing (𝓞 K) K)ˣ) :
    Ψ K L θ p = AutomorphicForm.centralScalar (𝓞 L) L p.1 * diagOne (θ p.2) := rfl

theorem Ψ_val (z : (AdeleRing (𝓞 L) L)ˣ) (a : (AdeleRing (𝓞 K) K)ˣ) :
    ((Ψ K L θ (z, a) : (AdelicGL2 (𝓞 L) L)) : Matrix (Fin 2) (Fin 2) (AdeleRing (𝓞 L) L)) =
      !![(z : (AdeleRing (𝓞 L) L)) * (θ a : (AdeleRing (𝓞 L) L)), 0; 0, (z : (AdeleRing (𝓞 L) L))] := by
  rw [Ψ_apply, Matrix.GeneralLinearGroup.coe_mul, NumberField.AdelicVolume.centralScalar_val]
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [Matrix.mul_apply, Fin.sum_univ_two, diagOne_coe_apply]

theorem Ψ_injective (hθi : Function.Injective θ) : Function.Injective (Ψ K L θ) := by
  intro p q hpq
  obtain ⟨z, a⟩ := p
  obtain ⟨z', a'⟩ := q
  have h := congrArg (fun g : (AdelicGL2 (𝓞 L) L) => (g : Matrix (Fin 2) (Fin 2) (AdeleRing (𝓞 L) L))) hpq
  simp only [Ψ_val] at h
  have h11 : (z : (AdeleRing (𝓞 L) L)) = z' := by
    have := congrFun (congrFun h 1) 1; exact this
  have h00 : (z : (AdeleRing (𝓞 L) L)) * (θ a : (AdeleRing (𝓞 L) L)) = z' * (θ a' : (AdeleRing (𝓞 L) L)) := by
    have := congrFun (congrFun h 0) 0; exact this
  have hz : z = z' := Units.ext h11
  subst hz
  have hθ : θ a = θ a' := by
    apply Units.ext
    have := congrArg (fun x : (AdeleRing (𝓞 L) L) => ((z⁻¹ : (AdeleRing (𝓞 L) L)ˣ) : (AdeleRing (𝓞 L) L)) * x) h00
    simpa using this
  exact Prod.ext rfl (hθi hθ)

end CPMA9

namespace CPMA9

open AutomorphicForm

variable (K L : Type) [Field K] [NumberField K] [Field L] [NumberField L] [Algebra K L]
  (θ : (AdeleRing (𝓞 K) K)ˣ →* (AdeleRing (𝓞 L) L)ˣ)

omit [NumberField K] in
theorem continuous_toGL {X : Type*} [TopologicalSpace X] {f : X → AdelicGL2 (𝓞 L) L}
    (h1 : ∀ i j : Fin 2, Continuous fun x => ((f x : AdelicGL2 (𝓞 L) L) : Matrix (Fin 2) (Fin 2) (AdeleRing (𝓞 L) L)) i j)
    (h2 : ∀ i j : Fin 2, Continuous fun x => (((f x)⁻¹ : AdelicGL2 (𝓞 L) L) : Matrix (Fin 2) (Fin 2) (AdeleRing (𝓞 L) L)) i j) :
    Continuous f :=
  Units.continuous_iff.mpr ⟨continuous_matrix h1, continuous_matrix h2⟩

omit [NumberField K] in
theorem continuous_centralScalar : Continuous (AutomorphicForm.centralScalar (𝓞 L) L) := by
  apply continuous_toGL
  · intro i j
    by_cases hij : i = j
    · subst hij
      simp only [NumberField.AdelicVolume.centralScalar_apply_eq]
      exact Units.continuous_val
    · simp only [NumberField.AdelicVolume.centralScalar_apply_ne _ hij]
      exact continuous_const
  · intro i j
    simp only [← map_inv]
    by_cases hij : i = j
    · subst hij
      simp only [NumberField.AdelicVolume.centralScalar_apply_eq]
      exact Units.continuous_coe_inv
    · simp only [NumberField.AdelicVolume.centralScalar_apply_ne _ hij]
      exact continuous_const

omit [NumberField K] in
theorem continuous_diagOne' : Continuous (diagOne : (AdeleRing (𝓞 L) L)ˣ → AdelicGL2 (𝓞 L) L) := by
  apply continuous_toGL
  · intro i j
    simp only [diagOne_coe_apply]
    fin_cases i <;> fin_cases j <;> simp <;> first
      | exact Units.continuous_val | exact continuous_const
  · intro i j
    simp only [← map_inv, diagOne_coe_apply]
    fin_cases i <;> fin_cases j <;> simp <;> first
      | exact Units.continuous_coe_inv | exact continuous_const

theorem continuous_Ψ (hθ : Continuous θ) : Continuous (Ψ K L θ) := by
  show Continuous fun p : (AdeleRing (𝓞 L) L)ˣ × (AdeleRing (𝓞 K) K)ˣ =>
    AutomorphicForm.centralScalar (𝓞 L) L p.1 * diagOne (θ p.2)
  exact ((continuous_centralScalar L).comp continuous_fst).mul
    ((continuous_diagOne' L).comp (hθ.comp continuous_snd))

end CPMA9

namespace FDT

open AutomorphicForm CPMA9

attribute [local instance] NumberField.AdelicHaar.glBorel

theorem subgroup_eq_top_of_measure_compl_eq_zero {G : Type*} [Group G] [MeasurableSpace G]
    [MeasurableMul G] (μ : Measure G) [μ.IsMulLeftInvariant] (hμ : μ Set.univ ≠ 0)
    (S : Subgroup G) (hS : μ (S : Set G)ᶜ = 0) : S = ⊤ := by
  by_contra hne
  obtain ⟨g, hg⟩ : ∃ g : G, g ∉ S := by
    by_contra h
    push_neg at h
    exact hne ((Subgroup.eq_top_iff' S).mpr h)
  have hsub : (fun x => g⁻¹ * x) ⁻¹' (S : Set G) ⊆ (S : Set G)ᶜ := by
    intro x hx hxS
    apply hg
    have h1 : g⁻¹ * x ∈ S := hx
    have h2 : g⁻¹ ∈ S := by
      have := S.mul_mem h1 (S.inv_mem hxS)
      rwa [mul_inv_cancel_right] at this
    exact inv_mem_iff.mp h2
  have hS0 : μ (S : Set G) = 0 := by
    rw [← measure_preimage_mul μ g⁻¹ (S : Set G)]
    exact measure_mono_null hsub hS
  apply hμ
  rw [← Set.union_compl_self (S : Set G)]
  exact measure_union_null hS0 hS

theorem measurableSet_of_isSigmaCompact {X : Type*} [TopologicalSpace X] [T2Space X]
    [MeasurableSpace X] [OpensMeasurableSpace X] {s : Set X} (hs : IsSigmaCompact s) :
    MeasurableSet s := by
  obtain ⟨C, hC, rfl⟩ := hs
  exact MeasurableSet.iUnion fun n => (hC n).isClosed.measurableSet

open scoped TensorProduct.RightActions in

theorem exists_equiv
    (K L : Type) [Field K] [NumberField K] [Field L] [NumberField L] [Algebra K L]
    (H : Subgroup (AdelicGL2 (𝓞 L) L)) (hHc : IsClosed (H : Set (AdelicGL2 (𝓞 L) L)))
    (μH : Measure H) [μH.IsHaarMeasure]
    [MeasurableSpace (AdeleRing (𝓞 L) L)ˣ] [BorelSpace (AdeleRing (𝓞 L) L)ˣ] (νZL : Measure (AdeleRing (𝓞 L) L)ˣ)
    [νZL.IsHaarMeasure]
    [MeasurableSpace (AdeleRing (𝓞 K) K)ˣ] [BorelSpace (AdeleRing (𝓞 K) K)ˣ] (νK : Measure (AdeleRing (𝓞 K) K)ˣ)
    [νK.IsHaarMeasure]
    (θ : (AdeleRing (𝓞 K) K)ˣ →* (AdeleRing (𝓞 L) L)ˣ) (hθ : Continuous θ) (hθi : Function.Injective θ)
    (cH : ℝ) (hcH : 0 < cH)
    (hμH : ∀ f : AdelicGL2 (𝓞 L) L → ENNReal, Measurable f →
      ∫⁻ h : H, f (h : AdelicGL2 (𝓞 L) L) ∂μH =
        ENNReal.ofReal cH * ∫⁻ z, ∫⁻ a, f (AutomorphicForm.centralScalar (𝓞 L) L z * diagOne (θ a)) ∂νK ∂νZL) :
    ∃ e : ((AdeleRing (𝓞 L) L)ˣ × (AdeleRing (𝓞 K) K)ˣ) ≃ₜ* H,
      (∀ p, ((e p : H) : AdelicGL2 (𝓞 L) L) = Ψ K L θ p) ∧
      μH = ENNReal.ofReal cH • Measure.map e (νZL.prod νK) := by
  classical
  haveI : SecondCountableTopology (AdelicGL2 (𝓞 L) L) :=
    NumberField.AdeleRing.secondCountableTopology_generalLinearGroup_finTwo L
  haveI : SecondCountableTopology (AdeleRing (𝓞 L) L)ˣ :=
    (NumberField.Idele.secondCountableTopology_and_semiLocalUnits_and_archUnits_and_integralUnits_and_surjective_and_isCompact_box K L).1
  haveI : SecondCountableTopology (AdeleRing (𝓞 K) K)ˣ :=
    (NumberField.Idele.secondCountableTopology_and_semiLocalUnits_and_archUnits_and_integralUnits_and_surjective_and_isCompact_box K K).1
  haveI hHlc : LocallyCompactSpace H := hHc.locallyCompactSpace
  haveI : BorelSpace (AdelicGL2 (𝓞 L) L) := NumberField.AdelicHaar.borelSpace_glBorel (Fin 2) (𝓞 L) L
  haveI : BorelSpace H := Subtype.borelSpace _
  haveI : SecondCountableTopology H := TopologicalSpace.Subtype.secondCountableTopology _
  haveI : MeasurableMul (AdeleRing (𝓞 L) L)ˣ := by infer_instance
  haveI : MeasurableMul (AdeleRing (𝓞 K) K)ˣ := by infer_instance
  haveI : MeasurableMul ((AdeleRing (𝓞 L) L)ˣ × (AdeleRing (𝓞 K) K)ˣ) := by infer_instance
  haveI : MeasurableMul H := by infer_instance
  haveI : SigmaFinite νZL := by infer_instance
  haveI : SigmaFinite νK := by infer_instance
  haveI : (νZL.prod νK).IsHaarMeasure := Measure.prod.instIsHaarMeasure νZL νK
  set ν : Measure ((AdeleRing (𝓞 L) L)ˣ × (AdeleRing (𝓞 K) K)ˣ) := νZL.prod νK with hν
  have hΨc : Continuous (Ψ K L θ) := continuous_Ψ K L θ hθ
  have hΨm : Measurable (Ψ K L θ) := hΨc.measurable
  have hHm : MeasurableSet (H : Set (AdelicGL2 (𝓞 L) L)) := hHc.measurableSet
  have hc0 : ENNReal.ofReal cH ≠ 0 := by
    rw [Ne, ENNReal.ofReal_eq_zero, not_le]; exact hcH

  have hmapG : Measure.map (Subtype.val : H → AdelicGL2 (𝓞 L) L) μH =
      ENNReal.ofReal cH • Measure.map (Ψ K L θ) ν := by
    refine Measure.ext_of_lintegral _ fun f hf => ?_
    rw [lintegral_map hf measurable_subtype_coe, lintegral_smul_measure, lintegral_map hf hΨm, hμH f hf,
      smul_eq_mul, hν, lintegral_prod (fun p => f (Ψ K L θ p)) (hf.comp hΨm).aemeasurable]
    rfl
  have hpre : ∀ A : Set (AdelicGL2 (𝓞 L) L), MeasurableSet A →
      μH ((Subtype.val : H → AdelicGL2 (𝓞 L) L) ⁻¹' A) = ENNReal.ofReal cH * ν (Ψ K L θ ⁻¹' A) := by
    intro A hA
    rw [← Measure.map_apply measurable_subtype_coe hA, hmapG, Measure.smul_apply, Measure.map_apply hΨm hA,
      smul_eq_mul]

  have hmem : ∀ p, Ψ K L θ p ∈ H := by
    have h1 : ν (H.comap (Ψ K L θ) : Set ((AdeleRing (𝓞 L) L)ˣ × (AdeleRing (𝓞 K) K)ˣ))ᶜ = 0 := by
      have h2 := hpre (H : Set (AdelicGL2 (𝓞 L) L))ᶜ hHm.compl
      rw [Set.preimage_compl, show (Subtype.val : H → AdelicGL2 (𝓞 L) L) ⁻¹' (H : Set (AdelicGL2 (𝓞 L) L))
          = Set.univ from Set.eq_univ_of_forall fun h => h.2, Set.compl_univ, measure_empty] at h2
      have h3 := (mul_eq_zero.mp h2.symm).resolve_left hc0
      rwa [Subgroup.coe_comap, ← Set.preimage_compl]
    have htop := subgroup_eq_top_of_measure_compl_eq_zero ν
      (isOpen_univ.measure_ne_zero ν Set.univ_nonempty) _ h1
    intro p
    have hp : p ∈ (⊤ : Subgroup ((AdeleRing (𝓞 L) L)ˣ × (AdeleRing (𝓞 K) K)ˣ)) := Subgroup.mem_top p
    rw [← htop] at hp
    exact Subgroup.mem_comap.mp hp

  let Ψ' : ((AdeleRing (𝓞 L) L)ˣ × (AdeleRing (𝓞 K) K)ˣ) →* H := (Ψ K L θ).codRestrict H hmem
  have hΨ'c : Continuous Ψ' := hΨc.subtype_mk _
  have hsurj : Function.Surjective Ψ' := by
    have hRm : MeasurableSet (Set.range (Ψ K L θ)) :=
      measurableSet_of_isSigmaCompact (isSigmaCompact_range hΨc)
    have h1 : μH (Ψ'.range : Set H)ᶜ = 0 := by
      have hR : (Ψ'.range : Set H) = (Subtype.val : H → AdelicGL2 (𝓞 L) L) ⁻¹' Set.range (Ψ K L θ) := by
        ext h
        simp only [MonoidHom.coe_range, Set.mem_preimage]
        constructor
        · rintro ⟨p, rfl⟩
          exact ⟨p, rfl⟩
        · rintro ⟨p, hp⟩
          exact ⟨p, Subtype.ext hp⟩
      rw [hR, ← Set.preimage_compl, hpre _ hRm.compl, Set.preimage_compl,
        show Ψ K L θ ⁻¹' Set.range (Ψ K L θ) = Set.univ from Set.eq_univ_of_forall fun p => ⟨p, rfl⟩,
        Set.compl_univ, measure_empty, mul_zero]
    have htop := subgroup_eq_top_of_measure_compl_eq_zero μH
      (isOpen_univ.measure_ne_zero μH Set.univ_nonempty) _ h1
    exact MonoidHom.range_eq_top.mp htop

  have hΨ'bij : Function.Bijective Ψ' :=
    ⟨fun p q hpq => Ψ_injective K L θ hθi (congrArg Subtype.val hpq), hsurj⟩
  have hopen : IsOpenMap Ψ' := MonoidHom.isOpenMap_of_sigmaCompact Ψ' hsurj hΨ'c
  let eqv : ((AdeleRing (𝓞 L) L)ˣ × (AdeleRing (𝓞 K) K)ˣ) ≃ H := Equiv.ofBijective Ψ' hΨ'bij
  let hom : ((AdeleRing (𝓞 L) L)ˣ × (AdeleRing (𝓞 K) K)ˣ) ≃ₜ H := eqv.toHomeomorphOfContinuousOpen hΨ'c hopen
  let e : ((AdeleRing (𝓞 L) L)ˣ × (AdeleRing (𝓞 K) K)ˣ) ≃ₜ* H :=
    { MulEquiv.ofBijective Ψ' hΨ'bij with
      continuous_toFun := hΨ'c
      continuous_invFun := hom.continuous_symm }
  have he : ∀ p, ((e p : H) : AdelicGL2 (𝓞 L) L) = Ψ K L θ p := fun p => rfl
  refine ⟨e, he, ?_⟩

  have hem : Measurable (e : ((AdeleRing (𝓞 L) L)ˣ × (AdeleRing (𝓞 K) K)ˣ) → H) := e.continuous.measurable
  have hvalemb : MeasurableEmbedding (Subtype.val : H → AdelicGL2 (𝓞 L) L) :=
    MeasurableEmbedding.subtype_coe hHm
  refine Measure.ext fun S hS => ?_
  rw [Measure.smul_apply, Measure.map_apply hem hS, smul_eq_mul]
  have hS' : MeasurableSet (Subtype.val '' S) := hvalemb.measurableSet_image' hS
  have h1 : (Subtype.val : H → AdelicGL2 (𝓞 L) L) ⁻¹' (Subtype.val '' S) = S :=
    Set.preimage_image_eq S Subtype.val_injective
  have h2 : Ψ K L θ ⁻¹' (Subtype.val '' S) = e ⁻¹' S := by
    ext p
    simp only [Set.mem_preimage]
    constructor
    · rintro ⟨h, hh, hhp⟩
      have : h = e p := Subtype.ext (hhp.trans (he p).symm)
      exact this ▸ hh
    · intro hp
      exact ⟨e p, hp, he p⟩
  rw [← h2, ← hpre _ hS', h1]

section transport

variable (K L : Type) [Field K] [NumberField K] [Field L] [NumberField L] [Algebra K L]
    (H : Subgroup (AdelicGL2 (𝓞 L) L)) (μH : Measure H)
    [MeasurableSpace (AdeleRing (𝓞 L) L)ˣ] [BorelSpace (AdeleRing (𝓞 L) L)ˣ] (νZL : Measure (AdeleRing (𝓞 L) L)ˣ)
    [MeasurableSpace (AdeleRing (𝓞 K) K)ˣ] [BorelSpace (AdeleRing (𝓞 K) K)ˣ] (νK : Measure (AdeleRing (𝓞 K) K)ˣ)
    (cH : ℝ) (hcH : 0 < cH)
    (e : ((AdeleRing (𝓞 L) L)ˣ × (AdeleRing (𝓞 K) K)ˣ) ≃ₜ* H)
    (hμ : μH = ENNReal.ofReal cH • Measure.map e (νZL.prod νK))

theorem exists_measurableEquiv :
    ∃ em : ((AdeleRing (𝓞 L) L)ˣ × (AdeleRing (𝓞 K) K)ˣ) ≃ᵐ H, (em : _ → H) = e := by
  haveI : SecondCountableTopology (AdeleRing (𝓞 L) L)ˣ :=
    (NumberField.Idele.secondCountableTopology_and_semiLocalUnits_and_archUnits_and_integralUnits_and_surjective_and_isCompact_box K L).1
  haveI : SecondCountableTopology (AdeleRing (𝓞 K) K)ˣ :=
    (NumberField.Idele.secondCountableTopology_and_semiLocalUnits_and_archUnits_and_integralUnits_and_surjective_and_isCompact_box K K).1
  haveI : BorelSpace (AdelicGL2 (𝓞 L) L) := NumberField.AdelicHaar.borelSpace_glBorel (Fin 2) (𝓞 L) L
  haveI : BorelSpace H := Subtype.borelSpace _
  exact ⟨e.toHomeomorph.toMeasurableEquiv, rfl⟩

end transport

end FDT

open AutomorphicForm in

theorem solution
    (K L : Type) [Field K] [NumberField K] [Field L] [NumberField L] [Algebra K L]
    [MeasurableSpace (AdeleRing (𝓞 L) L)ˣ] [BorelSpace (AdeleRing (𝓞 L) L)ˣ] (νZL : Measure (AdeleRing (𝓞 L) L)ˣ)
    [νZL.IsHaarMeasure]
    [MeasurableSpace (AdeleRing (𝓞 K) K)ˣ] [BorelSpace (AdeleRing (𝓞 K) K)ˣ] (νK : Measure (AdeleRing (𝓞 K) K)ˣ)
    [νK.IsHaarMeasure]
    (H : Subgroup (AdelicGL2 (𝓞 L) L)) (hHc : IsClosed (H : Set (AdelicGL2 (𝓞 L) L)))
    (μH : Measure H) [μH.IsHaarMeasure] [μH.IsMulRightInvariant]
    (cH : ℝ) (hcH : 0 < cH)
    (hμH : ∀ f : AdelicGL2 (𝓞 L) L → ENNReal, Measurable f →
      ∫⁻ h : H, f (h : AdelicGL2 (𝓞 L) L) ∂μH =
        ENNReal.ofReal cH * ∫⁻ z, ∫⁻ a, f (AutomorphicForm.centralScalar (𝓞 L) L z *
          diagOne ((Units.map (M4aHerbrand.GenuineDescent.genuineBaseChange K L).β.toMonoidHom) a)) ∂νK ∂νZL) :
    ∀ g : AdelicGL2 (𝓞 L) L → ℂ,
      ∫ h : H, g (h : AdelicGL2 (𝓞 L) L) ∂μH =
        cH * ∫ p : (AdeleRing (𝓞 L) L)ˣ × (AdeleRing (𝓞 K) K)ˣ,
          g (AutomorphicForm.centralScalar (𝓞 L) L p.1 *
            AutomorphicForm.baseChangeGL K L
              (AutomorphicForm.toTensorGL K L (AdeleRing (𝓞 K) K) (diagUnits2 p.2 1))) ∂(νZL.prod νK)  := by
  intro g
  have hθc : Continuous (Units.map (M4aHerbrand.GenuineDescent.genuineBaseChange K L).β.toMonoidHom :
      (AdeleRing (𝓞 K) K)ˣ → (AdeleRing (𝓞 L) L)ˣ) :=
    Continuous.units_map _ (M4aHerbrand.Bridge.continuous_genuineβ K L)
  have hθi : Function.Injective (Units.map (M4aHerbrand.GenuineDescent.genuineBaseChange K L).β.toMonoidHom :
      (AdeleRing (𝓞 K) K)ˣ → (AdeleRing (𝓞 L) L)ˣ) := by
    intro a b h
    apply Units.ext
    have h' := congrArg (fun u : (AdeleRing (𝓞 L) L)ˣ => (u : AdeleRing (𝓞 L) L)) h
    simp only [Units.coe_map, RingHom.toMonoidHom_eq_coe, MonoidHom.coe_coe] at h'
    have e : ∀ x : AdeleRing (𝓞 K) K, (M4aHerbrand.GenuineDescent.genuineBaseChange K L).β x =
        AutomorphicForm.baseChangeEquiv K L ((1 : L) ⊗ₜ[K] x) :=
      fun x => (AutomorphicForm.baseChangeEquiv_one_tmul K L x).symm
    rw [e, e] at h'
    have h'' := (AutomorphicForm.baseChangeEquiv K L).injective h'
    exact Algebra.TensorProduct.includeRight_injective (algebraMap K L).injective h''
  obtain ⟨e, he, hμ⟩ := FDT.exists_equiv K L H hHc μH νZL νK _ hθc hθi cH hcH hμH
  obtain ⟨em, hem⟩ := FDT.exists_measurableEquiv K L H e
  rw [hμ, integral_smul_measure, ← hem, integral_map_equiv, ENNReal.toReal_ofReal hcH.le, Complex.real_smul]
  congr 1
  refine integral_congr_ae (Filter.Eventually.of_forall fun p => ?_)
  have hep : (em p : H) = e p := congrFun hem p
  simp only [hep, he p, CPMA9.Ψ_apply]
  congr 1
  congr 1
  apply Units.ext
  ext i j
  rw [diagOne_coe_apply]
  change _ = AutomorphicForm.baseChangeEquiv K L
    ((Algebra.TensorProduct.includeRight : AdeleRing (𝓞 K) K →ₐ[K] L ⊗[K] AdeleRing (𝓞 K) K)
      (((diagUnits2 p.2 1 : GL (Fin 2) (AdeleRing (𝓞 K) K)) : Matrix (Fin 2) (Fin 2) (AdeleRing (𝓞 K) K)) i j))
  rw [Algebra.TensorProduct.includeRight_apply, AutomorphicForm.baseChangeEquiv_one_tmul]
  fin_cases i <;> fin_cases j <;> simp [Matrix.diagonal]
  rfl
