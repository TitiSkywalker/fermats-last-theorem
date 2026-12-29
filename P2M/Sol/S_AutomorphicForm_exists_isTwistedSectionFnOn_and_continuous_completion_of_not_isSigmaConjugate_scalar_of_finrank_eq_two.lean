module
public import Mathlib
public import Definitions.Def_AutomorphicForm_TwistedOrbital
public import Definitions.Def_TwistedNormClasses
public import Theorems.Thm_MeasureTheory_Measure_isInvInvariant_of_isMulRightInvariant
public import Theorems.Thm_MeasureTheory_exists_continuous_hasCompactSupport_forall_integral_comp_mul_eq_one
public import Theorems.Thm_AutomorphicForm_exists_nhds_isCompact_forall_twistedCentralizer_conjAe_mul_mem_of_neg
public import Theorems.Thm_AutomorphicForm_exists_isCompact_forall_twistedCentralizer_conjAe_eq_scalar_mul_of_neg
public import Theorems.Thm_NumberField_InfinitePlace_nonempty_algHom_completion_of_isUnramified
public import Theorems.Thm_AutomorphicForm_exists_ringEquiv_tensor_completion_complex_of_isRamified
public import Theorems.Thm_AutomorphicForm_exists_isSigmaConjugate_scalar_of_isNormConjugator_scalar_of_algHom_of_prime
public import Theorems.Thm_AutomorphicForm_exists_isSigmaConjugate_scalar_conjAe_iff_pos_of_isNormConjugator_scalar
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_AutomorphicForm_exists_isTwistedSectionFnOn_and_continuous_completion_of_not_isSigmaConjugate_scalar_of_finrank_eq_two

set_option autoImplicit false

open MeasureTheory Set Filter Topology
open scoped ENNReal NNReal Pointwise

namespace Ws46
namespace InvTC

section Aux

variable {G : Type*} [Group G] [TopologicalSpace G] [IsTopologicalGroup G] [LocallyCompactSpace G]
  [SecondCountableTopology G] [MeasurableSpace G] [BorelSpace G]
  (μ : Measure G) [μ.IsHaarMeasure]

theorem map_mul_right_eq_modularCharacter_smul (g : G) :
    Measure.map (· * g) μ = Measure.modularCharacter g • μ := by
  rw [show Measure.modularCharacter g = Measure.modularCharacterFun g from rfl,
    Measure.modularCharacterFun_eq_haarScalarFactor μ g]
  exact Measure.isMulLeftInvariant_eq_smul _ _

theorem modularCharacter_mul_measure_image (g : G) (A : Set G) :
    (Measure.modularCharacter g : ℝ≥0∞) * μ ((· * g) '' A) = μ A := by
  have h := congrArg (fun ν : Measure G => ν ((· * g) '' A)) (map_mul_right_eq_modularCharacter_smul μ g)
  simp only [Measure.coe_nnreal_smul_apply] at h
  rw [← h, show Measure.map (· * g) μ = Measure.map (Homeomorph.mulRight g).toMeasurableEquiv μ from rfl,
    MeasurableEquiv.map_apply]
  congr 1
  exact (Homeomorph.mulRight g).injective.preimage_image A

end Aux

