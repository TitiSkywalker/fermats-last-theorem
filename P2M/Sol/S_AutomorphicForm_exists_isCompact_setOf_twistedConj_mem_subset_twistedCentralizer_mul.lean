import Theorems.Thm_AutomorphicForm_exists_isSectionFnOn_adeleRing_of_isRegularSemisimple
import Theorems.Thm_NumberField_AdeleRing_secondCountableTopology
import Theorems.Thm_AutomorphicForm_exists_isCompact_setOf_mem_centralizer_normString_twistedConj_mem_subset_twistedCentralizer_mul
import Definitions.Def_AutomorphicForm_BaseChangePlaces
import P2M.Util
namespace P2MW.S_AutomorphicForm_exists_isCompact_setOf_twistedConj_mem_subset_twistedCentralizer_mul
attribute [-instance] instCountableOfNumberField_definitions RestrictedProduct.SecondCountableTopology_of_principal instCountableElemSetSetsCofinite_definitions
attribute [-simp] ContinuousAddEquiv.restrictedProductPi_apply RestrictedProduct.flatten_homeomorph_apply RestrictedProduct.flatten_homeomorph'_symm_apply ContinuousMulEquiv.restrictedProductPi_symm_apply RestrictedProduct.flatten_homeomorph'_apply RestrictedProduct.flatten_homeomorph_symm_apply ContinuousMulEquiv.restrictedProductPi_apply ContinuousAddEquiv.restrictedProductPi_symm_apply

set_option autoImplicit false
set_option linter.unusedSectionVars false

open MeasureTheory TopologicalSpace NumberField
open scoped TensorProduct TensorProduct.RightActions Pointwise

noncomputable section

namespace P2mTwistedProper

section Algebra

variable {A : Type*} [CommRing A]

theorem isRegularSemisimple_map {B : Type*} [CommRing B] (f : A →+* B) {γ : GL (Fin 2) A}
    (hγ : AutomorphicForm.IsRegularSemisimple γ) :
    AutomorphicForm.IsRegularSemisimple (Matrix.GeneralLinearGroup.map (n := Fin 2) f γ) := by
  unfold AutomorphicForm.IsRegularSemisimple at hγ ⊢
  have hval : ((Matrix.GeneralLinearGroup.map (n := Fin 2) f γ : GL (Fin 2) B) :
      Matrix (Fin 2) (Fin 2) B) = f.mapMatrix (γ : Matrix (Fin 2) (Fin 2) A) := rfl
  rw [hval, ← RingHom.map_det, RingHom.mapMatrix_apply, ← AddMonoidHom.map_trace]
  have h := hγ.map f
  rwa [map_sub, map_pow, map_mul, map_ofNat] at h

end Algebra

section Twist

variable (K L : Type) [Field K] [Field L] [Algebra K L] (A : Type) [CommRing A] [Algebra K A]
  (σ : L ≃ₐ[K] L)

