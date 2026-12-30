module

public import Mathlib
public import P2M.Util

set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_ValuationSubring_mem_inertiaSubgroup_map_subtype_iff

set_option autoImplicit false

open scoped Pointwise

namespace ValuationSubring
p2m_export "ValuationSubring" "comap subtype coe_mem_nonunits_iff mem_comap inertiaSubgroup ext nonunits mem_nonunits_iff mem_smul_pointwise_iff_exists decompositionSubgroup valuation_le_one_iff valuation"
namespace RestrictBrick
p2m_open "ValuationSubring"

open scoped Pointwise

variable {E F : Type*} [Field E] [Field F] [Algebra E F]

theorem mem_pointwise_smul_iff (A : ValuationSubring F) (σ : F ≃ₐ[E] F) (x : F) :
    x ∈ σ • A ↔ σ.symm x ∈ A := by
  rw [mem_smul_pointwise_iff_exists]
  constructor
  · rintro ⟨s, hs, rfl⟩
    simpa using hs
  · intro h
    exact ⟨σ.symm x, h, by simp⟩

theorem mem_decompositionSubgroup_iff (A : ValuationSubring F) (σ : F ≃ₐ[E] F) :
    σ ∈ A.decompositionSubgroup E ↔ ∀ x : F, σ x ∈ A ↔ x ∈ A := by
  rw [decompositionSubgroup, MulAction.mem_stabilizer_iff, SetLike.ext_iff]
  constructor
  · intro h x
    rw [← h (σ x), mem_pointwise_smul_iff, AlgEquiv.symm_apply_apply]
  · intro h x
    rw [mem_pointwise_smul_iff, ← h (σ.symm x), AlgEquiv.apply_symm_apply]

theorem mem_inertiaSubgroup_map_subtype_iff (A : ValuationSubring F) (σ : F ≃ₐ[E] F) :
    σ ∈ (A.inertiaSubgroup E).map (A.decompositionSubgroup E).subtype ↔
      (∀ x : F, σ x ∈ A ↔ x ∈ A) ∧ ∀ a : F, a ∈ A → σ a - a ∈ A.nonunits := by
  constructor
  · rintro ⟨δ, hδ, rfl⟩
    have hD := (mem_decompositionSubgroup_iff A (δ : F ≃ₐ[E] F)).mp δ.2
    refine ⟨hD, fun a ha => ?_⟩
    have hker : MulSemiringAction.toRingAut (A.decompositionSubgroup E) (IsLocalRing.ResidueField A) δ = 1 :=
      (MonoidHom.mem_ker).mp hδ
    have h1 := RingEquiv.congr_fun hker (IsLocalRing.residue A ⟨a, ha⟩)
    simp only [MulSemiringAction.toRingAut_apply, MulSemiringAction.toRingEquiv_apply,
      RingAut.one_apply] at h1
    rw [← IsLocalRing.ResidueField.residue_smul] at h1
    have h2 : (δ • (⟨a, ha⟩ : A)) - ⟨a, ha⟩ ∈ IsLocalRing.maximalIdeal A := Ideal.Quotient.eq.mp h1
    rw [← coe_mem_nonunits_iff] at h2
    simp at h2
    exact h2
  · rintro ⟨hD, hI⟩
    have hmem : σ ∈ A.decompositionSubgroup E := (mem_decompositionSubgroup_iff A σ).mpr hD
    refine ⟨⟨σ, hmem⟩, ?_, rfl⟩
    show (⟨σ, hmem⟩ : A.decompositionSubgroup E) ∈ A.inertiaSubgroup E
    rw [ValuationSubring.inertiaSubgroup, MonoidHom.mem_ker]
    ext r
    obtain ⟨a, rfl⟩ := IsLocalRing.residue_surjective r
    rw [MulSemiringAction.toRingAut_apply, MulSemiringAction.toRingEquiv_apply,
      ← IsLocalRing.ResidueField.residue_smul]
    change IsLocalRing.residue A _ = IsLocalRing.residue A a
    apply Ideal.Quotient.eq.mpr
    rw [← coe_mem_nonunits_iff]
    have h__af := hI a a.2
    simp at h__af ⊢
    exact h__af

section Restrict

variable (L : IntermediateField E F) [Normal E L] (A : ValuationSubring F)

end Restrict

end ValuationSubring.RestrictBrick

theorem solution
    {E F : Type*} [Field E] [Field F] [Algebra E F]
    (A : ValuationSubring F) (σ : F ≃ₐ[E] F) :
    σ ∈ (A.inertiaSubgroup E).map (A.decompositionSubgroup E).subtype ↔
      (∀ x : F, σ x ∈ A ↔ x ∈ A) ∧ ∀ a : F, a ∈ A → σ a - a ∈ A.nonunits :=
  ValuationSubring.RestrictBrick.mem_inertiaSubgroup_map_subtype_iff A σ

end S_ValuationSubring_mem_inertiaSubgroup_map_subtype_iff
end P2MW
end

-- merged from Theorems/Thm_ValuationSubring_mem_inertiaSubgroup_map_subtype_iff.lean
section
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

open scoped Pointwise

theorem ValuationSubring.mem_inertiaSubgroup_map_subtype_iff
    {E F : Type*} [Field E] [Field F] [Algebra E F]
    (A : ValuationSubring F) (σ : F ≃ₐ[E] F) :
    σ ∈ (A.inertiaSubgroup E).map (A.decompositionSubgroup E).subtype ↔
      (∀ x : F, σ x ∈ A ↔ x ∈ A) ∧ ∀ a : F, a ∈ A → σ a - a ∈ A.nonunits := by p2m_exact_reverting @_root_.P2MW.S_ValuationSubring_mem_inertiaSubgroup_map_subtype_iff.solution

end
