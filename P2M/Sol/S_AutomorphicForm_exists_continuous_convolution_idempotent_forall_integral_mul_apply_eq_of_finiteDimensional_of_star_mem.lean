module

public import Definitions.Def_AutomorphicForm_TwistedOrbital
public import Definitions.Def_AutomorphicForm_UnitFactorizableOfType
public import Definitions.Def_NumberField_PrincipalLevel
public import Definitions.Def_NumberField_TateGlobalZeta
public import Definitions.Def_LanglandsTunnell_ConverseData
public import Definitions.Def_LocalLanglands_HeckeCosetLocal
public import Definitions.Def_AutomorphicForm_AdelicKernel
public import Definitions.Def_AutomorphicForm_CanonicalTruncationDomain
public import Definitions.Def_AutomorphicForm_GeometricRemainder
public import Definitions.Def_AutomorphicForm_InducedSection
public import Definitions.Def_AutomorphicForm_EtaFamily
public import Definitions.Def_AutomorphicForm_WeylIntertwining
public import Definitions.Def_AutomorphicForm_SlabProfile
public import Definitions.Def_AutomorphicForm_AdelicMaximalCompact
public import Definitions.Def_AutomorphicForm_ArchKFinite
public import Definitions.Def_AutomorphicForm_ResidualSpan
public import Definitions.Def_NumberField_NormPowChar
public import P2M.Util

set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_AutomorphicForm_exists_continuous_convolution_idempotent_forall_integral_mul_apply_eq_of_finiteDimensional_of_star_mem

set_option autoImplicit false

open MeasureTheory NumberField NumberField.AdelicLevel NumberField.AdelicBox NumberField.AdelicHaar
open AutomorphicForm.WindowedSiegel AutomorphicForm.SiegelCovering
open IsDedekindDomain
open scoped ComplexConjugate NNReal

attribute [local instance] NumberField.AdelicHaar.glBorel

open scoped ENNReal
open InnerProductSpace

noncomputable section

