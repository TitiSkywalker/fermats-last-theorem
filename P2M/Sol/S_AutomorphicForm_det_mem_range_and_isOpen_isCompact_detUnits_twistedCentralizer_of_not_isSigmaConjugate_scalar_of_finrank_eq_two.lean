module
public import Mathlib
public import Definitions.Def_AutomorphicForm_TwistedOrbital
public import Theorems.Thm_AutomorphicForm_exists_isCompact_forall_twistedCentralizer_eq_scalar_mul_of_not_isSigmaConjugate_scalar_of_finrank_eq_two
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_AutomorphicForm_det_mem_range_and_isOpen_isCompact_detUnits_twistedCentralizer_of_not_isSigmaConjugate_scalar_of_finrank_eq_two

set_option autoImplicit false
set_option linter.unusedSectionVars false
set_option linter.unusedVariables false

open MeasureTheory TopologicalSpace Topology Filter Set MulAction
open scoped TensorProduct TensorProduct.RightActions Pointwise

noncomputable section

namespace P2mFinUnits

section Algebra

variable {A : Type*} [CommRing A]

end Algebra

section Twist

variable (K L : Type) [Field K] [Field L] [Algebra K L] (A : Type) [CommRing A] [Algebra K A]
  (σ : L ≃ₐ[K] L)

local notation "sT" => AutomorphicForm.sigmaTensor K L A σ
local notation "sG" => AutomorphicForm.sigmaGL K L A σ
local notation "ι" => AutomorphicForm.toTensorGL K L A
local notation "incl" => (Algebra.TensorProduct.includeRight : A →ₐ[K] L ⊗[K] A)

theorem sigmaTensor_tmul (l : L) (a : A) : sT (l ⊗ₜ[K] a) = σ l ⊗ₜ[K] a := by
  simp [AutomorphicForm.sigmaTensor]

theorem sigmaGL_apply (g : GL (Fin 2) (L ⊗[K] A)) (i j : Fin 2) :
    ((sG g : GL (Fin 2) (L ⊗[K] A)) : Matrix (Fin 2) (Fin 2) (L ⊗[K] A)) i j =
      sT ((g : Matrix (Fin 2) (Fin 2) (L ⊗[K] A)) i j) :=
  Matrix.GeneralLinearGroup.map_apply _ _ _ _

theorem coe_sigmaGL (g : GL (Fin 2) (L ⊗[K] A)) :
    ((sG g : GL (Fin 2) (L ⊗[K] A)) : Matrix (Fin 2) (Fin 2) (L ⊗[K] A)) =
      (g : Matrix (Fin 2) (Fin 2) (L ⊗[K] A)).map sT := by
  ext i j
  exact sigmaGL_apply K L A σ g i j

theorem coe_toTensorGL (γ : GL (Fin 2) A) :
    ((ι γ : GL (Fin 2) (L ⊗[K] A)) : Matrix (Fin 2) (Fin 2) (L ⊗[K] A)) =
      (γ : Matrix (Fin 2) (Fin 2) A).map incl := rfl

theorem det_toTensorGL (γ : GL (Fin 2) A) :
    ((ι γ : GL (Fin 2) (L ⊗[K] A)) : Matrix (Fin 2) (Fin 2) (L ⊗[K] A)).det =
      incl (γ : Matrix (Fin 2) (Fin 2) A).det := by
  rw [coe_toTensorGL, Matrix.det_fin_two, Matrix.det_fin_two]
  simp only [Matrix.map_apply, map_sub, map_mul]

theorem det_sigmaGL (g : GL (Fin 2) (L ⊗[K] A)) :
    ((sG g : GL (Fin 2) (L ⊗[K] A)) : Matrix (Fin 2) (Fin 2) (L ⊗[K] A)).det =
      sT (g : Matrix (Fin 2) (Fin 2) (L ⊗[K] A)).det := by
  rw [coe_sigmaGL, Matrix.det_fin_two, Matrix.det_fin_two]
  simp only [Matrix.map_apply, map_sub, map_mul]

variable (h2 : Module.finrank K L = 2) (hσ : ∀ l : L, σ (σ l) = l)
include h2 hσ

end Twist

section Injective

variable (K L : Type) [Field K] [Field L] [Algebra K L] (A : Type) [CommRing A] [Algebra K A]

private theorem _root_.P2mFinUnits.includeRight_injective :
    Function.Injective (Algebra.TensorProduct.includeRight : A →ₐ[K] L ⊗[K] A) :=
  Algebra.TensorProduct.includeRight_injective (algebraMap K L).injective

p2m_export "P2mFinUnits" "includeRight_injective"

end Injective

section Galois

variable (K L : Type) [Field K] [CharZero K] [Field L] [Algebra K L]

