module

public import Theorems.Thm_LT_TwistedNorm_setOf_exists_mem_center_subset_and_exists_and_eq_iff_of_diagonal
public import Definitions.Def_AutomorphicForm_TwistedOrbital
public import Definitions.Def_AutomorphicForm_UnitFactorizableOfType
public import Definitions.Def_AutomorphicForm_FormalBaseChange
public import Definitions.Def_NumberField_PrincipalLevel
public import Definitions.Def_NumberField_TateGlobalZeta
public import Definitions.Def_LanglandsTunnell_ConverseData
public import Definitions.Def_LocalLanglands_HeckeCosetLocal
public import Definitions.Def_M4aHerbrand_GenuineDescent
public import Definitions.Def_M4aHerbrand_AdeleTopologyFacts
public import Definitions.Def_AdelicDock_LocalEmbedding
public import Definitions.Def_AutomorphicForm_TruncationOperator
public import Definitions.Def_AutomorphicForm_TwistedAdelicKernel
public import Definitions.Def_NumberField_AdelicHeight
public import Definitions.Def_AutomorphicForm_WeylIntertwining
public import Definitions.Def_HaarQuotient
public import Definitions.Def_TwistedNormClasses
public import Definitions.Def_AutomorphicForm_GL2ConjugacyCells
public import P2M.Util

set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_AutomorphicForm_eq_of_norm_div_eq_norm_div_of_mem_of_disjoint_sigmaClasses

set_option autoImplicit false

open MeasureTheory NumberField NumberField.AdelicLevel NumberField.AdelicBox NumberField.AdelicHaar
open IsDedekindDomain
open scoped TensorProduct Pointwise ComplexConjugate

attribute [local instance] NumberField.AdelicHaar.glBorel

attribute [local instance] NumberField.AdelicHaar.glBorel

namespace K42H90