theorem solution
    {Kc : Type*} [Group Kc] [TopologicalSpace Kc] [IsTopologicalGroup Kc] [CompactSpace Kc] [T2Space Kc]
    [SecondCountableTopology Kc] [MeasurableSpace Kc] [BorelSpace Kc]
    (μ : Measure Kc) [IsProbabilityMeasure μ] [μ.IsMulLeftInvariant] [μ.IsMulRightInvariant] [μ.IsOpenPosMeasure]
    (E : Submodule ℂ (Kc → ℂ)) [FiniteDimensional ℂ E]
    (hEc : ∀ v ∈ E, Continuous v)
    (hEr : ∀ k : Kc, ∀ v ∈ E, (fun x => v (x * k)) ∈ E)
    (hEl : ∀ k : Kc, ∀ v ∈ E, (fun x => v (k * x)) ∈ E)
    (hEs : ∀ v ∈ E, (fun x => conj (v x⁻¹)) ∈ E) :
    ∃ e : Kc → ℂ, Continuous e ∧ (fun k => e k⁻¹) ∈ E ∧
      (∀ k : Kc, e k⁻¹ = conj (e k)) ∧
      (∀ k : Kc, ∫ k', e k' * e (k'⁻¹ * k) ∂μ = e k) ∧
      (∀ v ∈ E, ∀ x : Kc, ∫ k, e k * v (x * k) ∂μ = v x) := by
  classical

  have hcs : ∀ f : Kc → ℂ, HasCompactSupport f := fun f =>
    IsCompact.of_isClosed_subset isCompact_univ (isClosed_tsupport f) (Set.subset_univ _)
  have hint : ∀ f : Kc → ℂ, Continuous f → Integrable f μ := fun f hf =>
    hf.integrable_of_hasCompactSupport (hcs f)
  have hL2 : ∀ f : Kc → ℂ, Continuous f → MemLp f 2 μ := fun f hf =>
    (hf.memLp_top_of_hasCompactSupport (hcs f) μ).mono_exponent le_top

  let T : ↥E →ₗ[ℂ] Lp ℂ 2 μ :=
    { toFun := fun v => (hL2 v (hEc v v.2)).toLp v
      map_add' := fun v w => by
        rw [← MemLp.toLp_add]; rfl
      map_smul' := fun c v => by
        rw [← MemLp.toLp_const_smul]; rfl }
  have hT : ∀ v : ↥E, (T v : Kc → ℂ) =ᵐ[μ] (v : Kc → ℂ) := fun v => MemLp.coeFn_toLp (hL2 v (hEc v v.2))
  have hTinj : Function.Injective T := by
    intro v w hvw
    apply Subtype.ext
    have h : (v : Kc → ℂ) =ᵐ[μ] (w : Kc → ℂ) := (hT v).symm.trans (by rw [hvw]; exact hT w)
    exact (Continuous.ae_eq_iff_eq μ (hEc v v.2) (hEc w w.2)).mp h

  set S : Submodule ℂ (Lp ℂ 2 μ) := LinearMap.range T with hS
  haveI : FiniteDimensional ℂ ↥S := LinearMap.finiteDimensional_range T
  haveI : CompleteSpace ↥S := FiniteDimensional.complete ℂ ↥S
  let T' : ↥E ≃ₗ[ℂ] ↥S := LinearEquiv.ofInjective T hTinj
  have hT' : ∀ v : ↥E, ((T' v : ↥S) : Lp ℂ 2 μ) = T v := fun v => rfl

  let evE : ↥E →ₗ[ℂ] ℂ :=
    { toFun := fun v => (v : Kc → ℂ) 1
      map_add' := fun v w => rfl
      map_smul' := fun c v => rfl }
  let evS : ↥S →L[ℂ] ℂ := LinearMap.toContinuousLinearMap (evE ∘ₗ T'.symm.toLinearMap)
  set KS : ↥S := (InnerProductSpace.toDual ℂ ↥S).symm evS with hKS
  set KE : ↥E := T'.symm KS with hKE
  have hKE_S : T' KE = KS := by rw [hKE, LinearEquiv.apply_symm_apply]
  have hKEc : Continuous (KE : Kc → ℂ) := hEc KE KE.2

  have hrep : ∀ v : Kc → ℂ, v ∈ E → ∫ k, conj ((KE : Kc → ℂ) k) * v k ∂μ = v 1 := by
    intro v hv
    have h1 : inner ℂ KS (T' ⟨v, hv⟩) = evS (T' ⟨v, hv⟩) := InnerProductSpace.toDual_symm_apply
    have h2 : evS (T' ⟨v, hv⟩) = v 1 := by
      show evE (T'.symm (T' ⟨v, hv⟩)) = v 1
      rw [LinearEquiv.symm_apply_apply]; rfl
    have h3 : inner ℂ KS (T' ⟨v, hv⟩) = ∫ k, conj ((KE : Kc → ℂ) k) * v k ∂μ := by
      rw [Submodule.coe_inner, ← hKE_S, hT', hT', L2.inner_def]
      apply integral_congr_ae
      filter_upwards [hT KE, hT ⟨v, hv⟩] with k hk1 hk2
      rw [hk1, hk2, RCLike.inner_apply, mul_comm]
    rw [← h3, h1, h2]

  refine ⟨fun k => conj ((KE : Kc → ℂ) k), Complex.continuous_conj.comp hKEc, ?_, ?_, ?_, ?_⟩
  ·
    exact hEs _ KE.2
  ·
    intro k
    have hA : ∫ y, conj ((KE : Kc → ℂ) y) * (KE : Kc → ℂ) (y * k⁻¹) ∂μ = (KE : Kc → ℂ) (1 * k⁻¹) :=
      hrep (fun y => (KE : Kc → ℂ) (y * k⁻¹)) (hEr k⁻¹ _ KE.2)
    have hB : ∫ y, conj ((KE : Kc → ℂ) y) * (KE : Kc → ℂ) (y * k) ∂μ = (KE : Kc → ℂ) (1 * k) :=
      hrep (fun y => (KE : Kc → ℂ) (y * k)) (hEr k _ KE.2)
    rw [one_mul] at hA hB
    have hB' : (KE : Kc → ℂ) k = ∫ y, conj ((KE : Kc → ℂ) (y * k⁻¹)) * (KE : Kc → ℂ) y ∂μ := by
      rw [← hB, ← integral_mul_right_eq_self (fun y => conj ((KE : Kc → ℂ) y) * (KE : Kc → ℂ) (y * k)) k⁻¹]
      congr 1; funext y; rw [mul_assoc, inv_mul_cancel, mul_one]
    show conj ((KE : Kc → ℂ) k⁻¹) = conj (conj ((KE : Kc → ℂ) k))
    rw [Complex.conj_conj, hB', ← hA, ← integral_conj]
    congr 1; funext y; rw [map_mul, Complex.conj_conj, mul_comm]
  ·
    intro k
    have h : ∫ y, conj ((KE : Kc → ℂ) y) * conj ((KE : Kc → ℂ) (k⁻¹ * y)⁻¹) ∂μ = conj ((KE : Kc → ℂ) (k⁻¹ * 1)⁻¹) :=
      hrep (fun y => conj ((KE : Kc → ℂ) (k⁻¹ * y)⁻¹)) (hEl k⁻¹ _ (hEs _ KE.2))
    rw [mul_one, inv_inv] at h
    show ∫ k', conj ((KE : Kc → ℂ) k') * conj ((KE : Kc → ℂ) (k'⁻¹ * k)) ∂μ = conj ((KE : Kc → ℂ) k)
    rw [← h]
    congr 1; funext y; rw [mul_inv_rev, inv_inv]
  ·
    intro v hv x
    have h : ∫ y, conj ((KE : Kc → ℂ) y) * v (x * y) ∂μ = v (x * 1) := hrep (fun y => v (x * y)) (hEl x v hv)
    rw [mul_one] at h
    exact h

end
end S_AutomorphicForm_exists_continuous_convolution_idempotent_forall_integral_mul_apply_eq_of_finiteDimensional_of_star_mem
end P2MW
end

-- merged from Theorems/Thm_AutomorphicForm_exists_continuous_convolution_idempotent_forall_integral_mul_apply_eq_of_finiteDimensional_of_star_mem.lean
section
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

open MeasureTheory NumberField NumberField.AdelicLevel NumberField.AdelicBox NumberField.AdelicHaar
open AutomorphicForm.WindowedSiegel AutomorphicForm.SiegelCovering
open IsDedekindDomain
open scoped ComplexConjugate NNReal

attribute [local instance] NumberField.AdelicHaar.glBorel

theorem AutomorphicForm.exists_continuous_convolution_idempotent_forall_integral_mul_apply_eq_of_finiteDimensional_of_star_mem
    {Kc : Type*} [Group Kc] [TopologicalSpace Kc] [IsTopologicalGroup Kc] [CompactSpace Kc] [T2Space Kc]
    [SecondCountableTopology Kc] [MeasurableSpace Kc] [BorelSpace Kc]
    (μ : Measure Kc) [IsProbabilityMeasure μ] [μ.IsMulLeftInvariant] [μ.IsMulRightInvariant] [μ.IsOpenPosMeasure]
    (E : Submodule ℂ (Kc → ℂ)) [FiniteDimensional ℂ E]
    (hEc : ∀ v ∈ E, Continuous v)
    (hEr : ∀ k : Kc, ∀ v ∈ E, (fun x => v (x * k)) ∈ E)
    (hEl : ∀ k : Kc, ∀ v ∈ E, (fun x => v (k * x)) ∈ E)
    (hEs : ∀ v ∈ E, (fun x => conj (v x⁻¹)) ∈ E) :
    ∃ e : Kc → ℂ, Continuous e ∧ (fun k => e k⁻¹) ∈ E ∧
      (∀ k : Kc, e k⁻¹ = conj (e k)) ∧
      (∀ k : Kc, ∫ k', e k' * e (k'⁻¹ * k) ∂μ = e k) ∧
      (∀ v ∈ E, ∀ x : Kc, ∫ k, e k * v (x * k) ∂μ = v x) := by p2m_exact_reverting @_root_.P2MW.S_AutomorphicForm_exists_continuous_convolution_idempotent_forall_integral_mul_apply_eq_of_finiteDimensional_of_star_mem.solution

end