theorem sigma_involutive_and_ne_one (h2 : Module.finrank K L = 2) (σ : L ≃ₐ[K] L)
    (hgen : ∀ τ : L ≃ₐ[K] L, τ ∈ Subgroup.zpowers σ) :
    (∀ l : L, σ (σ l) = l) ∧ ∃ ℓ : L, σ ℓ ≠ ℓ := by
  haveI : FiniteDimensional K L := Module.finite_of_finrank_eq_succ h2
  haveI : Algebra.IsQuadraticExtension K L := { finrank_eq_two' := h2 }
  haveI : IsGalois K L := inferInstance
  have hcard : Nat.card (L ≃ₐ[K] L) = 2 := (IsGalois.card_aut_eq_finrank K L).trans h2
  refine ⟨fun l => ?_, ?_⟩
  · have hpow : σ ^ 2 = 1 := by rw [← hcard]; exact pow_card_eq_one'
    have := AlgEquiv.congr_fun hpow l
    rwa [pow_two, AlgEquiv.mul_apply] at this
  · by_contra h
    push Not at h
    have hσ1 : σ = 1 := AlgEquiv.ext h
    have hall : ∀ τ : L ≃ₐ[K] L, τ = 1 := fun τ => by
      obtain ⟨k, hk⟩ := Subgroup.mem_zpowers_iff.mp (hgen τ)
      rw [← hk, hσ1, one_zpow]
    have h1 : Nat.card (L ≃ₐ[K] L) = 1 :=
      Nat.card_eq_one_iff_unique.mpr ⟨⟨fun a b => (hall a).trans (hall b).symm⟩, ⟨1⟩⟩
    omega

theorem exists_algebraMap_eq_of_fixed (h2 : Module.finrank K L = 2) (σ : L ≃ₐ[K] L)
    (hgen : ∀ τ : L ≃ₐ[K] L, τ ∈ Subgroup.zpowers σ) {l : L} (hl : σ l = l) :
    ∃ k : K, algebraMap K L k = l := by
  haveI : FiniteDimensional K L := Module.finite_of_finrank_eq_succ h2
  haveI : Algebra.IsQuadraticExtension K L := { finrank_eq_two' := h2 }
  haveI : IsGalois K L := inferInstance
  have hzpow : ∀ k : ℤ, (σ ^ k) l = l := by
    intro k
    induction k using Int.induction_on with
    | zero => simp
    | succ k ih => rw [zpow_add_one, AlgEquiv.mul_apply, hl, ih]
    | pred k ih =>
        have hinv : σ⁻¹ l = l := by
          rw [AlgEquiv.aut_inv]
          conv_lhs => rw [← hl]
          exact σ.symm_apply_apply l
        rw [zpow_sub_one, AlgEquiv.mul_apply, hinv, ih]
  have hfix : ∀ f : L ≃ₐ[K] L, f l = l := fun f => by
    obtain ⟨k, hk⟩ := Subgroup.mem_zpowers_iff.mp (hgen f)
    rw [← hk]
    exact hzpow k
  exact (IsGalois.mem_range_algebraMap_iff_fixed l).mpr hfix

variable (A : Type) [CommRing A] [Algebra K A]

theorem exists_one_tmul_of_sigmaTensor_eq (h2 : Module.finrank K L = 2) (σ : L ≃ₐ[K] L)
    (hgen : ∀ τ : L ≃ₐ[K] L, τ ∈ Subgroup.zpowers σ) {b : L ⊗[K] A}
    (hb : AutomorphicForm.sigmaTensor K L A σ b = b) : ∃ a : A, b = (1 : L) ⊗ₜ[K] a := by

  have hsym : ∀ b : L ⊗[K] A, ∃ a : A, b + AutomorphicForm.sigmaTensor K L A σ b = (1 : L) ⊗ₜ[K] a := by
    intro b
    induction b using TensorProduct.induction_on with
    | zero => exact ⟨0, by simp⟩
    | tmul l a =>
        obtain ⟨k, hk⟩ := exists_algebraMap_eq_of_fixed K L h2 σ hgen (l := l + σ l)
          (by rw [map_add, (sigma_involutive_and_ne_one K L h2 σ hgen).1 l, add_comm])
        refine ⟨k • a, ?_⟩
        rw [sigmaTensor_tmul, ← TensorProduct.add_tmul, ← hk, Algebra.algebraMap_eq_smul_one,
          TensorProduct.smul_tmul]
    | add x y hx hy =>
        obtain ⟨a, ha⟩ := hx
        obtain ⟨a', ha'⟩ := hy
        refine ⟨a + a', ?_⟩
        rw [map_add, TensorProduct.tmul_add, ← ha, ← ha']
        abel
  obtain ⟨a, ha⟩ := hsym b
  rw [hb, ← two_smul K b] at ha
  refine ⟨(2 : K)⁻¹ • a, ?_⟩
  rw [← TensorProduct.smul_tmul, ← TensorProduct.smul_tmul', ← ha, smul_smul,
    inv_mul_cancel₀ (two_ne_zero : (2 : K) ≠ 0), one_smul]

end Galois

section Torus

variable (K L : Type) [Field K] [CharZero K] [Field L] [Algebra K L]
  (A : Type) [Field A] [Algebra K A]
  (h2 : Module.finrank K L = 2) (σ : L ≃ₐ[K] L) (hgen : ∀ τ : L ≃ₐ[K] L, τ ∈ Subgroup.zpowers σ)

local notation "sG" => AutomorphicForm.sigmaGL K L A σ
local notation "ι" => AutomorphicForm.toTensorGL K L A
local notation "Nm" => AutomorphicForm.normString K L A σ

include h2 hgen

end Torus

section Topology

variable (A : Type) [CommRing A] [TopologicalSpace A] [IsTopologicalRing A]

private theorem t2Space_GL [T2Space A] : T2Space (GL (Fin 2) A) := by
  haveI : T2Space (Matrix (Fin 2) (Fin 2) A) := inferInstanceAs (T2Space (Fin 2 → Fin 2 → A))
  exact Units.isEmbedding_embedProduct.t2Space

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

theorem continuous_toTensorGL : Continuous (AutomorphicForm.toTensorGL K L A) := by
  haveI := AutomorphicForm.isTopologicalRing_tensor K L A
  have hincl : Continuous
      ((Algebra.TensorProduct.includeRight : A →ₐ[K] L ⊗[K] A).toRingHom) := by
    have h := IsModuleTopology.continuous_of_linearMap (Algebra.linearMap A (L ⊗[K] A))
    exact h
  refine Continuous.units_map _ ?_
  exact continuous_id.matrix_map hincl

theorem isClosed_twistedCentralizer [T2Space A] (σ : L ≃ₐ[K] L) (δ : GL (Fin 2) (L ⊗[K] A)) :
    IsClosed ((AutomorphicForm.twistedCentralizer K L A σ δ : Subgroup (GL (Fin 2) (L ⊗[K] A))) :
      Set (GL (Fin 2) (L ⊗[K] A))) := by
  haveI := AutomorphicForm.isTopologicalGroup_tensorGL K L A
  haveI := AutomorphicForm.t2Space_tensorGL K L A
  have hc : Continuous fun t : GL (Fin 2) (L ⊗[K] A) =>
      t * δ * (AutomorphicForm.sigmaGL K L A σ t)⁻¹ :=
    (continuous_id.mul continuous_const).mul (continuous_sigmaGL K L A σ).inv
  have : ((AutomorphicForm.twistedCentralizer K L A σ δ : Subgroup (GL (Fin 2) (L ⊗[K] A))) :
      Set (GL (Fin 2) (L ⊗[K] A))) =
      (fun t : GL (Fin 2) (L ⊗[K] A) => t * δ * (AutomorphicForm.sigmaGL K L A σ t)⁻¹) ⁻¹' {δ} := by
    ext t
    exact AutomorphicForm.mem_sigmaCentralizer_iff
  rw [this]
  exact (isClosed_singleton).preimage hc

end TensorTopology

section Retraction

variable (K L : Type) [Field K] [Field L] [Algebra K L] [FiniteDimensional K L]
  (A : Type) [CommRing A] [Algebra K A] [TopologicalSpace A] [IsTopologicalRing A]

theorem exists_linearMap_map_one : ∃ f : L →ₗ[K] K, f 1 = 1 := by
  obtain ⟨g, hg⟩ := LinearMap.exists_leftInverse_of_injective (Algebra.linearMap K L)
    (LinearMap.ker_eq_bot.mpr (algebraMap K L).injective)
  refine ⟨g, ?_⟩
  have := congrArg (fun φ : K →ₗ[K] K => φ 1) hg
  simpa using this

theorem smul_tmul_right (x : A) (l : L) (a : A) : x • (l ⊗ₜ[K] a : L ⊗[K] A) = l ⊗ₜ[K] (x * a) := by
  simp only [TensorProduct.RightActions.smul_def, TensorProduct.comm_tmul]
  rw [TensorProduct.smul_tmul']
  simp only [smul_eq_mul, TensorProduct.comm_symm_tmul]

theorem exists_continuous_retraction :
    ∃ r : L ⊗[K] A → A, Continuous r ∧ ∀ a : A, r ((1 : L) ⊗ₜ[K] a) = a := by
  haveI := AutomorphicForm.isTopologicalRing_tensor K L A
  obtain ⟨f, hf⟩ := exists_linearMap_map_one K L

  let B : L →ₗ[K] A →ₗ[K] A := (LinearMap.lsmul K A).comp f
  let r₀ : L ⊗[K] A →ₗ[K] A := TensorProduct.lift B
  have hr₀ : ∀ (l : L) (a : A), r₀ (l ⊗ₜ[K] a) = f l • a := fun l a => by
    simp [r₀, B, TensorProduct.lift.tmul]

  let rA : L ⊗[K] A →ₗ[A] A :=
    { toFun := r₀
      map_add' := fun x y => map_add r₀ x y
      map_smul' := fun x z => by
        rw [RingHom.id_apply]
        induction z with
        | zero => simp
        | tmul l a =>
          rw [smul_tmul_right K L A, hr₀, hr₀]
          simp only [Algebra.smul_def, Algebra.algebraMap_self, RingHom.id_apply]
          ring
        | add y y' hy hy' => simp only [smul_add, map_add, hy, hy'] }
  refine ⟨r₀, ?_, fun a => ?_⟩
  · exact (IsModuleTopology.continuous_of_linearMap rA : Continuous rA)
  · rw [hr₀, hf, one_smul]

end Retraction

section Units

open NumberField IsDedekindDomain AutomorphicForm

variable (K L : Type) [Field K] [NumberField K] [Field L] [NumberField L] [Algebra K L]
  (σ : L ≃ₐ[K] L) (v : HeightOneSpectrum (𝓞 K))

local notation "F" => HeightOneSpectrum.adicCompletion K v
local notation "E" => L ⊗[K] HeightOneSpectrum.adicCompletion K v
local notation "GE" => GL (Fin 2) (L ⊗[K] HeightOneSpectrum.adicCompletion K v)
local notation "incl" => (Algebra.TensorProduct.includeRight : HeightOneSpectrum.adicCompletion K v →ₐ[K] L ⊗[K] HeightOneSpectrum.adicCompletion K v)

theorem exists_det_eq_map (h2 : Module.finrank K L = 2) (hgen : ∀ τ : L ≃ₐ[K] L, τ ∈ Subgroup.zpowers σ)
    (δ t : GE) (ht : t ∈ twistedCentralizer K L F σ δ) :
    ∃ s : Fˣ, Matrix.GeneralLinearGroup.det t = Units.map (incl).toRingHom.toMonoidHom s := by

  have h1 : t * δ * (sigmaGL K L F σ t)⁻¹ = δ := mem_sigmaCentralizer_iff.mp ht
  have h2' : Matrix.GeneralLinearGroup.det t = Matrix.GeneralLinearGroup.det (sigmaGL K L F σ t) := by
    have := congrArg Matrix.GeneralLinearGroup.det h1
    rw [map_mul, map_mul, map_inv] at this

    have h3 := mul_inv_eq_iff_eq_mul.mp this
    rw [mul_comm (Matrix.GeneralLinearGroup.det δ)] at h3
    exact mul_right_cancel h3
  have hfix : sigmaTensor K L F σ ((t : Matrix (Fin 2) (Fin 2) E).det) = (t : Matrix (Fin 2) (Fin 2) E).det := by
    have := congrArg (fun u : (E)ˣ => (u : E)) h2'
    simp only [Matrix.GeneralLinearGroup.val_det_apply] at this
    rw [det_sigmaGL] at this
    exact this.symm
  obtain ⟨a, ha⟩ := exists_one_tmul_of_sigmaTensor_eq K L F h2 σ hgen hfix
  have ha0 : a ≠ 0 := by
    intro h0
    have hu : IsUnit ((t : Matrix (Fin 2) (Fin 2) E).det) := (Matrix.isUnit_iff_isUnit_det _).mp t.isUnit
    rw [ha, h0, TensorProduct.tmul_zero] at hu
    haveI : Nontrivial E := ⟨⟨(1 : L) ⊗ₜ[K] (0 : F), (1 : L) ⊗ₜ[K] (1 : F), fun h =>
      zero_ne_one ((includeRight_injective K L F) h)⟩⟩
    exact not_isUnit_zero hu
  refine ⟨Units.mk0 a ha0, Units.ext ?_⟩
  simp only [Matrix.GeneralLinearGroup.val_det_apply, MonoidHom.coe_coe, RingHom.coe_coe,
    Units.val_mk0]
  exact ha

end Units

section Main

open NumberField IsDedekindDomain AutomorphicForm

theorem continuous_glScalar (F₀ : Type) [CommRing F₀] [TopologicalSpace F₀] [IsTopologicalRing F₀] :
    Continuous (Matrix.GeneralLinearGroup.scalar (Fin 2) : F₀ˣ → GL (Fin 2) F₀) := by
  unfold Matrix.GeneralLinearGroup.scalar
  refine Continuous.units_map _ ?_
  show Continuous fun a : F₀ => Matrix.scalar (Fin 2) a
  simp_rw [Matrix.scalar_apply]
  exact (continuous_pi fun _ => continuous_id).matrix_diagonal

theorem det_coe_glScalar (F₀ : Type) [CommRing F₀] (e : F₀ˣ) :
    ((Matrix.GeneralLinearGroup.scalar (Fin 2) e : GL (Fin 2) F₀) : Matrix (Fin 2) (Fin 2) F₀).det = (e : F₀) ^ 2 := by
  have h : ((Matrix.GeneralLinearGroup.scalar (Fin 2) e : GL (Fin 2) F₀) : Matrix (Fin 2) (Fin 2) F₀) =
      Matrix.diagonal fun _ => (e : F₀) := by
    ext i j
    simp [Matrix.scalar_apply]
  rw [h, Matrix.det_diagonal, Fin.prod_univ_two, pow_two]

set_option maxHeartbeats 6400000 in
theorem main
    (K L : Type) [Field K] [NumberField K] [Field L] [NumberField L] [Algebra K L]
    (h2 : Module.finrank K L = 2) (σ : L ≃ₐ[K] L)
    (hgen : ∀ τ : L ≃ₐ[K] L, τ ∈ Subgroup.zpowers σ)
    (v : HeightOneSpectrum (𝓞 K))
    (c : (v.adicCompletion K)ˣ)
    (δ : GL (Fin 2) (L ⊗[K] v.adicCompletion K))
    (hδ : AutomorphicForm.IsNormOf K L (v.adicCompletion K) σ (Matrix.GeneralLinearGroup.scalar (Fin 2) c) δ)
    (hδq : ∀ z : (L ⊗[K] v.adicCompletion K)ˣ,
      ¬ AutomorphicForm.IsSigmaConjugate K L (v.adicCompletion K) σ δ (Matrix.GeneralLinearGroup.scalar (Fin 2) z)) :
    (∀ t ∈ AutomorphicForm.twistedCentralizer K L (v.adicCompletion K) σ δ,
      ∃ s : (v.adicCompletion K)ˣ, Matrix.GeneralLinearGroup.det t =
        Units.map (Algebra.TensorProduct.includeRight : v.adicCompletion K →ₐ[K] L ⊗[K] v.adicCompletion K).toRingHom.toMonoidHom s) ∧
    IsOpen {t : ↥(AutomorphicForm.twistedCentralizer K L (v.adicCompletion K) σ δ) | ∃ s : (v.adicCompletion K)ˣ, Valued.v (s : v.adicCompletion K) = 1 ∧
        Matrix.GeneralLinearGroup.det (t : GL (Fin 2) (L ⊗[K] v.adicCompletion K)) =
          Units.map (Algebra.TensorProduct.includeRight :
            v.adicCompletion K →ₐ[K] L ⊗[K] v.adicCompletion K).toRingHom.toMonoidHom s} ∧
    IsCompact {t : ↥(AutomorphicForm.twistedCentralizer K L (v.adicCompletion K) σ δ) | ∃ s : (v.adicCompletion K)ˣ, Valued.v (s : v.adicCompletion K) = 1 ∧
        Matrix.GeneralLinearGroup.det (t : GL (Fin 2) (L ⊗[K] v.adicCompletion K)) =
          Units.map (Algebra.TensorProduct.includeRight :
            v.adicCompletion K →ₐ[K] L ⊗[K] v.adicCompletion K).toRingHom.toMonoidHom s} := by
  haveI := isTopologicalRing_tensor K L (v.adicCompletion K)
  haveI := isTopologicalGroup_tensorGL K L (v.adicCompletion K)
  haveI := t2Space_tensorGL K L (v.adicCompletion K)
  haveI := locallyCompactSpace_tensorGL K L (v.adicCompletion K)

  have hdet : ∀ t ∈ twistedCentralizer K L (v.adicCompletion K) σ δ, ∃ s : (v.adicCompletion K)ˣ,
      Matrix.GeneralLinearGroup.det t =
        Units.map (Algebra.TensorProduct.includeRight : v.adicCompletion K →ₐ[K] L ⊗[K] v.adicCompletion K).toRingHom.toMonoidHom s :=
    fun t ht => exists_det_eq_map K L σ v h2 hgen δ t ht
  refine ⟨hdet, ?_⟩

  obtain ⟨r, hrc, hr1⟩ := exists_continuous_retraction K L (v.adicCompletion K)
  have hdval : ∀ (t : GL (Fin 2) (L ⊗[K] v.adicCompletion K)) (s : (v.adicCompletion K)ˣ),
      Matrix.GeneralLinearGroup.det t =
        Units.map (Algebra.TensorProduct.includeRight : v.adicCompletion K →ₐ[K] L ⊗[K] v.adicCompletion K).toRingHom.toMonoidHom s →
      r ((t : Matrix (Fin 2) (Fin 2) (L ⊗[K] v.adicCompletion K)).det) = (s : v.adicCompletion K) := by
    intro t s h
    have h' := congrArg (fun u : (L ⊗[K] v.adicCompletion K)ˣ => (u : L ⊗[K] v.adicCompletion K)) h
    simp only [Matrix.GeneralLinearGroup.val_det_apply, Units.coe_map, MonoidHom.coe_coe] at h'
    rw [h']
    exact hr1 s

  have hn1 : ∀ s : v.adicCompletion K, ‖s‖ = 1 ↔ Valued.v s = 1 := by
    intro s
    constructor
    · intro h
      exact le_antisymm (Valued.toNormedField.norm_le_one_iff.mp h.le) (Valued.toNormedField.one_le_norm_iff.mp h.ge)
    · intro h
      exact le_antisymm (Valued.toNormedField.norm_le_one_iff.mpr h.le) (Valued.toNormedField.one_le_norm_iff.mpr h.ge)
  set d : ↥(twistedCentralizer K L (v.adicCompletion K) σ δ) → v.adicCompletion K :=
    fun t => r (((t : GL (Fin 2) (L ⊗[K] v.adicCompletion K)) : Matrix (Fin 2) (Fin 2) (L ⊗[K] v.adicCompletion K)).det) with hd
  have hdc : Continuous d :=
    hrc.comp ((Units.continuous_val.comp continuous_subtype_val).matrix_det)
  have hU : {t : ↥(twistedCentralizer K L (v.adicCompletion K) σ δ) | ∃ s : (v.adicCompletion K)ˣ,
        Valued.v (s : v.adicCompletion K) = 1 ∧
        Matrix.GeneralLinearGroup.det (t : GL (Fin 2) (L ⊗[K] v.adicCompletion K)) =
          Units.map (Algebra.TensorProduct.includeRight :
            v.adicCompletion K →ₐ[K] L ⊗[K] v.adicCompletion K).toRingHom.toMonoidHom s} = d ⁻¹' Metric.sphere 0 1 := by
    ext t
    simp only [Set.mem_setOf_eq, Set.mem_preimage, mem_sphere_iff_norm, sub_zero]
    constructor
    · rintro ⟨s, hs, h⟩
      rw [hd]; dsimp only
      rw [hdval _ _ h]
      exact (hn1 s).mpr hs
    · intro h
      obtain ⟨s, hs⟩ := hdet t t.2
      refine ⟨s, ?_, hs⟩
      rw [← hn1, ← hdval _ _ hs]
      exact h
  have hsph : IsClopen (Metric.sphere (0 : v.adicCompletion K) 1) := IsUltrametricDist.isClopen_sphere _ one_ne_zero
  refine ⟨?_, ?_⟩
  · rw [hU]; exact hsph.isOpen.preimage hdc

  obtain ⟨C, hCc, hCT, hdecomp⟩ :=
    exists_isCompact_forall_twistedCentralizer_eq_scalar_mul_of_not_isSigmaConjugate_scalar_of_finrank_eq_two
      K L h2 σ hgen v c δ hδ hδq
  have h1T : (1 : GL (Fin 2) (L ⊗[K] v.adicCompletion K)) ∈ twistedCentralizer K L (v.adicCompletion K) σ δ := one_mem _
  obtain ⟨e1, k1, hk1C, -⟩ := hdecomp 1 h1T
  have hCne : C.Nonempty := ⟨k1, hk1C⟩
  set g : GL (Fin 2) (L ⊗[K] v.adicCompletion K) → ℝ :=
    fun k => ‖r ((k : Matrix (Fin 2) (Fin 2) (L ⊗[K] v.adicCompletion K)).det)‖ with hg
  have hgc : Continuous g := (hrc.comp (Units.continuous_val.matrix_det)).norm
  obtain ⟨kmin, hkminC, hmin⟩ := hCc.exists_isMinOn hCne hgc.continuousOn
  obtain ⟨kmax, hkmaxC, hmax⟩ := hCc.exists_isMaxOn hCne hgc.continuousOn
  have hgpos : ∀ k ∈ C, 0 < g k := by
    intro k hk
    obtain ⟨sk, hsk⟩ := hdet k (hCT hk)
    show 0 < ‖r ((k : Matrix (Fin 2) (Fin 2) (L ⊗[K] v.adicCompletion K)).det)‖
    rw [hdval _ _ hsk, norm_pos_iff]
    exact sk.ne_zero
  set a₀ := g kmin with ha₀
  set b₀ := g kmax with hb₀
  have ha₀pos : 0 < a₀ := hgpos kmin hkminC
  have hb₀pos : 0 < b₀ := hgpos kmax hkmaxC

  set A₀ : Set (v.adicCompletion K) := {x | b₀⁻¹ ≤ ‖x‖ ^ 2 ∧ ‖x‖ ^ 2 ≤ a₀⁻¹} with hA₀
  have hA₀c : IsCompact A₀ := by
    apply Metric.isCompact_of_isClosed_isBounded
    · exact (isClosed_le continuous_const (continuous_norm.pow 2)).inter (isClosed_le (continuous_norm.pow 2) continuous_const)
    · refine (Metric.isBounded_closedBall (x := (0 : v.adicCompletion K)) (r := max 1 a₀⁻¹)).subset ?_
      intro x hx
      rw [Metric.mem_closedBall, dist_zero_right]
      rcases le_or_gt ‖x‖ 1 with h | h
      · exact h.trans (le_max_left _ _)
      · have : ‖x‖ ≤ ‖x‖ ^ 2 := by nlinarith
        exact (this.trans hx.2).trans (le_max_right _ _)
  set A : Set (v.adicCompletion K)ˣ := Units.val ⁻¹' A₀ with hA
  have hAc : IsCompact A := by
    rw [Units.isEmbedding_val₀.isCompact_iff]
    have : Units.val '' A = A₀ := by
      refine Set.image_preimage_eq_of_subset fun x hx => ?_
      have hx0 : x ≠ 0 := by
        intro h0; rw [h0] at hx; simp only [hA₀, Set.mem_setOf_eq, norm_zero] at hx
        have := hx.1; rw [zero_pow two_ne_zero] at this
        exact absurd this (not_le.mpr (inv_pos.mpr hb₀pos))
      exact ⟨Units.mk0 x hx0, rfl⟩
    rw [this]; exact hA₀c

  set Φ : (v.adicCompletion K)ˣ × GL (Fin 2) (L ⊗[K] v.adicCompletion K) → GL (Fin 2) (L ⊗[K] v.adicCompletion K) :=
    fun p => toTensorGL K L (v.adicCompletion K) (Matrix.GeneralLinearGroup.scalar (Fin 2) p.1) * p.2 with hΦ
  have hΦc : Continuous Φ :=
    ((continuous_toTensorGL K L (v.adicCompletion K)).comp
      ((continuous_glScalar (v.adicCompletion K)).comp continuous_fst)).mul continuous_snd
  have hK₀ : IsCompact (Φ '' (A ×ˢ C)) := (hAc.prod hCc).image hΦc
  have hemb := (isClosed_twistedCentralizer K L (v.adicCompletion K) σ δ).isClosedEmbedding_subtypeVal
  have hK : IsCompact ((Subtype.val : ↥(twistedCentralizer K L (v.adicCompletion K) σ δ) → _) ⁻¹' (Φ '' (A ×ˢ C))) :=
    hemb.isCompact_preimage hK₀
  refine IsCompact.of_isClosed_subset hK ?_ ?_
  · rw [hU]; exact hsph.isClosed.preimage hdc
  · rintro t ⟨s, hs1, hst⟩
    obtain ⟨e, k, hkC, hte⟩ := hdecomp t t.2
    refine ⟨(e, k), ⟨?_, hkC⟩, hte.symm⟩

    obtain ⟨sk, hsk⟩ := hdet k (hCT hkC)
    have hdetM : ((t : GL (Fin 2) (L ⊗[K] v.adicCompletion K)) : Matrix (Fin 2) (Fin 2) (L ⊗[K] v.adicCompletion K)).det =
        Algebra.TensorProduct.includeRight ((e : v.adicCompletion K) ^ 2) *
          ((k : Matrix (Fin 2) (Fin 2) (L ⊗[K] v.adicCompletion K))).det := by
      rw [hte, Units.val_mul, Matrix.det_mul, det_toTensorGL]
      rw [det_coe_glScalar]
    have hseq : (s : v.adicCompletion K) = (e : v.adicCompletion K) ^ 2 * (sk : v.adicCompletion K) := by
      apply includeRight_injective K L (v.adicCompletion K)
      have ht' := congrArg (fun u : (L ⊗[K] v.adicCompletion K)ˣ => (u : L ⊗[K] v.adicCompletion K)) hst
      have hk' := congrArg (fun u : (L ⊗[K] v.adicCompletion K)ˣ => (u : L ⊗[K] v.adicCompletion K)) hsk
      simp only [Matrix.GeneralLinearGroup.val_det_apply, MonoidHom.coe_coe] at ht' hk'
      have hk'' : ((k : Matrix (Fin 2) (Fin 2) (L ⊗[K] v.adicCompletion K))).det =
          Algebra.TensorProduct.includeRight (sk : v.adicCompletion K) := hk'
      have ht'' : (((t : GL (Fin 2) (L ⊗[K] v.adicCompletion K)) : Matrix (Fin 2) (Fin 2) (L ⊗[K] v.adicCompletion K))).det =
          Algebra.TensorProduct.includeRight (s : v.adicCompletion K) := ht'
      rw [map_mul, ← hk'', ← hdetM, ht'']
    have hns : ‖(s : v.adicCompletion K)‖ = 1 := (hn1 _).mpr hs1
    have hgk : g k = ‖(sk : v.adicCompletion K)‖ := by
      show ‖r ((k : Matrix (Fin 2) (Fin 2) (L ⊗[K] v.adicCompletion K)).det)‖ = _
      rw [hdval _ _ hsk]
    have hprod : ‖(e : v.adicCompletion K)‖ ^ 2 * g k = 1 := by
      rw [hgk, ← norm_pow, ← norm_mul, ← hseq, hns]
    have hgkpos : 0 < g k := hgpos k hkC
    have he2 : ‖(e : v.adicCompletion K)‖ ^ 2 = (g k)⁻¹ := by
      field_simp; linarith [hprod]
    show (e : v.adicCompletion K) ∈ A₀
    refine ⟨?_, ?_⟩
    · rw [he2]; exact inv_anti₀ hgkpos (hmax hkC)
    · rw [he2]; exact inv_anti₀ ha₀pos (hmin hkC)

end Main

end P2mFinUnits

open MeasureTheory NumberField IsDedekindDomain in
open scoped TensorProduct TensorProduct.RightActions in
theorem solution
    (K L : Type) [Field K] [NumberField K] [Field L] [NumberField L] [Algebra K L]
    (h2 : Module.finrank K L = 2) (σ : L ≃ₐ[K] L)
    (hgen : ∀ τ : L ≃ₐ[K] L, τ ∈ Subgroup.zpowers σ)
    (v : HeightOneSpectrum (𝓞 K))
    (c : (v.adicCompletion K)ˣ)
    (δ : GL (Fin 2) (L ⊗[K] v.adicCompletion K))
    (hδ : AutomorphicForm.IsNormOf K L (v.adicCompletion K) σ (Matrix.GeneralLinearGroup.scalar (Fin 2) c) δ)
    (hδq : ∀ z : (L ⊗[K] v.adicCompletion K)ˣ,
      ¬ AutomorphicForm.IsSigmaConjugate K L (v.adicCompletion K) σ δ (Matrix.GeneralLinearGroup.scalar (Fin 2) z)) :
    (∀ t ∈ AutomorphicForm.twistedCentralizer K L (v.adicCompletion K) σ δ,
      ∃ s : (v.adicCompletion K)ˣ, Matrix.GeneralLinearGroup.det t =
        Units.map (Algebra.TensorProduct.includeRight : v.adicCompletion K →ₐ[K] L ⊗[K] v.adicCompletion K).toRingHom.toMonoidHom s) ∧
    IsOpen {t : ↥(AutomorphicForm.twistedCentralizer K L (v.adicCompletion K) σ δ) | ∃ s : (v.adicCompletion K)ˣ, Valued.v (s : v.adicCompletion K) = 1 ∧
        Matrix.GeneralLinearGroup.det (t : GL (Fin 2) (L ⊗[K] v.adicCompletion K)) =
          Units.map (Algebra.TensorProduct.includeRight :
            v.adicCompletion K →ₐ[K] L ⊗[K] v.adicCompletion K).toRingHom.toMonoidHom s} ∧
    IsCompact {t : ↥(AutomorphicForm.twistedCentralizer K L (v.adicCompletion K) σ δ) | ∃ s : (v.adicCompletion K)ˣ, Valued.v (s : v.adicCompletion K) = 1 ∧
        Matrix.GeneralLinearGroup.det (t : GL (Fin 2) (L ⊗[K] v.adicCompletion K)) =
          Units.map (Algebra.TensorProduct.includeRight :
            v.adicCompletion K →ₐ[K] L ⊗[K] v.adicCompletion K).toRingHom.toMonoidHom s} :=
  P2mFinUnits.main K L h2 σ hgen v c δ hδ hδq
