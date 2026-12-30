module

public import Mathlib
public import Theorems.Thm_ValuationSubring_exists_algEquiv_forall_mem_iff_of_isGalois_infinite
public import P2M.Util

set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_ValuationSubring_map_restrictNormalHom_decompositionSubgroup_eq

set_option autoImplicit false

open scoped Pointwise

namespace ValuationSubring
p2m_export "ValuationSubring" "comap subtype coe_mem_nonunits_iff mem_comap inertiaSubgroup ext nonunits mem_nonunits_iff mem_smul_pointwise_iff_exists decompositionSubgroup valuation_le_one_iff valuation exists_algEquiv_forall_mem_iff_of_isGalois_infinite"
namespace RestrictBrick
p2m_open "ValuationSubring"

open scoped Pointwise

variable {E F : Type*} [Field E] [Field F] [Algebra E F]

theorem mem_pointwise_smul_iff (A : ValuationSubring F) (σ : F ≃ₐ[E] F) (x : F) :
    x ∈ σ • A ↔ σ.symm x ∈ A := by
  rw [mem_smul_pointwise_iff_exists]
  constructor
  · rintro ⟨s, hs, rfl⟩
    simpa [AlgEquiv.smul_def] using hs
  · intro h
    exact ⟨σ.symm x, h, by simp [AlgEquiv.smul_def]⟩

theorem mem_decompositionSubgroup_iff (A : ValuationSubring F) (σ : F ≃ₐ[E] F) :
    σ ∈ A.decompositionSubgroup E ↔ ∀ x : F, σ x ∈ A ↔ x ∈ A := by
  rw [decompositionSubgroup, MulAction.mem_stabilizer_iff, SetLike.ext_iff]
  constructor
  · intro h x
    rw [← h (σ x), mem_pointwise_smul_iff, AlgEquiv.symm_apply_apply]
  · intro h x
    rw [mem_pointwise_smul_iff, ← h (σ.symm x), AlgEquiv.apply_symm_apply]

section Restrict

variable (L : IntermediateField E F) [Normal E L] (A : ValuationSubring F)

omit [Normal E L] in
theorem algebraMap_restrictNormalHom [Normal E L] (σ : F ≃ₐ[E] F) (y : L) :
    algebraMap L F (AlgEquiv.restrictNormalHom L σ y) = σ (algebraMap L F y) :=
  AlgEquiv.restrictNormalHom_apply L σ y

theorem map_restrictNormalHom_decompositionSubgroup_le :
    (A.decompositionSubgroup E).map (AlgEquiv.restrictNormalHom L) ≤
      (A.comap (algebraMap L F)).decompositionSubgroup E := by
  rintro _ ⟨σ, hσ, rfl⟩
  rw [SetLike.mem_coe] at hσ
  rw [mem_decompositionSubgroup_iff] at hσ ⊢
  intro y
  rw [mem_comap, mem_comap, algebraMap_restrictNormalHom]
  exact hσ _

theorem map_restrictNormalHom_decompositionSubgroup_eq [IsGalois E F] :
    (A.decompositionSubgroup E).map (AlgEquiv.restrictNormalHom L) =
      (A.comap (algebraMap L F)).decompositionSubgroup E := by
  refine le_antisymm (map_restrictNormalHom_decompositionSubgroup_le L A) fun τ hτ => ?_
  rw [mem_decompositionSubgroup_iff] at hτ
  obtain ⟨σ₀, rfl⟩ := AlgEquiv.restrictNormalHom_surjective (F := E) (K₁ := L) F τ
  haveI : IsGalois L F := IsGalois.tower_top_intermediateField L

  have hover : ∀ y : L, algebraMap L F y ∈ σ₀ • A ↔ y ∈ A.comap (algebraMap L F) := by
    intro y
    have := hτ ((AlgEquiv.restrictNormalHom L σ₀).symm y)
    rw [mem_comap, mem_comap, AlgEquiv.apply_symm_apply] at this
    have key : σ₀.symm (algebraMap L F y) =
        algebraMap L F ((AlgEquiv.restrictNormalHom L σ₀).symm y) := by
      apply σ₀.injective
      rw [AlgEquiv.apply_symm_apply, ← algebraMap_restrictNormalHom, AlgEquiv.apply_symm_apply]
    rw [mem_pointwise_smul_iff, mem_comap, key]
    exact this.symm
  obtain ⟨h, hh⟩ := exists_algEquiv_forall_mem_iff_of_isGalois_infinite (E := L) (F := F)
    (A.comap (algebraMap L F)) (σ₀ • A) A hover (fun y => mem_comap)

  refine ⟨(h.restrictScalars E) * σ₀, (mem_decompositionSubgroup_iff A _).mpr fun x => ?_, ?_⟩
  · rw [AlgEquiv.mul_apply, AlgEquiv.restrictScalars_apply, hh, mem_pointwise_smul_iff,
      AlgEquiv.symm_apply_apply]
  · rw [map_mul]
    convert one_mul _
    ext y
    rw [AlgEquiv.restrictNormalHom_apply, AlgEquiv.one_apply, AlgEquiv.restrictScalars_apply]
    exact h.commutes y

end Restrict

end ValuationSubring.RestrictBrick

theorem solution
    {E F : Type*} [Field E] [Field F] [Algebra E F] [IsGalois E F]
    (L : IntermediateField E F) [Normal E L] (A : ValuationSubring F) :
    (A.decompositionSubgroup E).map (AlgEquiv.restrictNormalHom L) =
      (A.comap (algebraMap L F)).decompositionSubgroup E :=
  ValuationSubring.RestrictBrick.map_restrictNormalHom_decompositionSubgroup_eq L A

end S_ValuationSubring_map_restrictNormalHom_decompositionSubgroup_eq
end P2MW
end

-- merged from Theorems/Thm_ValuationSubring_map_restrictNormalHom_decompositionSubgroup_eq.lean
section
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

open scoped Pointwise

theorem ValuationSubring.map_restrictNormalHom_decompositionSubgroup_eq
    {E F : Type*} [Field E] [Field F] [Algebra E F] [IsGalois E F]
    (L : IntermediateField E F) [Normal E L] (A : ValuationSubring F) :
    (A.decompositionSubgroup E).map (AlgEquiv.restrictNormalHom L) =
      (A.comap (algebraMap L F)).decompositionSubgroup E := by p2m_exact_reverting @_root_.P2MW.S_ValuationSubring_map_restrictNormalHom_decompositionSubgroup_eq.solution

end