theorem sigmaTensor_iterate (k : ℕ) (y : L ⊗[K] A) :
    (AutomorphicForm.sigmaTensor K L A σ)^[k] y =
      Algebra.TensorProduct.map (σ ^ k).toAlgHom (AlgHom.id K A) y := by
  induction k generalizing y with
  | zero =>
      simp only [Function.iterate_zero, id_eq, pow_zero]
      induction y using TensorProduct.induction_on with
      | zero => simp
      | tmul a b => simp [Algebra.TensorProduct.map_tmul]
      | add x y hx hy => rw [map_add, ← hx, ← hy]
  | succ k ih =>
      rw [Function.iterate_succ_apply', ih]
      induction y using TensorProduct.induction_on with
      | zero => simp
      | tmul a b =>
          simp [AutomorphicForm.sigmaTensor, Algebra.TensorProduct.map_tmul, pow_succ',
            AlgEquiv.mul_apply]
      | add x y hx hy => rw [map_add, map_add, hx, hy, map_add]

theorem sigmaGL_iterate_finrank (hσ : σ ^ Module.finrank K L = 1) (x : GL (Fin 2) (L ⊗[K] A)) :
    (AutomorphicForm.sigmaGL K L A σ)^[Module.finrank K L] x = x := by
  have hentry : ∀ (k : ℕ) (x : GL (Fin 2) (L ⊗[K] A)) (i j : Fin 2),
      ((AutomorphicForm.sigmaGL K L A σ)^[k] x) i j =
        (AutomorphicForm.sigmaTensor K L A σ)^[k] (x i j) := by
    intro k
    induction k with
    | zero => intro x i j; rfl
    | succ k ih =>
        intro x i j
        rw [Function.iterate_succ_apply', Function.iterate_succ_apply', AutomorphicForm.sigmaGL,
          Matrix.GeneralLinearGroup.map_apply, ← AutomorphicForm.sigmaGL, ih]
  apply Units.ext
  ext i j
  rw [hentry, sigmaTensor_iterate, hσ]
  induction (x i j) using TensorProduct.induction_on with
  | zero => simp
  | tmul a b => simp [Algebra.TensorProduct.map_tmul]
  | add x y hx hy => rw [map_add, hx, hy]

theorem sigmaGL_iterate_mul (k : ℕ) (x y : GL (Fin 2) (L ⊗[K] A)) :
    (AutomorphicForm.sigmaGL K L A σ)^[k] (x * y) =
      (AutomorphicForm.sigmaGL K L A σ)^[k] x * (AutomorphicForm.sigmaGL K L A σ)^[k] y := by
  induction k with
  | zero => rfl
  | succ k ih => simp only [Function.iterate_succ_apply', ih, map_mul]

theorem sigmaGL_iterate_inv (k : ℕ) (x : GL (Fin 2) (L ⊗[K] A)) :
    (AutomorphicForm.sigmaGL K L A σ)^[k] x⁻¹ = ((AutomorphicForm.sigmaGL K L A σ)^[k] x)⁻¹ := by
  induction k with
  | zero => rfl
  | succ k ih => simp only [Function.iterate_succ_apply', ih, map_inv]

def pnorm (k : ℕ) (y : GL (Fin 2) (L ⊗[K] A)) : GL (Fin 2) (L ⊗[K] A) :=
  ((List.range k).map fun i => (AutomorphicForm.sigmaGL K L A σ)^[i] y).prod

theorem pnorm_zero (y : GL (Fin 2) (L ⊗[K] A)) : pnorm K L A σ 0 y = 1 := by
  simp [pnorm]

theorem pnorm_succ (k : ℕ) (y : GL (Fin 2) (L ⊗[K] A)) :
    pnorm K L A σ (k + 1) y = pnorm K L A σ k y * (AutomorphicForm.sigmaGL K L A σ)^[k] y := by
  simp [pnorm, List.range_succ, List.map_append, List.prod_append]

theorem normString_eq_pnorm (y : GL (Fin 2) (L ⊗[K] A)) :
    AutomorphicForm.normString K L A σ y = pnorm K L A σ (Module.finrank K L) y := rfl

theorem pnorm_twistedConj (k : ℕ) (δ x : GL (Fin 2) (L ⊗[K] A)) :
    pnorm K L A σ k (x⁻¹ * δ * AutomorphicForm.sigmaGL K L A σ x) =
      x⁻¹ * pnorm K L A σ k δ * (AutomorphicForm.sigmaGL K L A σ)^[k] x := by
  induction k with
  | zero => simp [pnorm_zero]
  | succ k ih =>
      rw [pnorm_succ, ih, pnorm_succ, sigmaGL_iterate_mul, sigmaGL_iterate_mul, sigmaGL_iterate_inv,
        Function.iterate_succ_apply]
      group

theorem normString_twistedConj (hσ : σ ^ Module.finrank K L = 1) (δ x : GL (Fin 2) (L ⊗[K] A)) :
    AutomorphicForm.normString K L A σ (x⁻¹ * δ * AutomorphicForm.sigmaGL K L A σ x) =
      x⁻¹ * AutomorphicForm.normString K L A σ δ * x := by
  rw [normString_eq_pnorm, normString_eq_pnorm, pnorm_twistedConj, sigmaGL_iterate_finrank K L A σ hσ]

theorem pow_finrank_eq_one [FiniteDimensional K L] : σ ^ Module.finrank K L = 1 := by
  have h1 : orderOf σ ∣ Nat.card (L ≃ₐ[K] L) := orderOf_dvd_natCard σ
  have h2 : Nat.card (L ≃ₐ[K] L) ∣ Module.finrank K L := by
    have h := IntermediateField.finrank_fixedField_eq_card (⊤ : Subgroup (L ≃ₐ[K] L))
    rw [Subgroup.card_top] at h
    have := Module.finrank_mul_finrank K (IntermediateField.fixedField (⊤ : Subgroup (L ≃ₐ[K] L))) L
    rw [h] at this
    exact Dvd.intro_left _ this
  exact orderOf_dvd_iff_pow_eq_one.1 (h1.trans h2)

end Twist

section Topology

variable (A : Type) [CommRing A] [TopologicalSpace A] [IsTopologicalRing A]

theorem t2Space_GL [T2Space A] : T2Space (GL (Fin 2) A) := by
  haveI : T2Space (Matrix (Fin 2) (Fin 2) A) := inferInstanceAs (T2Space (Fin 2 → Fin 2 → A))
  exact Units.isEmbedding_embedProduct.t2Space

theorem locallyCompactSpace_GL [T2Space A] [LocallyCompactSpace A] :
    LocallyCompactSpace (GL (Fin 2) A) := by
  haveI : T2Space (Matrix (Fin 2) (Fin 2) A) := inferInstanceAs (T2Space (Fin 2 → Fin 2 → A))
  haveI : LocallyCompactSpace (Matrix (Fin 2) (Fin 2) A) :=
    inferInstanceAs (LocallyCompactSpace (Fin 2 → Fin 2 → A))
  exact Units.isClosedEmbedding_embedProduct.locallyCompactSpace

end Topology

section TensorTopology

variable (K L : Type) [Field K] [Field L] [Algebra K L] [FiniteDimensional K L]
  (A : Type) [CommRing A] [Algebra K A] [TopologicalSpace A] [IsTopologicalRing A]

theorem continuous_sigmaTensor (σ : L ≃ₐ[K] L) : Continuous (AutomorphicForm.sigmaTensor K L A σ) := by
  haveI := AutomorphicForm.isTopologicalRing_tensor K L A
  have h := IsModuleTopology.continuous_of_linearMap
    (TensorProduct.RightActions.AlgebraMap.baseChange K L L A σ.toAlgHom).toLinearMap
  exact h

theorem continuous_sigmaGL (σ : L ≃ₐ[K] L) : Continuous (AutomorphicForm.sigmaGL K L A σ) := by
  haveI := AutomorphicForm.isTopologicalRing_tensor K L A
  refine Continuous.units_map _ ?_
  exact continuous_id.matrix_map (continuous_sigmaTensor K L A σ)

theorem continuous_sigmaGL_iterate (σ : L ≃ₐ[K] L) (k : ℕ) :
    Continuous ((AutomorphicForm.sigmaGL K L A σ)^[k]) := by
  induction k with
  | zero => exact continuous_id
  | succ k ih =>
      have h : ((AutomorphicForm.sigmaGL K L A σ)^[k + 1]) =
          (AutomorphicForm.sigmaGL K L A σ) ∘ ((AutomorphicForm.sigmaGL K L A σ)^[k]) :=
        Function.iterate_succ' _ _
      rw [h]
      exact (continuous_sigmaGL K L A σ).comp ih

theorem continuous_pnorm (σ : L ≃ₐ[K] L) (k : ℕ) : Continuous (pnorm K L A σ k) := by
  haveI := AutomorphicForm.isTopologicalGroup_tensorGL K L A
  induction k with
  | zero =>
      have h : pnorm K L A σ 0 = fun _ => 1 := funext fun y => pnorm_zero K L A σ y
      rw [h]
      exact continuous_const
  | succ k ih =>
      have h : pnorm K L A σ (k + 1) =
          fun y => pnorm K L A σ k y * (AutomorphicForm.sigmaGL K L A σ)^[k] y :=
        funext fun y => pnorm_succ K L A σ k y
      rw [h]
      exact ih.mul (continuous_sigmaGL_iterate K L A σ k)

theorem continuous_normString (σ : L ≃ₐ[K] L) : Continuous (AutomorphicForm.normString K L A σ) := by
  have h : AutomorphicForm.normString K L A σ = pnorm K L A σ (Module.finrank K L) :=
    funext fun y => normString_eq_pnorm K L A σ y
  rw [h]
  exact continuous_pnorm K L A σ _

end TensorTopology

section Untwisted

variable (K L : Type) [Field K] [NumberField K] [Field L] [NumberField L] [Algebra K L]

theorem exists_isCompact_conj_mem_subset_centralizer_mul_adeleRing
    (γ : GL (Fin 2) (AdeleRing (𝓞 L) L)) (hγ : AutomorphicForm.IsRegularSemisimple γ)
    {C : Set (GL (Fin 2) (AdeleRing (𝓞 L) L))} (hC : IsCompact C) :
    ∃ D : Set (GL (Fin 2) (AdeleRing (𝓞 L) L)), IsCompact D ∧
      {x : GL (Fin 2) (AdeleRing (𝓞 L) L) | x⁻¹ * γ * x ∈ C} ⊆
        (Subgroup.centralizer ({γ} : Set (GL (Fin 2) (AdeleRing (𝓞 L) L))) :
          Set (GL (Fin 2) (AdeleRing (𝓞 L) L))) * D := by
  letI : MeasurableSpace (GL (Fin 2) (AdeleRing (𝓞 L) L)) :=
    NumberField.AdelicHaar.glBorel (Fin 2) (𝓞 L) L
  haveI : BorelSpace (GL (Fin 2) (AdeleRing (𝓞 L) L)) :=
    NumberField.AdelicHaar.borelSpace_glBorel (Fin 2) (𝓞 L) L
  letI : MeasurableSpace (Subgroup.centralizer ({γ} : Set (GL (Fin 2) (AdeleRing (𝓞 L) L)))) :=
    AutomorphicForm.centralizerBorel (AdeleRing (𝓞 L) L) γ
  haveI : BorelSpace (Subgroup.centralizer ({γ} : Set (GL (Fin 2) (AdeleRing (𝓞 L) L)))) := ⟨rfl⟩
  haveI : T2Space (GL (Fin 2) (AdeleRing (𝓞 L) L)) := t2Space_GL _
  haveI : LocallyCompactSpace (GL (Fin 2) (AdeleRing (𝓞 L) L)) := locallyCompactSpace_GL _
  have hZc : IsClosed ((Subgroup.centralizer ({γ} : Set (GL (Fin 2) (AdeleRing (𝓞 L) L)))) :
      Set (GL (Fin 2) (AdeleRing (𝓞 L) L))) := by
    change IsClosed (Set.centralizer ({γ} : Set (GL (Fin 2) (AdeleRing (𝓞 L) L))))
    exact Set.isClosed_centralizer _
  haveI : LocallyCompactSpace (Subgroup.centralizer ({γ} : Set (GL (Fin 2) (AdeleRing (𝓞 L) L)))) :=
    hZc.locallyCompactSpace
  set τ : Measure (Subgroup.centralizer ({γ} : Set (GL (Fin 2) (AdeleRing (𝓞 L) L)))) :=
    Measure.haar with hτ
  set f : GL (Fin 2) (AdeleRing (𝓞 L) L) → ℂ := C.indicator fun _ => (1 : ℂ) with hf_def
  have hf : HasCompactSupport f :=
    HasCompactSupport.intro hC fun x hx => Set.indicator_of_notMem hx _
  obtain ⟨w, -, -, hwc, hw1⟩ :=
    AutomorphicForm.exists_isSectionFnOn_adeleRing_of_isRegularSemisimple L γ hγ τ f hf
  refine ⟨tsupport w, hwc, ?_⟩
  intro x hx
  have hx : x⁻¹ * γ * x ∈ C := hx
  have h1 : f (x⁻¹ * γ * x) ≠ 0 := by
    rw [hf_def, Set.indicator_of_mem hx]
    exact one_ne_zero
  have h2 := hw1 x h1
  have h3 : ∃ t : Subgroup.centralizer ({γ} : Set (GL (Fin 2) (AdeleRing (𝓞 L) L))),
      w ((t : GL (Fin 2) (AdeleRing (𝓞 L) L)) * x) ≠ 0 := by
    by_contra h
    push Not at h
    have h0 : ∫ t : Subgroup.centralizer ({γ} : Set (GL (Fin 2) (AdeleRing (𝓞 L) L))),
        w ((t : GL (Fin 2) (AdeleRing (𝓞 L) L)) * x) ∂τ = 0 := by
      simp [h]
    rw [h0] at h2
    exact zero_ne_one h2
  obtain ⟨t, ht⟩ := h3
  refine Set.mem_mul.2 ⟨((t⁻¹ : Subgroup.centralizer ({γ} : Set (GL (Fin 2) (AdeleRing (𝓞 L) L)))) :
      GL (Fin 2) (AdeleRing (𝓞 L) L)), (t⁻¹).2, (t : GL (Fin 2) (AdeleRing (𝓞 L) L)) * x,
      subset_tsupport _ ht, ?_⟩
  simp

theorem exists_isCompact_conj_mem_subset_centralizer_mul_baseChange
    (γ : GL (Fin 2) (L ⊗[K] AdeleRing (𝓞 K) K)) (hγ : AutomorphicForm.IsRegularSemisimple γ)
    {C : Set (GL (Fin 2) (L ⊗[K] AdeleRing (𝓞 K) K))} (hC : IsCompact C) :
    ∃ D : Set (GL (Fin 2) (L ⊗[K] AdeleRing (𝓞 K) K)), IsCompact D ∧
      {x : GL (Fin 2) (L ⊗[K] AdeleRing (𝓞 K) K) | x⁻¹ * γ * x ∈ C} ⊆
        (Subgroup.centralizer ({γ} : Set (GL (Fin 2) (L ⊗[K] AdeleRing (𝓞 K) K))) :
          Set (GL (Fin 2) (L ⊗[K] AdeleRing (𝓞 K) K))) * D := by
  set Φ := AutomorphicForm.baseChangeGLEquiv K L with hΦ
  have hγ' : AutomorphicForm.IsRegularSemisimple (Φ γ) := by
    rw [hΦ, AutomorphicForm.baseChangeGLEquiv_apply]
    exact isRegularSemisimple_map _ hγ
  have hC' : IsCompact (Φ '' C) := hC.image Φ.continuous
  obtain ⟨D', hD', hsub⟩ :=
    exists_isCompact_conj_mem_subset_centralizer_mul_adeleRing L (Φ γ) hγ' hC'
  refine ⟨Φ.symm '' D', hD'.image Φ.symm.continuous, ?_⟩
  intro x hx
  have hx' : (Φ x)⁻¹ * Φ γ * Φ x ∈ Φ '' C := by
    rw [← map_inv, ← map_mul, ← map_mul]
    exact Set.mem_image_of_mem _ hx
  obtain ⟨t', ht', d', hd', htd⟩ := Set.mem_mul.1 (hsub hx')
  refine Set.mem_mul.2 ⟨Φ.symm t', ?_, Φ.symm d', Set.mem_image_of_mem _ hd', ?_⟩
  · rw [SetLike.mem_coe, Subgroup.mem_centralizer_singleton_iff] at ht' ⊢
    apply Φ.injective
    simpa using ht'
  · apply Φ.injective
    simpa using htd

end Untwisted

section Main

variable (K L : Type) [Field K] [NumberField K] [Field L] [NumberField L] [Algebra K L]
  [FiniteDimensional K L] (σ : L ≃ₐ[K] L)

theorem exists_isCompact_twistedConj_mem_subset_twistedCentralizer_mul
    (δ : GL (Fin 2) (L ⊗[K] AdeleRing (𝓞 K) K))
    (hδ : AutomorphicForm.IsRegularSemisimple
      (AutomorphicForm.normString K L (AdeleRing (𝓞 K) K) σ δ))
    {C : Set (GL (Fin 2) (L ⊗[K] AdeleRing (𝓞 K) K))} (hC : IsCompact C) :
    ∃ D : Set (GL (Fin 2) (L ⊗[K] AdeleRing (𝓞 K) K)), IsCompact D ∧
      {x : GL (Fin 2) (L ⊗[K] AdeleRing (𝓞 K) K) |
          x⁻¹ * δ * AutomorphicForm.sigmaGL K L (AdeleRing (𝓞 K) K) σ x ∈ C} ⊆
        (AutomorphicForm.twistedCentralizer K L (AdeleRing (𝓞 K) K) σ δ :
          Set (GL (Fin 2) (L ⊗[K] AdeleRing (𝓞 K) K))) * D := by
  haveI := AutomorphicForm.isTopologicalGroup_tensorGL K L (AdeleRing (𝓞 K) K)
  set s := AutomorphicForm.sigmaGL K L (AdeleRing (𝓞 K) K) σ with hs
  set N := AutomorphicForm.normString K L (AdeleRing (𝓞 K) K) σ with hN
  have hσ : σ ^ Module.finrank K L = 1 := pow_finrank_eq_one K L σ

  have hC₁ : IsCompact (N '' C) := hC.image (continuous_normString K L (AdeleRing (𝓞 K) K) σ)

  obtain ⟨D₁, hD₁, hsub₁⟩ :=
    exists_isCompact_conj_mem_subset_centralizer_mul_baseChange K L (N δ) hδ hC₁

  have hsD₁ : IsCompact (s '' D₁) := hD₁.image (continuous_sigmaGL K L (AdeleRing (𝓞 K) K) σ)
  have hC₂ : IsCompact (D₁ * C * (s '' D₁)⁻¹) := (hD₁.mul hC).mul hsD₁.inv
  obtain ⟨D₂, hD₂, hsub₂⟩ :=
    AutomorphicForm.exists_isCompact_setOf_mem_centralizer_normString_twistedConj_mem_subset_twistedCentralizer_mul
      K L σ hσ δ hδ (D₁ * C * (s '' D₁)⁻¹) hC₂
  refine ⟨D₂ * D₁, hD₂.mul hD₁, ?_⟩
  intro x hx
  have hx' : x⁻¹ * N δ * x ∈ N '' C := by
    have h := normString_twistedConj K L (AdeleRing (𝓞 K) K) σ hσ δ x
    rw [← hN, ← hs] at h
    rw [← h]
    exact Set.mem_image_of_mem _ hx
  obtain ⟨z, hz, d₁, hd₁, hzd⟩ := Set.mem_mul.1 (hsub₁ hx')

  have hzconj : z⁻¹ * δ * s z = d₁ * (x⁻¹ * δ * s x) * (s d₁)⁻¹ := by
    rw [← hzd, map_mul]
    group
  have hz2 : z ∈ {z : GL (Fin 2) (L ⊗[K] AdeleRing (𝓞 K) K) |
      z ∈ Subgroup.centralizer ({N δ} : Set (GL (Fin 2) (L ⊗[K] AdeleRing (𝓞 K) K))) ∧
        z⁻¹ * δ * s z ∈ D₁ * C * (s '' D₁)⁻¹} := by
    refine ⟨hz, ?_⟩
    rw [hzconj]
    exact Set.mul_mem_mul (Set.mul_mem_mul hd₁ hx) (Set.inv_mem_inv.2 (Set.mem_image_of_mem _ hd₁))
  obtain ⟨t, ht, d₂, hd₂, htd⟩ := Set.mem_mul.1 (hsub₂ hz2)
  refine Set.mem_mul.2 ⟨t, ht, d₂ * d₁, Set.mul_mem_mul hd₂ hd₁, ?_⟩
  rw [← mul_assoc, htd, hzd]

end Main

end P2mTwistedProper

end

open MeasureTheory NumberField in
theorem solution
    (K L : Type) [Field K] [NumberField K] [Field L] [NumberField L] [Algebra K L]
    [FiniteDimensional K L]
    (σ : L ≃ₐ[K] L)
    (δ : GL (Fin 2) (L ⊗[K] AdeleRing (𝓞 K) K))
    (hδ : AutomorphicForm.IsRegularSemisimple (AutomorphicForm.normString K L (AdeleRing (𝓞 K) K) σ δ))
    (C : Set (GL (Fin 2) (L ⊗[K] AdeleRing (𝓞 K) K))) (hC : IsCompact C) :
    ∃ D : Set (GL (Fin 2) (L ⊗[K] AdeleRing (𝓞 K) K)), IsCompact D ∧
      {x : GL (Fin 2) (L ⊗[K] AdeleRing (𝓞 K) K) |
          x⁻¹ * δ * AutomorphicForm.sigmaGL K L (AdeleRing (𝓞 K) K) σ x ∈ C} ⊆
        (AutomorphicForm.twistedCentralizer K L (AdeleRing (𝓞 K) K) σ δ :
          Set (GL (Fin 2) (L ⊗[K] AdeleRing (𝓞 K) K))) * D :=
  P2mTwistedProper.exists_isCompact_twistedConj_mem_subset_twistedCentralizer_mul K L σ δ hδ hC
