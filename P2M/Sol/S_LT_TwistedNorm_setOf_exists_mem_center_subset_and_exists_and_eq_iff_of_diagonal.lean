module
public import Definitions.Def_TwistedNormClasses
public import Definitions.Def_AutomorphicForm_GL2ConjugacyCells
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Basic
public import Theorems.Thm_LT_TwistedNorm_exists_eq_inv_mul_mul_map_iff_norm_eq_of_diagonal
public import Theorems.Thm_LT_TwistedNorm_exists_mem_hyperbolicCell_and_normClassMap_eq_iff_norm_div_ne_one
public import Theorems.Thm_LT_TwistedNorm_exists_sigmaConj_diagonal_of_mem_hyperbolicCell_of_normClassMap_eq
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_LT_TwistedNorm_setOf_exists_mem_center_subset_and_exists_and_eq_iff_of_diagonal

set_option autoImplicit false

namespace LT
p2m_export "LT" "mk TwistedNorm.SigmaConjClasses TwistedNorm.SigmaConjClasses.mk TwistedNorm.SigmaConjClasses.mk_eq_mk_iff_exists_eq_inv_mul_mul_map TwistedNorm.normClassMap TwistedNorm.exists_eq_inv_mul_mul_map_iff_norm_eq_of_diagonal TwistedNorm.exists_mem_hyperbolicCell_and_normClassMap_eq_iff_norm_div_ne_one TwistedNorm.exists_sigmaConj_diagonal_of_mem_hyperbolicCell_of_normClassMap_eq"
namespace TwistedNorm
p2m_export "LT.TwistedNorm" "SigmaConjClasses SigmaConjClasses.mk SigmaConjClasses.mk_eq_mk_iff_exists_eq_inv_mul_mul_map normClassMap exists_eq_inv_mul_mul_map_iff_norm_eq_of_diagonal exists_mem_hyperbolicCell_and_normClassMap_eq_iff_norm_div_ne_one exists_sigmaConj_diagonal_of_mem_hyperbolicCell_of_normClassMap_eq"
namespace CuspClassesProof
p2m_open "LT.TwistedNorm LT"

variable {K L : Type*} [Field K] [Field L] [Algebra K L]

open Matrix

theorem det_ne (g : GL (Fin 2) L) :
    (g : Matrix (Fin 2) (Fin 2) L) 0 0 * (g : Matrix (Fin 2) (Fin 2) L) 1 1 -
      (g : Matrix (Fin 2) (Fin 2) L) 0 1 * (g : Matrix (Fin 2) (Fin 2) L) 1 0 ≠ 0 := by
  have h := (Matrix.GeneralLinearGroup.det g).ne_zero
  rwa [Matrix.GeneralLinearGroup.val_det_apply, Matrix.det_fin_two] at h