theorem isInvInvariant_of_isCompact_mul_center
    {G : Type*} [Group G] [TopologicalSpace G] [IsTopologicalGroup G] [LocallyCompactSpace G] [T2Space G]
    [SecondCountableTopology G] [MeasurableSpace G] [BorelSpace G]
    (C : Set G) (hC : IsCompact C)
    (hCZ : ∀ g : G, ∃ c ∈ C, ∃ z ∈ Subgroup.center G, g = c * z)
    (μ : MeasureTheory.Measure G) [μ.IsHaarMeasure] : μ.IsInvInvariant := by

  set Δ : G →* ℝ≥0 := Measure.modularCharacter with hΔ

  obtain ⟨K, hK, hK1⟩ := exists_compact_mem_nhds (1 : G)
  obtain ⟨c₀, hc₀, -⟩ := hCZ 1
  set A : Set G := K * C with hA
  set B : Set G := K * C * C with hB
  have hAc : IsCompact A := hK.mul hC
  have hBc : IsCompact B := (hK.mul hC).mul hC
  have hApos : 0 < μ A := by
    have hsub : (· * c₀) '' interior K ⊆ A := by
      rintro _ ⟨k, hk, rfl⟩
      exact Set.mul_mem_mul (interior_subset hk) hc₀
    have hopen : IsOpen ((· * c₀) '' interior K) := (Homeomorph.mulRight c₀).isOpenMap _ isOpen_interior
    have hne : ((· * c₀) '' interior K).Nonempty := ⟨1 * c₀, ⟨1, mem_interior_iff_mem_nhds.mpr hK1, rfl⟩⟩
    exact lt_of_lt_of_le (hopen.measure_pos μ hne) (measure_mono hsub)
  have hAfin : μ A < ∞ := hAc.measure_lt_top
  have hBfin : μ B < ∞ := hBc.measure_lt_top

  have hbound : ∀ g : G, μ A ≤ (Δ g : ℝ≥0∞) * μ B := by
    intro g
    obtain ⟨c, hc, z, hz, rfl⟩ := hCZ g
    rw [← modularCharacter_mul_measure_image μ (c * z) A]
    refine mul_le_mul_right ?_ _

    have hsub : (· * (c * z)) '' A ⊆ (fun x => z * x) '' B := by
      rintro _ ⟨a, ha, rfl⟩
      refine ⟨a * c, Set.mul_mem_mul ha hc, ?_⟩
      show z * (a * c) = a * (c * z)
      rw [← mul_assoc a c z]
      exact (Subgroup.mem_center_iff.mp hz (a * c)).symm
    calc μ ((· * (c * z)) '' A) ≤ μ ((fun x => z * x) '' B) := measure_mono hsub
      _ = μ B := by rw [Set.image_mul_left, measure_preimage_mul]

  have hBpos : 0 < μ B := lt_of_lt_of_le hApos (le_trans (le_refl _) (by
    calc μ A ≤ (Δ 1 : ℝ≥0∞) * μ B := hbound 1
      _ = μ B := by rw [map_one, ENNReal.coe_one, one_mul]))
  set m : ℝ≥0 := (μ A).toNNReal / (μ B).toNNReal with hm
  have hmpos : 0 < m := by
    rw [hm]
    exact div_pos (ENNReal.toNNReal_pos hApos.ne' hAfin.ne) (ENNReal.toNNReal_pos hBpos.ne' hBfin.ne)
  have hlow : ∀ g : G, m ≤ Δ g := by
    intro g
    have h := hbound g
    rw [← ENNReal.coe_toNNReal hAfin.ne, ← ENNReal.coe_toNNReal hBfin.ne, ← ENNReal.coe_mul, ENNReal.coe_le_coe] at h
    rw [hm, div_le_iff₀ (ENNReal.toNNReal_pos hBpos.ne' hBfin.ne)]
    exact h

  have hle : ∀ g : G, Δ g ≤ 1 := by
    intro g
    by_contra hgt
    push_neg at hgt

    have hinv : Δ g⁻¹ < 1 := by
      rw [map_inv]
      exact inv_lt_one_of_one_lt₀ hgt
    obtain ⟨n, hn⟩ := NNReal.exists_pow_lt_of_lt_one hmpos hinv
    have := hlow (g⁻¹ ^ n)
    rw [map_pow] at this
    exact absurd (lt_of_le_of_lt this hn) (lt_irrefl _)
  have hone : ∀ g : G, Δ g = 1 := by
    intro g
    apply le_antisymm (hle g)
    have h := hle g⁻¹
    rw [map_inv] at h
    have hpos : 0 < Δ g := lt_of_lt_of_le hmpos (hlow g)
    rwa [inv_le_one₀ hpos] at h

  haveI : μ.IsMulRightInvariant := ⟨fun g => by
    rw [map_mul_right_eq_modularCharacter_smul μ g, show Measure.modularCharacter g = 1 from hone g, one_smul]⟩
  exact MeasureTheory.Measure.isInvInvariant_of_isMulRightInvariant μ

end Ws46.InvTC

open MeasureTheory NumberField AutomorphicForm Topology
open scoped TensorProduct TensorProduct.RightActions

noncomputable section

namespace Ws46
namespace TsCent2

section Closed

variable (K L : Type) [Field K] [Field L] [Algebra K L] [FiniteDimensional K L]
  (A : Type) [CommRing A] [Algebra K A] [TopologicalSpace A] [IsTopologicalRing A] (σ : L ≃ₐ[K] L)

theorem continuous_sigmaGL : Continuous (sigmaGL K L A σ) := by
  haveI := AutomorphicForm.isTopologicalRing_tensor K L A
  have h : Continuous (sigmaTensor K L A σ) := by
    have := IsModuleTopology.continuous_of_linearMap
      (TensorProduct.RightActions.AlgebraMap.baseChange K L L A σ.toAlgHom).toLinearMap
    exact this
  exact Continuous.units_map _ (continuous_id.matrix_map h)

theorem isClosed_twistedCentralizer [T2Space A] (δ : GL (Fin 2) (L ⊗[K] A)) :
    IsClosed (twistedCentralizer K L A σ δ : Set (GL (Fin 2) (L ⊗[K] A))) := by
  haveI := AutomorphicForm.isTopologicalGroup_tensorGL K L A
  haveI := AutomorphicForm.t2Space_tensorGL K L A
  have hc : Continuous fun t : GL (Fin 2) (L ⊗[K] A) => t * δ * (sigmaGL K L A σ t)⁻¹ :=
    (continuous_id.mul continuous_const).mul ((continuous_sigmaGL K L A σ).inv)
  have : (twistedCentralizer K L A σ δ : Set (GL (Fin 2) (L ⊗[K] A))) =
      (fun t : GL (Fin 2) (L ⊗[K] A) => t * δ * (sigmaGL K L A σ t)⁻¹) ⁻¹' {δ} := by
    ext t; exact mem_sigmaCentralizer_iff
  rw [this]
  exact (isClosed_singleton).preimage hc

theorem locallyCompactSpace_twistedCentralizer [T2Space A] [LocallyCompactSpace A] (δ : GL (Fin 2) (L ⊗[K] A)) :
    LocallyCompactSpace (twistedCentralizer K L A σ δ) := by
  haveI := AutomorphicForm.locallyCompactSpace_tensorGL K L A
  haveI := AutomorphicForm.t2Space_tensorGL K L A
  exact (isClosed_twistedCentralizer K L A σ δ).isClosedEmbedding_subtypeVal.locallyCompactSpace

end Closed

section Generic

variable {G : Type*} [Group G] [MeasurableSpace G] [MeasurableMul G] [MeasurableInv G]

theorem isMulRightInvariant_of_isInvInvariant (μ : Measure G) [μ.IsMulLeftInvariant] [μ.IsInvInvariant] :
    μ.IsMulRightInvariant := by
  have h : μ.inv.IsMulRightInvariant := inferInstance
  rwa [Measure.inv_eq_self] at h

end Generic

section Model

attribute [local instance 10000] AutomorphicForm.glBorelOf

theorem secondCountableTopology_gl (R : Type) [CommRing R] [TopologicalSpace R]
    [SecondCountableTopology R] : SecondCountableTopology (GL (Fin 2) R) := by
  haveI : SecondCountableTopology (Matrix (Fin 2) (Fin 2) R) :=
    inferInstanceAs (SecondCountableTopology (Fin 2 → Fin 2 → R))
  haveI : SecondCountableTopology (Matrix (Fin 2) (Fin 2) R)ᵐᵒᵖ :=
    MulOpposite.opHomeomorph.symm.secondCountableTopology
  exact Units.isEmbedding_embedProduct.secondCountableTopology

section Scalars
variable {K L : Type} [Field K] [Field L] [Algebra K L]
  {A : Type} [CommRing A] [Algebra K A]

theorem scalar_mul_comm' (c : (L ⊗[K] A)ˣ) (g : GL (Fin 2) (L ⊗[K] A)) :
    Matrix.GeneralLinearGroup.scalar (Fin 2) c * g = g * Matrix.GeneralLinearGroup.scalar (Fin 2) c := by
  refine Units.ext ?_
  show Matrix.scalar (Fin 2) (c : L ⊗[K] A) * (g : Matrix (Fin 2) (Fin 2) (L ⊗[K] A)) =
    (g : Matrix (Fin 2) (Fin 2) (L ⊗[K] A)) * Matrix.scalar (Fin 2) (c : L ⊗[K] A)
  exact (Matrix.scalar_commute (c : L ⊗[K] A) (fun r => Commute.all _ r) _).eq

theorem scalar_includeRight (z : Aˣ) :
    Matrix.GeneralLinearGroup.scalar (Fin 2)
        (Units.map (Algebra.TensorProduct.includeRight : A →ₐ[K] L ⊗[K] A).toRingHom.toMonoidHom z) =
      toTensorGL K L A (Matrix.GeneralLinearGroup.scalar (Fin 2) z) := by
  apply Units.ext; ext i j
  show (Matrix.scalar (Fin 2) _) i j =
    (Algebra.TensorProduct.includeRight : A →ₐ[K] L ⊗[K] A) ((Matrix.scalar (Fin 2) (z : A)) i j)
  rw [Matrix.scalar_apply, Matrix.scalar_apply, Matrix.diagonal_apply, Matrix.diagonal_apply]
  split_ifs
  · rfl
  · exact (map_zero _).symm

theorem toTensorGL_scalar_mul_comm (e : Aˣ) (g : GL (Fin 2) (L ⊗[K] A)) :
    toTensorGL K L A (Matrix.GeneralLinearGroup.scalar (Fin 2) e) * g = g * toTensorGL K L A (Matrix.GeneralLinearGroup.scalar (Fin 2) e) := by
  rw [← scalar_includeRight, scalar_mul_comm']

end Scalars

theorem exists_isTwistedSectionFnOn_conjAe_of_neg
    (c : ℝˣ) (hc : (c : ℝ) < 0)
    (δ y : GL (Fin 2) (ℂ ⊗[ℝ] ℝ))
    (hδ : IsNormConjugator ℝ ℂ ℝ Complex.conjAe (Matrix.GeneralLinearGroup.scalar (Fin 2) c) δ y)
    (τ' : @Measure (twistedCentralizer ℝ ℂ ℝ Complex.conjAe δ) (twistedCentralizerBorel ℝ ℂ ℝ Complex.conjAe δ))
    (hτ' : @Measure.IsHaarMeasure _ _ _ (twistedCentralizerBorel ℝ ℂ ℝ Complex.conjAe δ) τ')
    (φ : GL (Fin 2) (ℂ ⊗[ℝ] ℝ) → ℂ) (hφc : HasCompactSupport φ) :
    ∃ W : GL (Fin 2) (ℂ ⊗[ℝ] ℝ) → ℝ,
      IsTwistedSectionFnOn ℝ ℂ ℝ Complex.conjAe δ τ' φ W ∧ Continuous W := by

  haveI := AutomorphicForm.isTopologicalRing_tensor ℝ ℂ ℝ
  haveI := AutomorphicForm.isTopologicalGroup_tensorGL ℝ ℂ ℝ
  haveI := AutomorphicForm.t2Space_tensorGL ℝ ℂ ℝ
  haveI := AutomorphicForm.locallyCompactSpace_tensorGL ℝ ℂ ℝ
  haveI : SecondCountableTopology (ℂ ⊗[ℝ] ℝ) := Module.Finite.secondCountabletopology ℝ (ℂ ⊗[ℝ] ℝ)
  haveI : SecondCountableTopology (GL (Fin 2) (ℂ ⊗[ℝ] ℝ)) := secondCountableTopology_gl _
  haveI := AutomorphicForm.borelSpace_glBorelOf (ℂ ⊗[ℝ] ℝ)

  set T := twistedCentralizer ℝ ℂ ℝ Complex.conjAe δ with hT
  have hTc : IsClosed (T : Set (GL (Fin 2) (ℂ ⊗[ℝ] ℝ))) := isClosed_twistedCentralizer ℝ ℂ ℝ Complex.conjAe δ
  haveI : LocallyCompactSpace T := locallyCompactSpace_twistedCentralizer ℝ ℂ ℝ Complex.conjAe δ
  letI : MeasurableSpace T := twistedCentralizerBorel ℝ ℂ ℝ Complex.conjAe δ
  haveI : BorelSpace T := ⟨rfl⟩
  haveI : τ'.IsHaarMeasure := hτ'
  haveI : SecondCountableTopology T := TopologicalSpace.Subtype.secondCountableTopology _
  have hι : Topology.IsClosedEmbedding (T.subtype : T → GL (Fin 2) (ℂ ⊗[ℝ] ℝ)) := hTc.isClosedEmbedding_subtypeVal

  obtain ⟨C, hC, hCT, hdec⟩ :=
    AutomorphicForm.exists_isCompact_forall_twistedCentralizer_conjAe_eq_scalar_mul_of_neg c hc δ y hδ
  have hC' : IsCompact ((Subtype.val : T → GL (Fin 2) (ℂ ⊗[ℝ] ℝ)) ⁻¹' C) := hι.isCompact_preimage hC
  haveI : τ'.IsInvInvariant := by
    refine Ws46.InvTC.isInvInvariant_of_isCompact_mul_center ((Subtype.val : T → _) ⁻¹' C) hC' (fun g => ?_) τ'
    obtain ⟨e, k, hk, hgk⟩ := hdec g g.2
    have hkT : k ∈ T := hCT hk
    have hzT : toTensorGL ℝ ℂ ℝ (Matrix.GeneralLinearGroup.scalar (Fin 2) e) ∈ T := by
      have : toTensorGL ℝ ℂ ℝ (Matrix.GeneralLinearGroup.scalar (Fin 2) e) = (g : GL (Fin 2) (ℂ ⊗[ℝ] ℝ)) * k⁻¹ := by
        rw [hgk, mul_inv_cancel_right]
      rw [this]; exact T.mul_mem g.2 (T.inv_mem hkT)
    refine ⟨⟨k, hkT⟩, hk, ⟨toTensorGL ℝ ℂ ℝ (Matrix.GeneralLinearGroup.scalar (Fin 2) e), hzT⟩, ?_, ?_⟩
    · rw [Subgroup.mem_center_iff]; intro u; exact Subtype.ext (toTensorGL_scalar_mul_comm (K := ℝ) (L := ℂ) e (u : GL (Fin 2) (ℂ ⊗[ℝ] ℝ))).symm
    · exact Subtype.ext (by rw [hgk, toTensorGL_scalar_mul_comm (K := ℝ) (L := ℂ)]; rfl)
  haveI : τ'.IsMulRightInvariant := isMulRightInvariant_of_isInvInvariant τ'

  obtain ⟨U₁, hU₁, Ω, hΩ, hprop⟩ :=
    AutomorphicForm.exists_nhds_isCompact_forall_twistedCentralizer_conjAe_mul_mem_of_neg c hc δ y hδ (tsupport φ) hφc

  obtain ⟨w, hwc, hws, hw0, hw1⟩ :=
    MeasureTheory.exists_continuous_hasCompactSupport_forall_integral_comp_mul_eq_one τ' T.subtype hι Ω hΩ
  refine ⟨w, ⟨hw0, hwc.measurable, hws, fun x hx => ?_⟩, hwc⟩
  have hmem : x⁻¹ * ((1 : GL (Fin 2) (ℂ ⊗[ℝ] ℝ)) * δ) * sigmaGL ℝ ℂ ℝ Complex.conjAe x ∈ tsupport φ := by
    rw [one_mul]; exact subset_tsupport _ hx
  obtain ⟨t, ht, d, hd, rfl⟩ := hprop 1 (mem_of_mem_nhds hU₁) T.one_mem x hmem
  have := hw1 ⟨t, ht⟩ d hd
  simpa [mul_assoc] using this

end Model

end Ws46.TsCent2

end

open MeasureTheory AutomorphicForm Topology
open scoped TensorProduct TensorProduct.RightActions

noncomputable section

namespace Ws46
namespace TsCent2Kit

section General

variable {K L : Type} [Field K] [Field L] [Algebra K L] [FiniteDimensional K L]
  {A : Type} [CommRing A] [Algebra K A] [TopologicalSpace A] [IsTopologicalRing A]
  (σ : L ≃ₐ[K] L)

local notation "G" => GL (Fin 2) (L ⊗[K] A)

scoped instance instTopRing : IsTopologicalRing (L ⊗[K] A) := isTopologicalRing_tensor K L A
scoped instance instTopGroup : IsTopologicalGroup (GL (Fin 2) (L ⊗[K] A)) := isTopologicalGroup_tensorGL K L A

end General

section Iso

variable {K L A : Type} [Field K] [Field L] [Algebra K L] [FiniteDimensional K L]
  [CommRing A] [Algebra K A] [TopologicalSpace A] [IsTopologicalRing A] (σ : L ≃ₐ[K] L)
  {K' L' A' : Type} [Field K'] [Field L'] [Algebra K' L'] [FiniteDimensional K' L']
  [CommRing A'] [Algebra K' A'] [TopologicalSpace A'] [IsTopologicalRing A'] (σ' : L' ≃ₐ[K'] L')
  (E : L ⊗[K] A ≃+* L' ⊗[K'] A') (hE : Continuous E) (hE' : Continuous E.symm)
  (hEσ : ∀ z, E (sigmaTensor K L A σ z) = sigmaTensor K' L' A' σ' (E z))

abbrev Ehat (E : L ⊗[K] A ≃+* L' ⊗[K'] A') : GL (Fin 2) (L ⊗[K] A) →* GL (Fin 2) (L' ⊗[K'] A') :=
  Matrix.GeneralLinearGroup.map E.toRingHom

abbrev EhatInv (E : L ⊗[K] A ≃+* L' ⊗[K'] A') : GL (Fin 2) (L' ⊗[K'] A') →* GL (Fin 2) (L ⊗[K] A) :=
  Matrix.GeneralLinearGroup.map E.symm.toRingHom

omit [FiniteDimensional K L] [TopologicalSpace A] [IsTopologicalRing A] [FiniteDimensional K' L']
  [TopologicalSpace A'] [IsTopologicalRing A'] in
theorem EhatInv_Ehat (x : GL (Fin 2) (L ⊗[K] A)) : EhatInv E (Ehat E x) = x := by
  apply Units.ext; ext i j
  show E.symm (E ((x : Matrix (Fin 2) (Fin 2) (L ⊗[K] A)) i j)) = _
  exact E.symm_apply_apply _

omit [FiniteDimensional K L] [TopologicalSpace A] [IsTopologicalRing A] [FiniteDimensional K' L']
  [TopologicalSpace A'] [IsTopologicalRing A'] in
theorem Ehat_EhatInv (x : GL (Fin 2) (L' ⊗[K'] A')) : Ehat E (EhatInv E x) = x := by
  apply Units.ext; ext i j
  show E (E.symm ((x : Matrix (Fin 2) (Fin 2) (L' ⊗[K'] A')) i j)) = _
  exact E.apply_symm_apply _

omit [FiniteDimensional K L] [TopologicalSpace A] [IsTopologicalRing A] [FiniteDimensional K' L']
  [TopologicalSpace A'] [IsTopologicalRing A'] in
include hEσ in
theorem Ehat_sigmaGL (x : GL (Fin 2) (L ⊗[K] A)) :
    Ehat E (sigmaGL K L A σ x) = sigmaGL K' L' A' σ' (Ehat E x) := by
  apply Units.ext; ext i j
  exact hEσ _

include hE in
theorem continuous_Ehat : Continuous (Ehat E : GL (Fin 2) (L ⊗[K] A) → GL (Fin 2) (L' ⊗[K'] A')) := by
  refine Continuous.units_map _ ?_
  change Continuous fun M : Matrix (Fin 2) (Fin 2) (L ⊗[K] A) => M.map E
  exact continuous_id.matrix_map hE

include hE' in
theorem continuous_EhatInv : Continuous (EhatInv E : GL (Fin 2) (L' ⊗[K'] A') → GL (Fin 2) (L ⊗[K] A)) := by
  refine Continuous.units_map _ ?_
  change Continuous fun M : Matrix (Fin 2) (Fin 2) (L' ⊗[K'] A') => M.map E.symm
  exact continuous_id.matrix_map hE'

def EhatHomeo (hE : Continuous E) (hE' : Continuous E.symm) :
    GL (Fin 2) (L ⊗[K] A) ≃ₜ GL (Fin 2) (L' ⊗[K'] A') where
  toFun := Ehat E
  invFun := EhatInv E
  left_inv := EhatInv_Ehat E
  right_inv := Ehat_EhatInv E
  continuous_toFun := continuous_Ehat E hE
  continuous_invFun := continuous_EhatInv E hE'

include hE hE' hEσ in

theorem exists_transport_iso (δ : GL (Fin 2) (L ⊗[K] A))
    (τ' : @Measure (twistedCentralizer K L A σ δ) (twistedCentralizerBorel K L A σ δ))
    (hτ' : @Measure.IsHaarMeasure _ _ _ (twistedCentralizerBorel K L A σ δ) τ') :
    ∃ τ'' : @Measure (twistedCentralizer K' L' A' σ' (Ehat E δ)) (twistedCentralizerBorel K' L' A' σ' (Ehat E δ)),
      @Measure.IsHaarMeasure _ _ _ (twistedCentralizerBorel K' L' A' σ' (Ehat E δ)) τ'' ∧
      ∀ (φ : GL (Fin 2) (L ⊗[K] A) → ℂ) (w : GL (Fin 2) (L' ⊗[K'] A') → ℝ),
        IsTwistedSectionFnOn K' L' A' σ' (Ehat E δ) τ'' (φ ∘ EhatInv E) w →
        IsTwistedSectionFnOn K L A σ δ τ' φ (w ∘ Ehat E) ∧
          (Continuous w → Continuous (w ∘ Ehat E)) := by
  haveI : IsTopologicalRing (L ⊗[K] A) := isTopologicalRing_tensor K L A
  haveI : IsTopologicalRing (L' ⊗[K'] A') := isTopologicalRing_tensor K' L' A'
  haveI : IsTopologicalGroup (GL (Fin 2) (L ⊗[K] A)) := isTopologicalGroup_tensorGL K L A
  haveI : IsTopologicalGroup (GL (Fin 2) (L' ⊗[K'] A')) := isTopologicalGroup_tensorGL K' L' A'
  set δ' := Ehat E δ with hδ'
  letI : MeasurableSpace (twistedCentralizer K L A σ δ) := twistedCentralizerBorel K L A σ δ
  letI : MeasurableSpace (twistedCentralizer K' L' A' σ' δ') := twistedCentralizerBorel K' L' A' σ' δ'
  haveI : BorelSpace (twistedCentralizer K L A σ δ) := ⟨rfl⟩
  haveI : BorelSpace (twistedCentralizer K' L' A' σ' δ') := ⟨rfl⟩
  letI : MeasurableSpace (GL (Fin 2) (L ⊗[K] A)) := glBorelOf (L ⊗[K] A)
  haveI : BorelSpace (GL (Fin 2) (L ⊗[K] A)) := borelSpace_glBorelOf _
  letI : MeasurableSpace (GL (Fin 2) (L' ⊗[K'] A')) := glBorelOf (L' ⊗[K'] A')
  haveI : BorelSpace (GL (Fin 2) (L' ⊗[K'] A')) := borelSpace_glBorelOf _
  haveI : Measure.IsHaarMeasure τ' := hτ'
  have hmem : ∀ t : GL (Fin 2) (L ⊗[K] A), t ∈ twistedCentralizer K L A σ δ →
      Ehat E t ∈ twistedCentralizer K' L' A' σ' δ' := by
    intro t ht
    rw [mem_sigmaCentralizer_iff] at ht ⊢
    rw [hδ', ← Ehat_sigmaGL σ σ' E hEσ, ← map_inv, ← map_mul, ← map_mul, ht]
  have hmem' : ∀ s : GL (Fin 2) (L' ⊗[K'] A'), s ∈ twistedCentralizer K' L' A' σ' δ' →
      EhatInv E s ∈ twistedCentralizer K L A σ δ := by
    intro s hs
    rw [mem_sigmaCentralizer_iff] at hs ⊢
    have h1 : Ehat E (EhatInv E s * δ * (sigmaGL K L A σ (EhatInv E s))⁻¹) = δ' := by
      rw [map_mul, map_mul, map_inv, Ehat_sigmaGL σ σ' E hEσ, Ehat_EhatInv, ← hδ', hs]
    have h2 := congrArg (EhatInv E) h1
    rwa [EhatInv_Ehat, hδ', EhatInv_Ehat] at h2
  let c : twistedCentralizer K L A σ δ ≃ₜ* twistedCentralizer K' L' A' σ' δ' :=
    { toFun := fun t => ⟨Ehat E t, hmem t t.2⟩
      invFun := fun s => ⟨EhatInv E s, hmem' s s.2⟩
      left_inv := fun t => Subtype.ext (EhatInv_Ehat E t)
      right_inv := fun s => Subtype.ext (Ehat_EhatInv E s)
      map_mul' := fun s t => Subtype.ext
        (map_mul (Ehat E) (s : GL (Fin 2) (L ⊗[K] A)) (t : GL (Fin 2) (L ⊗[K] A)))
      continuous_toFun := Continuous.subtype_mk ((continuous_Ehat E hE).comp continuous_subtype_val) _
      continuous_invFun := Continuous.subtype_mk ((continuous_EhatInv E hE').comp continuous_subtype_val) _ }
  have hc_meas : Measurable c := c.continuous.measurable
  refine ⟨Measure.map c τ', ContinuousMulEquiv.isHaarMeasure_map τ' c, fun φ w hw => ⟨?_, fun hwc => ?_⟩⟩
  · refine ⟨fun x => hw.1 _, hw.2.1.comp (continuous_Ehat E hE).measurable, ?_, fun x hx => ?_⟩
    · exact hw.2.2.1.comp_homeomorph (EhatHomeo E hE hE')
    · have hx' : (φ ∘ EhatInv E) ((Ehat E x)⁻¹ * δ' * sigmaGL K' L' A' σ' (Ehat E x)) ≠ 0 := by
        have : (Ehat E x)⁻¹ * δ' * sigmaGL K' L' A' σ' (Ehat E x) = Ehat E (x⁻¹ * δ * sigmaGL K L A σ x) := by
          rw [map_mul, map_mul, map_inv, Ehat_sigmaGL σ σ' E hEσ]
        rw [this, Function.comp_apply, EhatInv_Ehat]
        exact hx
      have key := hw.2.2.2 (Ehat E x) hx'
      rw [MeasureTheory.integral_map hc_meas.aemeasurable] at key
      · convert key using 2
        funext t
        show w (Ehat E ((t : GL (Fin 2) (L ⊗[K] A)) * x)) = w (Ehat E t * Ehat E x)
        rw [map_mul]
      · exact (hw.2.1.comp ((continuous_subtype_val.mul continuous_const).measurable)).aestronglyMeasurable
  · exact hwc.comp (continuous_Ehat E hE)

end Iso

section NormString

variable {K L : Type} [Field K] [Field L] [Algebra K L] [FiniteDimensional K L]
  {A : Type} [CommRing A] [Algebra K A]
  (σ : L ≃ₐ[K] L)

omit [FiniteDimensional K L] in
private theorem _root_.Ws46.TsCent2Kit.includeRight_injective :
    Function.Injective (Algebra.TensorProduct.includeRight : A →ₐ[K] L ⊗[K] A) :=
  Algebra.TensorProduct.includeRight_injective (algebraMap K L).injective

p2m_export "Ws46.TsCent2Kit" "includeRight_injective"

end NormString

section Model

theorem map_scalar {R S : Type*} [CommRing R] [CommRing S] (f : R →+* S) (u : Rˣ) :
    Matrix.GeneralLinearGroup.map f (Matrix.GeneralLinearGroup.scalar (Fin 2) u) =
      Matrix.GeneralLinearGroup.scalar (Fin 2) (Units.map f.toMonoidHom u) := by
  apply Units.ext; ext i j
  show f ((Matrix.scalar (Fin 2) (u : R)) i j) = (Matrix.scalar (Fin 2) _) i j
  rw [Matrix.scalar_apply, Matrix.scalar_apply, Matrix.diagonal_apply, Matrix.diagonal_apply]
  split_ifs
  · rfl
  · exact map_zero _

end Model

section Assembly

variable {K L : Type} [Field K] [Field L] [Algebra K L] [FiniteDimensional K L]
  {A : Type} [CommRing A] [Algebra K A] [TopologicalSpace A] [IsTopologicalRing A]
  (σ : L ≃ₐ[K] L)

end Assembly

section Main

open NumberField

theorem sigma_ne_one {K L : Type} [Field K] [Field L] [Algebra K L] [FiniteDimensional K L] [IsGalois K L]
    (hprime : (Module.finrank K L).Prime) (σ : L ≃ₐ[K] L)
    (hgen : ∀ τ : L ≃ₐ[K] L, τ ∈ Subgroup.zpowers σ) : σ ≠ 1 := by
  intro h
  have hcard : Nat.card (L ≃ₐ[K] L) = Module.finrank K L := IsGalois.card_aut_eq_finrank K L
  have hsub : ∀ τ : L ≃ₐ[K] L, τ = 1 := fun τ => by
    obtain ⟨k, hk⟩ := Subgroup.mem_zpowers_iff.1 (hgen τ)
    rw [← hk, h, one_zpow]
  have h1 : Nat.card (L ≃ₐ[K] L) = 1 :=
    Nat.card_eq_one_iff_unique.2 ⟨⟨fun a b => (hsub a).trans (hsub b).symm⟩, ⟨1⟩⟩
  rw [h1] at hcard
  exact hprime.one_lt.ne hcard

end Main

end Ws46.TsCent2Kit
p2m_reactivate "P2MW.S_AutomorphicForm_exists_isTwistedSectionFnOn_and_continuous_completion_of_not_isSigmaConjugate_scalar_of_finrank_eq_two.Ws46 P2MW.S_AutomorphicForm_exists_isTwistedSectionFnOn_and_continuous_completion_of_not_isSigmaConjugate_scalar_of_finrank_eq_two.Ws46.TsCent2Kit"
p2m_reactivate "P2MW.S_AutomorphicForm_exists_isTwistedSectionFnOn_and_continuous_completion_of_not_isSigmaConjugate_scalar_of_finrank_eq_two.Ws46"

end
p2m_reactivate "P2MW.S_AutomorphicForm_exists_isTwistedSectionFnOn_and_continuous_completion_of_not_isSigmaConjugate_scalar_of_finrank_eq_two.Ws46 P2MW.S_AutomorphicForm_exists_isTwistedSectionFnOn_and_continuous_completion_of_not_isSigmaConjugate_scalar_of_finrank_eq_two.Ws46.TsCent2Kit"

noncomputable section

namespace Ws46
namespace TsCent2

open Ws46.TsCent2Kit NumberField

section NormTransport

variable {K L A : Type} [Field K] [Field L] [Algebra K L]
  [CommRing A] [Algebra K A] (σ : L ≃ₐ[K] L)
  {K' L' A' : Type} [Field K'] [Field L'] [Algebra K' L']
  [CommRing A'] [Algebra K' A'] (σ' : L' ≃ₐ[K'] L')

theorem map_normString' (h : GL (Fin 2) (L ⊗[K] A) →* GL (Fin 2) (L' ⊗[K'] A'))
    (hσ : ∀ g, h (sigmaGL K L A σ g) = sigmaGL K' L' A' σ' (h g))
    (hrank : Module.finrank K L = Module.finrank K' L') (δ : GL (Fin 2) (L ⊗[K] A)) :
    h (normString K L A σ δ) = normString K' L' A' σ' (h δ) := by
  unfold normString
  rw [map_list_prod, List.map_map, hrank]
  congr 1
  refine List.map_congr_left fun i _ => ?_
  have hs : Function.Semiconj (⇑h) (⇑(sigmaGL K L A σ)) (⇑(sigmaGL K' L' A' σ')) := hσ
  exact (hs.iterate_right i) δ

end NormTransport
p2m_reactivate "P2MW.S_AutomorphicForm_exists_isTwistedSectionFnOn_and_continuous_completion_of_not_isSigmaConjugate_scalar_of_finrank_eq_two.Ws46 P2MW.S_AutomorphicForm_exists_isTwistedSectionFnOn_and_continuous_completion_of_not_isSigmaConjugate_scalar_of_finrank_eq_two.Ws46.TsCent2Kit"

section Main2

set_option maxHeartbeats 16000000 in

theorem main2
    (K L : Type) [Field K] [NumberField K] [Field L] [NumberField L] [Algebra K L]
    (h2 : Module.finrank K L = 2) (σ : L ≃ₐ[K] L)
    (hgen : ∀ τ : L ≃ₐ[K] L, τ ∈ Subgroup.zpowers σ)
    (v : InfinitePlace K) (c : (v.Completion)ˣ)
    (δ y : GL (Fin 2) (L ⊗[K] v.Completion))
    (hδ : IsNormConjugator K L v.Completion σ (Matrix.GeneralLinearGroup.scalar (Fin 2) c) δ y)
    (hδq : ∀ z : (L ⊗[K] v.Completion)ˣ,
      ¬ IsSigmaConjugate K L v.Completion σ δ (Matrix.GeneralLinearGroup.scalar (Fin 2) z))
    (τ' : @Measure (twistedCentralizer K L v.Completion σ δ) (twistedCentralizerBorel K L v.Completion σ δ))
    (hτ' : @Measure.IsHaarMeasure _ _ _ (twistedCentralizerBorel K L v.Completion σ δ) τ')
    (φ : GL (Fin 2) (L ⊗[K] v.Completion) → ℂ) (hφ : Continuous φ) (hφc : HasCompactSupport φ) :
    ∃ W : GL (Fin 2) (L ⊗[K] v.Completion) → ℝ,
      IsTwistedSectionFnOn K L v.Completion σ δ τ' φ W ∧ Continuous W := by
  haveI : FiniteDimensional K L := Module.finite_of_finrank_pos (by rw [h2]; exact two_pos)
  haveI : Algebra.IsQuadraticExtension K L := ⟨h2⟩
  haveI : IsGalois K L := inferInstance
  have hprime : (Module.finrank K L).Prime := by rw [h2]; exact Nat.prime_two
  have hσ1 : σ ≠ 1 := sigma_ne_one hprime σ hgen

  obtain ⟨w, rfl⟩ := NumberField.InfinitePlace.comap_surjective (k := K) (K := L) v
  by_cases hun : w.IsUnramified K
  ·
    obtain ⟨ι⟩ := NumberField.InfinitePlace.nonempty_algHom_completion_of_isUnramified K L
      (w.comap (algebraMap K L)) w rfl hun
    obtain ⟨z, hz⟩ :=
      AutomorphicForm.exists_isSigmaConjugate_scalar_of_isNormConjugator_scalar_of_algHom_of_prime
        K L hprime σ hσ1 _ ι c δ y hδ
    exact absurd hz (hδq z)
  ·
    obtain ⟨e, E, he, he', hE, hE', hEσ, hEι, hErid, heK⟩ :=
      AutomorphicForm.exists_ringEquiv_tensor_completion_complex_of_isRamified K L h2 σ hσ1 w hun
    obtain ⟨τ₂, hτ₂, htr₂⟩ := exists_transport_iso σ Complex.conjAe E hE hE' hEσ δ τ' hτ'

    set c' : ℝˣ := Units.map e.toRingHom.toMonoidHom c with hc'
    have hEσ' : ∀ g, Ehat E (sigmaGL K L _ σ g) = sigmaGL ℝ ℂ ℝ Complex.conjAe (Ehat E g) :=
      fun g => Ehat_sigmaGL σ Complex.conjAe E hEσ g
    have hrank : Module.finrank K L = Module.finrank ℝ ℂ := by rw [h2, Complex.finrank_real_complex]
    have hδ' : IsNormConjugator ℝ ℂ ℝ Complex.conjAe (Matrix.GeneralLinearGroup.scalar (Fin 2) c') (Ehat E δ) (Ehat E y) := by
      unfold IsNormConjugator at hδ ⊢
      have h1 := congrArg (Ehat E) hδ
      rw [map_mul, map_mul, map_inv, map_normString' σ Complex.conjAe (Ehat E) hEσ' hrank] at h1
      rw [← h1, hc', ← map_scalar, ← hEι]

    have hq' : ¬ ∃ z : (ℂ ⊗[ℝ] ℝ)ˣ, IsSigmaConjugate ℝ ℂ ℝ Complex.conjAe (Ehat E δ) (Matrix.GeneralLinearGroup.scalar (Fin 2) z) := by
      rintro ⟨z, x, hx⟩
      apply hδq (Units.map E.symm.toRingHom.toMonoidHom z)
      refine ⟨EhatInv E x, ?_⟩
      have h1 := congrArg (EhatInv E) hx
      rw [map_mul, map_mul, map_inv, EhatInv_Ehat] at h1
      have hσi : EhatInv E (sigmaGL ℝ ℂ ℝ Complex.conjAe x) = sigmaGL K L _ σ (EhatInv E x) := by
        have := (hEσ' (EhatInv E x)).symm
        rw [Ehat_EhatInv] at this
        rw [this, EhatInv_Ehat]
      rw [hσi] at h1
      rw [← h1]
      exact (map_scalar E.symm.toRingHom z).symm
    have hc'neg : (c' : ℝ) < 0 := by
      have hiff := AutomorphicForm.exists_isSigmaConjugate_scalar_conjAe_iff_pos_of_isNormConjugator_scalar
        c' (Ehat E δ) (Ehat E y) hδ'
      have hle : ¬ (0 < (c' : ℝ)) := fun h => hq' (hiff.2 h)
      exact lt_of_le_of_ne (not_lt.1 hle) c'.ne_zero

    have hφ' : HasCompactSupport (φ ∘ EhatInv E) := hφc.comp_homeomorph (EhatHomeo E hE hE').symm
    obtain ⟨w₀, hw₀, hw₀c⟩ :=
      exists_isTwistedSectionFnOn_conjAe_of_neg c' hc'neg (Ehat E δ) (Ehat E y) hδ' τ₂ hτ₂ (φ ∘ EhatInv E) hφ'
    obtain ⟨hw, hwc⟩ := htr₂ φ w₀ hw₀
    exact ⟨_, hw, hwc hw₀c⟩

end Main2
p2m_reactivate "P2MW.S_AutomorphicForm_exists_isTwistedSectionFnOn_and_continuous_completion_of_not_isSigmaConjugate_scalar_of_finrank_eq_two.Ws46 P2MW.S_AutomorphicForm_exists_isTwistedSectionFnOn_and_continuous_completion_of_not_isSigmaConjugate_scalar_of_finrank_eq_two.Ws46.TsCent2Kit"

end Ws46.TsCent2
p2m_reactivate "P2MW.S_AutomorphicForm_exists_isTwistedSectionFnOn_and_continuous_completion_of_not_isSigmaConjugate_scalar_of_finrank_eq_two.Ws46 P2MW.S_AutomorphicForm_exists_isTwistedSectionFnOn_and_continuous_completion_of_not_isSigmaConjugate_scalar_of_finrank_eq_two.Ws46.TsCent2Kit"
p2m_reactivate "P2MW.S_AutomorphicForm_exists_isTwistedSectionFnOn_and_continuous_completion_of_not_isSigmaConjugate_scalar_of_finrank_eq_two.Ws46 P2MW.S_AutomorphicForm_exists_isTwistedSectionFnOn_and_continuous_completion_of_not_isSigmaConjugate_scalar_of_finrank_eq_two.Ws46.TsCent2Kit"

end
p2m_reactivate "P2MW.S_AutomorphicForm_exists_isTwistedSectionFnOn_and_continuous_completion_of_not_isSigmaConjugate_scalar_of_finrank_eq_two.Ws46 P2MW.S_AutomorphicForm_exists_isTwistedSectionFnOn_and_continuous_completion_of_not_isSigmaConjugate_scalar_of_finrank_eq_two.Ws46.TsCent2Kit"

open MeasureTheory NumberField AutomorphicForm
open scoped TensorProduct TensorProduct.RightActions

theorem solution
    (K L : Type) [Field K] [NumberField K] [Field L] [NumberField L] [Algebra K L]
    (h2 : Module.finrank K L = 2) (σ : L ≃ₐ[K] L)
    (hgen : ∀ τ : L ≃ₐ[K] L, τ ∈ Subgroup.zpowers σ)
    (v : InfinitePlace K) (c : (v.Completion)ˣ)
    (δ y : GL (Fin 2) (L ⊗[K] v.Completion))
    (hδ : IsNormConjugator K L v.Completion σ (Matrix.GeneralLinearGroup.scalar (Fin 2) c) δ y)
    (hδq : ∀ z : (L ⊗[K] v.Completion)ˣ,
      ¬ IsSigmaConjugate K L v.Completion σ δ (Matrix.GeneralLinearGroup.scalar (Fin 2) z))
    (τ' : @Measure (twistedCentralizer K L v.Completion σ δ) (twistedCentralizerBorel K L v.Completion σ δ))
    (hτ' : @Measure.IsHaarMeasure _ _ _ (twistedCentralizerBorel K L v.Completion σ δ) τ')
    (φ : GL (Fin 2) (L ⊗[K] v.Completion) → ℂ) (hφ : Continuous φ) (hφc : HasCompactSupport φ) :
    ∃ W : GL (Fin 2) (L ⊗[K] v.Completion) → ℝ,
      IsTwistedSectionFnOn K L v.Completion σ δ τ' φ W ∧ Continuous W :=
  Ws46.TsCent2.main2 K L h2 σ hgen v c δ y hδ hδq τ' hτ' φ hφ hφc