theorem scale {K : Type*} [Field K] (A D A' D' r Z : K) (hr0 : r ≠ 0)
    (hr : r * D = A) (hr' : r * D' = A') (hZ : Z * A = A') :
    A' = Z * A ∧ D' = Z * D := by
  refine ⟨hZ.symm, ?_⟩
  apply mul_left_cancel₀ hr0
  rw [hr', ← hZ, ← hr]
  ring

end K42H90

open scoped TensorProduct.RightActions in
open AutomorphicForm in

theorem solution
    (K L : Type) [Field K] [NumberField K] [Field L] [NumberField L] [Algebra K L] [IsGalois K L]
    (σ : L ≃ₐ[K] L) (hgen : ∀ τ : L ≃ₐ[K] L, τ ∈ Subgroup.zpowers σ)
    (Δ : Set (GL (Fin 2) L))
    (hΔd : ∀ t ∈ Δ, (t : Matrix (Fin 2) (Fin 2) L) 1 0 = 0 ∧ (t : Matrix (Fin 2) (Fin 2) L) 0 1 = 0 ∧
      Algebra.norm K ((t : Matrix (Fin 2) (Fin 2) L) 0 0 / (t : Matrix (Fin 2) (Fin 2) L) 1 1) ≠ 1)
    (hΔdisj : ∀ t ∈ Δ, ∀ t' ∈ Δ, t ≠ t' →
      Disjoint {δ : GL (Fin 2) L | ∃ g : GL (Fin 2) L,
          t⁻¹ * (g⁻¹ * δ * Matrix.GeneralLinearGroup.map (σ : L →+* L) g) ∈ Subgroup.center (GL (Fin 2) L)}
        {δ : GL (Fin 2) L | ∃ g : GL (Fin 2) L,
          t'⁻¹ * (g⁻¹ * δ * Matrix.GeneralLinearGroup.map (σ : L →+* L) g) ∈ Subgroup.center (GL (Fin 2) L)}) :
    ∀ t ∈ Δ, ∀ t' ∈ Δ,
      Algebra.norm K ((t : Matrix (Fin 2) (Fin 2) L) 0 0 / (t : Matrix (Fin 2) (Fin 2) L) 1 1) =
        Algebra.norm K ((t' : Matrix (Fin 2) (Fin 2) L) 0 0 / (t' : Matrix (Fin 2) (Fin 2) L) 1 1) → t = t' := by
  intro t ht t' ht' hN
  by_contra hne
  obtain ⟨h10, h01, -⟩ := hΔd t ht
  obtain ⟨h10', h01', -⟩ := hΔd t' ht'
  have hdisj := hΔdisj t ht t' ht' hne

  have hdet := Matrix.GeneralLinearGroup.det_ne_zero t
  have hdet' := Matrix.GeneralLinearGroup.det_ne_zero t'
  rw [Matrix.det_fin_two, h10, mul_zero, sub_zero] at hdet
  rw [Matrix.det_fin_two, h10', mul_zero, sub_zero] at hdet'
  have ha : (t : Matrix (Fin 2) (Fin 2) L) 0 0 ≠ 0 := left_ne_zero_of_mul hdet
  have hd : (t : Matrix (Fin 2) (Fin 2) L) 1 1 ≠ 0 := right_ne_zero_of_mul hdet
  have ha' : (t' : Matrix (Fin 2) (Fin 2) L) 0 0 ≠ 0 := left_ne_zero_of_mul hdet'
  have hd' : (t' : Matrix (Fin 2) (Fin 2) L) 1 1 ≠ 0 := right_ne_zero_of_mul hdet'

  set ζ : L := (t' : Matrix (Fin 2) (Fin 2) L) 0 0 / (t : Matrix (Fin 2) (Fin 2) L) 0 0 with hζ
  have hζ0 : ζ ≠ 0 := div_ne_zero ha' ha
  have hr0 : Algebra.norm K ((t : Matrix (Fin 2) (Fin 2) L) 0 0 / (t : Matrix (Fin 2) (Fin 2) L) 1 1) ≠ 0 :=
    Algebra.norm_ne_zero_iff.mpr (div_ne_zero ha hd)
  have hr : Algebra.norm K ((t : Matrix (Fin 2) (Fin 2) L) 0 0 / (t : Matrix (Fin 2) (Fin 2) L) 1 1) *
      Algebra.norm K ((t : Matrix (Fin 2) (Fin 2) L) 1 1) = Algebra.norm K ((t : Matrix (Fin 2) (Fin 2) L) 0 0) := by
    rw [← map_mul, div_mul_cancel₀ _ hd]
  have hr' : Algebra.norm K ((t : Matrix (Fin 2) (Fin 2) L) 0 0 / (t : Matrix (Fin 2) (Fin 2) L) 1 1) *
      Algebra.norm K ((t' : Matrix (Fin 2) (Fin 2) L) 1 1) = Algebra.norm K ((t' : Matrix (Fin 2) (Fin 2) L) 0 0) := by
    rw [hN, ← map_mul, div_mul_cancel₀ _ hd']
  have hZ : Algebra.norm K ζ * Algebra.norm K ((t : Matrix (Fin 2) (Fin 2) L) 0 0) =
      Algebra.norm K ((t' : Matrix (Fin 2) (Fin 2) L) 0 0) := by
    rw [← map_mul, hζ, div_mul_cancel₀ _ ha]
  have hsc := K42H90.scale _ _ _ _ _ _ hr0 hr hr' hZ
  have key := (LT.TwistedNorm.setOf_exists_mem_center_subset_and_exists_and_eq_iff_of_diagonal
    (K := K) (L := L) hgen).2.2 t t' ⟨h10, h01⟩ ⟨h10', h01'⟩
  have heq := key.2.mpr ⟨ζ, hζ0, Or.inl hsc⟩
  have hmem : ∀ s : GL (Fin 2) L, s ∈ {δ : GL (Fin 2) L | ∃ g : GL (Fin 2) L,
      s⁻¹ * (g⁻¹ * δ * Matrix.GeneralLinearGroup.map (σ : L →+* L) g) ∈ Subgroup.center (GL (Fin 2) L)} := by
    intro s
    refine ⟨1, ?_⟩
    simp only [inv_one, one_mul, map_one, mul_one, inv_mul_cancel]
    exact Subgroup.one_mem _
  have h1 : t ∈ {δ : GL (Fin 2) L | ∃ g : GL (Fin 2) L,
      t'⁻¹ * (g⁻¹ * δ * Matrix.GeneralLinearGroup.map (σ : L →+* L) g) ∈ Subgroup.center (GL (Fin 2) L)} := by
    rw [heq]; exact hmem t
  exact Set.disjoint_left.mp hdisj (hmem t) h1

end S_AutomorphicForm_eq_of_norm_div_eq_norm_div_of_mem_of_disjoint_sigmaClasses
end P2MW
end

-- merged from Theorems/Thm_AutomorphicForm_eq_of_norm_div_eq_norm_div_of_mem_of_disjoint_sigmaClasses.lean
section
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

open MeasureTheory NumberField NumberField.AdelicLevel NumberField.AdelicBox NumberField.AdelicHaar
open IsDedekindDomain
open scoped TensorProduct Pointwise ComplexConjugate

attribute [local instance] NumberField.AdelicHaar.glBorel

attribute [local instance] NumberField.AdelicHaar.glBorel

open scoped TensorProduct.RightActions in

theorem AutomorphicForm.eq_of_norm_div_eq_norm_div_of_mem_of_disjoint_sigmaClasses
    (K L : Type) [Field K] [NumberField K] [Field L] [NumberField L] [Algebra K L] [IsGalois K L]
    (σ : L ≃ₐ[K] L) (hgen : ∀ τ : L ≃ₐ[K] L, τ ∈ Subgroup.zpowers σ)
    (Δ : Set (GL (Fin 2) L))
    (hΔd : ∀ t ∈ Δ, (t : Matrix (Fin 2) (Fin 2) L) 1 0 = 0 ∧ (t : Matrix (Fin 2) (Fin 2) L) 0 1 = 0 ∧
      Algebra.norm K ((t : Matrix (Fin 2) (Fin 2) L) 0 0 / (t : Matrix (Fin 2) (Fin 2) L) 1 1) ≠ 1)
    (hΔdisj : ∀ t ∈ Δ, ∀ t' ∈ Δ, t ≠ t' →
      Disjoint {δ : GL (Fin 2) L | ∃ g : GL (Fin 2) L,
          t⁻¹ * (g⁻¹ * δ * Matrix.GeneralLinearGroup.map (σ : L →+* L) g) ∈ Subgroup.center (GL (Fin 2) L)}
        {δ : GL (Fin 2) L | ∃ g : GL (Fin 2) L,
          t'⁻¹ * (g⁻¹ * δ * Matrix.GeneralLinearGroup.map (σ : L →+* L) g) ∈ Subgroup.center (GL (Fin 2) L)}) :
    ∀ t ∈ Δ, ∀ t' ∈ Δ,
      Algebra.norm K ((t : Matrix (Fin 2) (Fin 2) L) 0 0 / (t : Matrix (Fin 2) (Fin 2) L) 1 1) =
        Algebra.norm K ((t' : Matrix (Fin 2) (Fin 2) L) 0 0 / (t' : Matrix (Fin 2) (Fin 2) L) 1 1) → t = t' := by p2m_exact_reverting @_root_.P2MW.S_AutomorphicForm_eq_of_norm_div_eq_norm_div_of_mem_of_disjoint_sigmaClasses.solution

end