theorem exists_val_eq_smul_one_of_mem_center {z : GL (Fin 2) L} (hz : z ∈ Subgroup.center (GL (Fin 2) L)) :
    ∃ c : L, c ≠ 0 ∧ (z : Matrix (Fin 2) (Fin 2) L) = c • (1 : Matrix (Fin 2) (Fin 2) L) := by
  obtain ⟨c, hc⟩ := Matrix.GeneralLinearGroup.mem_center_iff_val_mem_range_scalar.mp hz
  have hc' : (z : Matrix (Fin 2) (Fin 2) L) = c • (1 : Matrix (Fin 2) (Fin 2) L) := by
    rw [← hc]; ext i j; simp [Matrix.diagonal_apply, Matrix.one_apply]
  refine ⟨c, ?_, hc'⟩
  intro h0
  have h := det_ne z
  rw [hc', h0] at h
  simp at h

noncomputable def scalarGL (c : L) (hc : c ≠ 0) : GL (Fin 2) L :=
  Matrix.GeneralLinearGroup.mkOfDetNeZero (c • (1 : Matrix (Fin 2) (Fin 2) L))
    (by simp [Matrix.det_fin_two, Matrix.smul_apply, hc])

theorem scalarGL_val (c : L) (hc : c ≠ 0) :
    ((scalarGL c hc : GL (Fin 2) L) : Matrix (Fin 2) (Fin 2) L) = c • (1 : Matrix (Fin 2) (Fin 2) L) := rfl

theorem scalarGL_mem_center (c : L) (hc : c ≠ 0) : scalarGL c hc ∈ Subgroup.center (GL (Fin 2) L) := by
  refine Matrix.GeneralLinearGroup.mem_center_iff_val_mem_range_scalar.mpr ⟨c, ?_⟩
  change Matrix.scalar (Fin 2) c = c • (1 : Matrix (Fin 2) (Fin 2) L)
  ext i j; simp [Matrix.diagonal_apply, Matrix.one_apply]

theorem inv_mul_mem_center_iff' (t X : GL (Fin 2) L) :
    t⁻¹ * X ∈ Subgroup.center (GL (Fin 2) L) ↔ ∃ z ∈ Subgroup.center (GL (Fin 2) L), X = t * z :=
  ⟨fun h => ⟨t⁻¹ * X, h, by rw [mul_inv_cancel_left]⟩, fun ⟨z, hz, hX⟩ => by rwa [hX, inv_mul_cancel_left]⟩

end LT.TwistedNorm.CuspClassesProof

namespace LT
p2m_export "LT" "mk TwistedNorm.SigmaConjClasses TwistedNorm.SigmaConjClasses.mk TwistedNorm.SigmaConjClasses.mk_eq_mk_iff_exists_eq_inv_mul_mul_map TwistedNorm.normClassMap TwistedNorm.exists_eq_inv_mul_mul_map_iff_norm_eq_of_diagonal TwistedNorm.exists_mem_hyperbolicCell_and_normClassMap_eq_iff_norm_div_ne_one TwistedNorm.exists_sigmaConj_diagonal_of_mem_hyperbolicCell_of_normClassMap_eq"
namespace TwistedNorm
p2m_export "LT.TwistedNorm" "SigmaConjClasses SigmaConjClasses.mk SigmaConjClasses.mk_eq_mk_iff_exists_eq_inv_mul_mul_map normClassMap exists_eq_inv_mul_mul_map_iff_norm_eq_of_diagonal exists_mem_hyperbolicCell_and_normClassMap_eq_iff_norm_div_ne_one exists_sigmaConj_diagonal_of_mem_hyperbolicCell_of_normClassMap_eq"
namespace CuspClassesProof
p2m_open "LT.TwistedNorm LT"

variable {K L : Type*} [Field K] [Field L] [Algebra K L]

end LT.TwistedNorm.CuspClassesProof

namespace LT
p2m_export "LT" "mk TwistedNorm.SigmaConjClasses TwistedNorm.SigmaConjClasses.mk TwistedNorm.SigmaConjClasses.mk_eq_mk_iff_exists_eq_inv_mul_mul_map TwistedNorm.normClassMap TwistedNorm.exists_eq_inv_mul_mul_map_iff_norm_eq_of_diagonal TwistedNorm.exists_mem_hyperbolicCell_and_normClassMap_eq_iff_norm_div_ne_one TwistedNorm.exists_sigmaConj_diagonal_of_mem_hyperbolicCell_of_normClassMap_eq"
namespace TwistedNorm
p2m_export "LT.TwistedNorm" "SigmaConjClasses SigmaConjClasses.mk SigmaConjClasses.mk_eq_mk_iff_exists_eq_inv_mul_mul_map normClassMap exists_eq_inv_mul_mul_map_iff_norm_eq_of_diagonal exists_mem_hyperbolicCell_and_normClassMap_eq_iff_norm_div_ne_one exists_sigmaConj_diagonal_of_mem_hyperbolicCell_of_normClassMap_eq"
namespace CuspClassesProof
p2m_open "LT.TwistedNorm LT"

variable {K L : Type*} [Field K] [Field L] [Algebra K L]

theorem memI_mono (σ : L ≃ₐ[K] L) {t₁ t₂ W z₁ z₂ : GL (Fin 2) L}
    (hz₁ : z₁ ∈ Subgroup.center (GL (Fin 2) L)) (hz₂ : z₂ ∈ Subgroup.center (GL (Fin 2) L))
    (h : t₂ * z₂ = W⁻¹ * (t₁ * z₁) * Matrix.GeneralLinearGroup.map (σ : L →+* L) W) {γ : GL (Fin 2) L}
    (hγ : ∃ g : GL (Fin 2) L,
      t₂⁻¹ * (g⁻¹ * γ * Matrix.GeneralLinearGroup.map (σ : L →+* L) g) ∈ Subgroup.center (GL (Fin 2) L)) :
    ∃ g : GL (Fin 2) L,
      t₁⁻¹ * (g⁻¹ * γ * Matrix.GeneralLinearGroup.map (σ : L →+* L) g) ∈ Subgroup.center (GL (Fin 2) L) := by
  obtain ⟨b, hbz⟩ := hγ
  obtain ⟨z₃, hz₃, e⟩ := (inv_mul_mem_center_iff' _ _).mp hbz
  have hc₂ : ∀ g : GL (Fin 2) L, g * z₂⁻¹ = z₂⁻¹ * g := Subgroup.mem_center_iff.mp (Subgroup.inv_mem _ hz₂)
  have hc₃ : ∀ g : GL (Fin 2) L, g * z₃ = z₃ * g := Subgroup.mem_center_iff.mp hz₃
  refine ⟨b * W⁻¹, ?_⟩
  rw [inv_mul_mem_center_iff']
  refine ⟨z₁ * z₂⁻¹ * z₃, Subgroup.mul_mem _ (Subgroup.mul_mem _ hz₁ (Subgroup.inv_mem _ hz₂)) hz₃, ?_⟩
  have hγ' : γ = b * (t₂ * z₃) * (Matrix.GeneralLinearGroup.map (σ : L →+* L) b)⁻¹ := by rw [← e]; group
  have ht₂ : t₂ = W⁻¹ * (t₁ * z₁) * Matrix.GeneralLinearGroup.map (σ : L →+* L) W * z₂⁻¹ := by rw [← h]; group
  calc (b * W⁻¹)⁻¹ * γ * Matrix.GeneralLinearGroup.map (σ : L →+* L) (b * W⁻¹)
      = W * (t₂ * z₃) * (Matrix.GeneralLinearGroup.map (σ : L →+* L) W)⁻¹ := by
        rw [hγ', map_mul, map_inv]; group
    _ = t₁ * z₁ * (Matrix.GeneralLinearGroup.map (σ : L →+* L) W * z₂⁻¹ * z₃) *
          (Matrix.GeneralLinearGroup.map (σ : L →+* L) W)⁻¹ := by rw [ht₂]; group
    _ = t₁ * z₁ * (z₂⁻¹ * (Matrix.GeneralLinearGroup.map (σ : L →+* L) W * z₃)) *
          (Matrix.GeneralLinearGroup.map (σ : L →+* L) W)⁻¹ := by rw [hc₂]; group
    _ = t₁ * (z₁ * z₂⁻¹ * z₃) := by rw [hc₃]; group

theorem self_memI (σ : L ≃ₐ[K] L) (t : GL (Fin 2) L) :
    ∃ g : GL (Fin 2) L,
      t⁻¹ * (g⁻¹ * t * Matrix.GeneralLinearGroup.map (σ : L →+* L) g) ∈ Subgroup.center (GL (Fin 2) L) :=
  ⟨1, by simp only [inv_one, one_mul, map_one, mul_one, inv_mul_cancel]; exact Subgroup.one_mem _⟩

end LT.TwistedNorm.CuspClassesProof

open LT.TwistedNorm.CuspClassesProof in
theorem solution
    {K L : Type*} [Field K] [Field L] [Algebra K L] [FiniteDimensional K L] [IsGalois K L]
    {σ : L ≃ₐ[K] L} (hgen : ∀ τ : L ≃ₐ[K] L, τ ∈ Subgroup.zpowers σ) :
    (∀ t : GL (Fin 2) L, ((t : Matrix (Fin 2) (Fin 2) L) 1 0 = 0 ∧ (t : Matrix (Fin 2) (Fin 2) L) 0 1 = 0) → Algebra.norm K ((t : Matrix (Fin 2) (Fin 2) L) 0 0 / (t : Matrix (Fin 2) (Fin 2) L) 1 1) ≠ 1 →
      {δ : GL (Fin 2) L | ∃ g : GL (Fin 2) L, t⁻¹ * (g⁻¹ * δ * Matrix.GeneralLinearGroup.map (σ : L →+* L) g) ∈ Subgroup.center (GL (Fin 2) L)} ⊆
        {δ : GL (Fin 2) L | ∃ γ : GL (Fin 2) K, γ ∈ AutomorphicForm.hyperbolicCell K ∧
          LT.TwistedNorm.normClassMap hgen (LT.TwistedNorm.SigmaConjClasses.mk σ δ) = ConjClasses.mk γ}) ∧
    (∀ δ : GL (Fin 2) L, δ ∈ {δ : GL (Fin 2) L | ∃ γ : GL (Fin 2) K, γ ∈ AutomorphicForm.hyperbolicCell K ∧
          LT.TwistedNorm.normClassMap hgen (LT.TwistedNorm.SigmaConjClasses.mk σ δ) = ConjClasses.mk γ} →
      ∃ t : GL (Fin 2) L, ((t : Matrix (Fin 2) (Fin 2) L) 1 0 = 0 ∧ (t : Matrix (Fin 2) (Fin 2) L) 0 1 = 0) ∧ Algebra.norm K ((t : Matrix (Fin 2) (Fin 2) L) 0 0 / (t : Matrix (Fin 2) (Fin 2) L) 1 1) ≠ 1 ∧
        ∃ g : GL (Fin 2) L, t⁻¹ * (g⁻¹ * δ * Matrix.GeneralLinearGroup.map (σ : L →+* L) g) ∈ Subgroup.center (GL (Fin 2) L)) ∧
    (∀ t t' : GL (Fin 2) L, ((t : Matrix (Fin 2) (Fin 2) L) 1 0 = 0 ∧ (t : Matrix (Fin 2) (Fin 2) L) 0 1 = 0) → ((t' : Matrix (Fin 2) (Fin 2) L) 1 0 = 0 ∧ (t' : Matrix (Fin 2) (Fin 2) L) 0 1 = 0) →
      (({δ : GL (Fin 2) L | ∃ g : GL (Fin 2) L, t'⁻¹ * (g⁻¹ * δ * Matrix.GeneralLinearGroup.map (σ : L →+* L) g) ∈ Subgroup.center (GL (Fin 2) L)} ∩
          {δ : GL (Fin 2) L | ∃ g : GL (Fin 2) L, t⁻¹ * (g⁻¹ * δ * Matrix.GeneralLinearGroup.map (σ : L →+* L) g) ∈ Subgroup.center (GL (Fin 2) L)}).Nonempty ↔
        {δ : GL (Fin 2) L | ∃ g : GL (Fin 2) L, t'⁻¹ * (g⁻¹ * δ * Matrix.GeneralLinearGroup.map (σ : L →+* L) g) ∈ Subgroup.center (GL (Fin 2) L)} =
          {δ : GL (Fin 2) L | ∃ g : GL (Fin 2) L, t⁻¹ * (g⁻¹ * δ * Matrix.GeneralLinearGroup.map (σ : L →+* L) g) ∈ Subgroup.center (GL (Fin 2) L)}) ∧
      ({δ : GL (Fin 2) L | ∃ g : GL (Fin 2) L, t'⁻¹ * (g⁻¹ * δ * Matrix.GeneralLinearGroup.map (σ : L →+* L) g) ∈ Subgroup.center (GL (Fin 2) L)} =
          {δ : GL (Fin 2) L | ∃ g : GL (Fin 2) L, t⁻¹ * (g⁻¹ * δ * Matrix.GeneralLinearGroup.map (σ : L →+* L) g) ∈ Subgroup.center (GL (Fin 2) L)} ↔
        ∃ ζ : L, ζ ≠ 0 ∧
          ((Algebra.norm K ((t' : Matrix (Fin 2) (Fin 2) L) 0 0) = Algebra.norm K (ζ) * Algebra.norm K ((t : Matrix (Fin 2) (Fin 2) L) 0 0) ∧
              Algebra.norm K ((t' : Matrix (Fin 2) (Fin 2) L) 1 1) = Algebra.norm K (ζ) * Algebra.norm K ((t : Matrix (Fin 2) (Fin 2) L) 1 1)) ∨
            (Algebra.norm K ((t' : Matrix (Fin 2) (Fin 2) L) 0 0) = Algebra.norm K (ζ) * Algebra.norm K ((t : Matrix (Fin 2) (Fin 2) L) 1 1) ∧
              Algebra.norm K ((t' : Matrix (Fin 2) (Fin 2) L) 1 1) = Algebra.norm K (ζ) * Algebra.norm K ((t : Matrix (Fin 2) (Fin 2) L) 0 0))))) := by
  have scaled : ∀ {z : GL (Fin 2) L}, z ∈ Subgroup.center (GL (Fin 2) L) →
      ∃ c : L, c ≠ 0 ∧ ∀ (s : GL (Fin 2) L) (i j : Fin 2),
        ((s * z : GL (Fin 2) L) : Matrix (Fin 2) (Fin 2) L) i j = c * (s : Matrix (Fin 2) (Fin 2) L) i j := by
    intro z hz
    obtain ⟨c, hc0, hc⟩ := exists_val_eq_smul_one_of_mem_center hz
    exact ⟨c, hc0, fun s i j => by rw [Units.val_mul, hc, Matrix.mul_smul, mul_one, Matrix.smul_apply, smul_eq_mul]⟩

  have diag_tz : ∀ {t z : GL (Fin 2) L}, (t : Matrix (Fin 2) (Fin 2) L) 1 0 = 0 ∧ (t : Matrix (Fin 2) (Fin 2) L) 0 1 = 0 →
      z ∈ Subgroup.center (GL (Fin 2) L) →
      (((t * z : GL (Fin 2) L) : Matrix (Fin 2) (Fin 2) L) 1 0 = 0 ∧
        ((t * z : GL (Fin 2) L) : Matrix (Fin 2) (Fin 2) L) 0 1 = 0) ∧
      ((t * z : GL (Fin 2) L) : Matrix (Fin 2) (Fin 2) L) 0 0 / ((t * z : GL (Fin 2) L) : Matrix (Fin 2) (Fin 2) L) 1 1 =
        (t : Matrix (Fin 2) (Fin 2) L) 0 0 / (t : Matrix (Fin 2) (Fin 2) L) 1 1 := by
    intro t z ht hz
    obtain ⟨c, hc0, hcz⟩ := scaled hz
    rw [hcz, hcz, hcz, hcz, ht.1, ht.2, mul_zero, mul_div_mul_left _ _ hc0]
    exact ⟨⟨rfl, rfl⟩, rfl⟩

  have part1 : ∀ t : GL (Fin 2) L, ((t : Matrix (Fin 2) (Fin 2) L) 1 0 = 0 ∧ (t : Matrix (Fin 2) (Fin 2) L) 0 1 = 0) →
      Algebra.norm K ((t : Matrix (Fin 2) (Fin 2) L) 0 0 / (t : Matrix (Fin 2) (Fin 2) L) 1 1) ≠ 1 →
      ∀ δ : GL (Fin 2) L, (∃ g : GL (Fin 2) L,
        t⁻¹ * (g⁻¹ * δ * Matrix.GeneralLinearGroup.map (σ : L →+* L) g) ∈ Subgroup.center (GL (Fin 2) L)) →
      ∃ γ : GL (Fin 2) K, γ ∈ AutomorphicForm.hyperbolicCell K ∧
        LT.TwistedNorm.normClassMap hgen (LT.TwistedNorm.SigmaConjClasses.mk σ δ) = ConjClasses.mk γ := by
    intro t ht hN δ ⟨g, hg⟩
    obtain ⟨z, hz, hgz⟩ := (inv_mul_mem_center_iff' _ _).mp hg
    obtain ⟨htz, hratio⟩ := diag_tz ht hz
    obtain ⟨γK, hγK, hm⟩ := (LT.TwistedNorm.exists_mem_hyperbolicCell_and_normClassMap_eq_iff_norm_div_ne_one
      hgen (t * z) htz.1).mpr (by rw [hratio]; exact hN)
    have hmk : LT.TwistedNorm.SigmaConjClasses.mk σ δ = LT.TwistedNorm.SigmaConjClasses.mk σ (t * z) :=
      LT.TwistedNorm.SigmaConjClasses.mk_eq_mk_iff_exists_eq_inv_mul_mul_map.mpr ⟨g, hgz.symm⟩
    exact ⟨γK, hγK, by rw [hmk, hm]⟩
  refine ⟨fun t ht hN δ hδ => part1 t ht hN δ hδ, ?_, ?_⟩
  ·
    rintro δ ⟨γK, hγK, hm⟩
    obtain ⟨g, hg⟩ := LT.TwistedNorm.exists_sigmaConj_diagonal_of_mem_hyperbolicCell_of_normClassMap_eq hgen γK hγK δ hm
    set t : GL (Fin 2) L := g⁻¹ * δ * Matrix.GeneralLinearGroup.map (σ : L →+* L) g with ht
    have hmk : LT.TwistedNorm.SigmaConjClasses.mk σ δ = LT.TwistedNorm.SigmaConjClasses.mk σ t :=
      LT.TwistedNorm.SigmaConjClasses.mk_eq_mk_iff_exists_eq_inv_mul_mul_map.mpr ⟨g, rfl⟩
    refine ⟨t, hg, ?_, g, ?_⟩
    · exact (LT.TwistedNorm.exists_mem_hyperbolicCell_and_normClassMap_eq_iff_norm_div_ne_one hgen t hg.1).mp
        ⟨γK, hγK, by rw [← hmk, hm]⟩
    · rw [← ht, inv_mul_cancel]; exact Subgroup.one_mem _
  ·
    intro t t' ht ht'

    have key : ∀ δ : GL (Fin 2) L,
        (∃ g : GL (Fin 2) L, t'⁻¹ * (g⁻¹ * δ * Matrix.GeneralLinearGroup.map (σ : L →+* L) g) ∈
          Subgroup.center (GL (Fin 2) L)) →
        (∃ g : GL (Fin 2) L, t⁻¹ * (g⁻¹ * δ * Matrix.GeneralLinearGroup.map (σ : L →+* L) g) ∈
          Subgroup.center (GL (Fin 2) L)) →
        {δ : GL (Fin 2) L | ∃ g : GL (Fin 2) L, t'⁻¹ * (g⁻¹ * δ * Matrix.GeneralLinearGroup.map (σ : L →+* L) g) ∈
            Subgroup.center (GL (Fin 2) L)} =
          {δ : GL (Fin 2) L | ∃ g : GL (Fin 2) L, t⁻¹ * (g⁻¹ * δ * Matrix.GeneralLinearGroup.map (σ : L →+* L) g) ∈
            Subgroup.center (GL (Fin 2) L)} := by
      rintro δ ⟨g', hg'⟩ ⟨g, hg⟩
      obtain ⟨z', hz', e'⟩ := (inv_mul_mem_center_iff' _ _).mp hg'
      obtain ⟨z, hz, e⟩ := (inv_mul_mem_center_iff' _ _).mp hg
      have hδ : δ = g * (t * z) * (Matrix.GeneralLinearGroup.map (σ : L →+* L) g)⁻¹ := by rw [← e]; group
      have hrel : t' * z' = (g⁻¹ * g')⁻¹ * (t * z) * Matrix.GeneralLinearGroup.map (σ : L →+* L) (g⁻¹ * g') := by
        rw [← e', hδ, map_mul, map_inv]; group
      have hrel' : t * z = (g'⁻¹ * g)⁻¹ * (t' * z') * Matrix.GeneralLinearGroup.map (σ : L →+* L) (g'⁻¹ * g) := by
        rw [hrel, map_mul, map_mul, map_inv, map_inv]; group
      ext γ
      exact ⟨fun h => memI_mono σ hz hz' hrel h, fun h => memI_mono σ hz' hz hrel' h⟩
    have meet_iff : ({δ : GL (Fin 2) L | ∃ g : GL (Fin 2) L, t'⁻¹ * (g⁻¹ * δ * Matrix.GeneralLinearGroup.map (σ : L →+* L) g) ∈
            Subgroup.center (GL (Fin 2) L)} ∩
          {δ : GL (Fin 2) L | ∃ g : GL (Fin 2) L, t⁻¹ * (g⁻¹ * δ * Matrix.GeneralLinearGroup.map (σ : L →+* L) g) ∈
            Subgroup.center (GL (Fin 2) L)}).Nonempty ↔
        {δ : GL (Fin 2) L | ∃ g : GL (Fin 2) L, t'⁻¹ * (g⁻¹ * δ * Matrix.GeneralLinearGroup.map (σ : L →+* L) g) ∈
            Subgroup.center (GL (Fin 2) L)} =
          {δ : GL (Fin 2) L | ∃ g : GL (Fin 2) L, t⁻¹ * (g⁻¹ * δ * Matrix.GeneralLinearGroup.map (σ : L →+* L) g) ∈
            Subgroup.center (GL (Fin 2) L)} := by
      constructor
      · rintro ⟨δ, h', h⟩; exact key δ h' h
      · intro h; exact ⟨t, by rw [h]; exact self_memI σ t, self_memI σ t⟩
    refine ⟨meet_iff, ?_⟩

    constructor
    · intro h
      have ht'mem : t' ∈ {δ : GL (Fin 2) L | ∃ g : GL (Fin 2) L,
          t⁻¹ * (g⁻¹ * δ * Matrix.GeneralLinearGroup.map (σ : L →+* L) g) ∈ Subgroup.center (GL (Fin 2) L)} :=
        h ▸ self_memI σ t'
      obtain ⟨g, hg⟩ := ht'mem
      obtain ⟨z, hz, e⟩ := (inv_mul_mem_center_iff' _ _).mp hg
      obtain ⟨c, hc0, hcz⟩ := scaled hz
      obtain ⟨htz, -⟩ := diag_tz ht hz
      have hrel : ∃ g₁ : GL (Fin 2) L, t' = g₁⁻¹ * (t * z) * Matrix.GeneralLinearGroup.map (σ : L →+* L) g₁ :=
        ⟨g⁻¹, by rw [← e, map_inv]; group⟩
      have E := (LT.TwistedNorm.exists_eq_inv_mul_mul_map_iff_norm_eq_of_diagonal hgen (t * z) t' htz ht').2.2.mp hrel
      refine ⟨c, hc0, ?_⟩
      rw [hcz, hcz, map_mul, map_mul] at E
      exact E
    · rintro ⟨ζ, hζ, hnorms⟩
      have hzc : scalarGL ζ hζ ∈ Subgroup.center (GL (Fin 2) L) := scalarGL_mem_center _ _
      obtain ⟨c, hc0, hcz⟩ := scaled hzc
      have hcval : c = ζ := by
        have h := hcz 1 0 0
        simp only [Units.val_one, one_mul, scalarGL_val, Matrix.smul_apply, Matrix.one_apply_eq,
          smul_eq_mul, mul_one] at h
        exact h.symm
      obtain ⟨htz, -⟩ := diag_tz (z := scalarGL ζ hζ) ht hzc
      obtain ⟨g₁, hg₁⟩ := (LT.TwistedNorm.exists_eq_inv_mul_mul_map_iff_norm_eq_of_diagonal hgen
        (t * scalarGL ζ hζ) t' htz ht').2.2.mpr (by rw [hcz, hcz, map_mul, map_mul, hcval]; exact hnorms)
      apply key t' (self_memI σ t')
      refine ⟨g₁⁻¹, ?_⟩
      rw [inv_mul_mem_center_iff']
      exact ⟨scalarGL ζ hζ, hzc, by rw [hg₁, map_inv]; group⟩
