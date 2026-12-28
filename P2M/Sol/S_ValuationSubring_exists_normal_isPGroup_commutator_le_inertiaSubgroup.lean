module

public import Mathlib
public import P2M.Sol.S_ValuationSubring_exists_normal_commutator_mem_of_isDiscreteValuationRing
public import P2M.Sol.S_ValuationSubring_isPGroup_of_forall_mem_iff_smul_sub_mem_sq
public import P2M.Util

set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_ValuationSubring_exists_normal_isPGroup_commutator_le_inertiaSubgroup

set_option autoImplicit false

universe u v

theorem solution
    (K : Type u) [Field K] {L : Type v} [Field L] [Algebra K L] [FiniteDimensional K L] [IsGalois K L]
    (A : ValuationSubring L) [IsDiscreteValuationRing ↥A]
    (p : ℕ) [Fact p.Prime] (hp : (p : ↥A) ∈ IsLocalRing.maximalIdeal ↥A) :
    ∃ Pw : Subgroup ↥(A.inertiaSubgroup K),
      (∀ σ : ↥(A.inertiaSubgroup K), σ ∈ Pw ↔
        ∀ ϖ : ↥A, Irreducible ϖ →
          ((σ : ↥(A.decompositionSubgroup K)) • ϖ - ϖ : ↥A) ∈ IsLocalRing.maximalIdeal ↥A ^ 2) ∧
      Pw.Normal ∧ IsPGroup p ↥Pw ∧
      ∀ a b : ↥(A.inertiaSubgroup K), a⁻¹ * b⁻¹ * a * b ∈ Pw := by
  obtain ⟨Pw, hmem, hN, hcomm⟩ :=
    ValuationSubring.exists_normal_commutator_mem_of_isDiscreteValuationRing K A
  exact ⟨Pw, hmem, hN, ValuationSubring.isPGroup_of_forall_mem_iff_smul_sub_mem_sq K A p hp Pw hmem, hcomm⟩

end S_ValuationSubring_exists_normal_isPGroup_commutator_le_inertiaSubgroup
end P2MW
end

-- merged from Theorems/Thm_ValuationSubring_exists_normal_isPGroup_commutator_le_inertiaSubgroup.lean
section
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

universe u v

theorem ValuationSubring.exists_normal_isPGroup_commutator_le_inertiaSubgroup
    (K : Type u) [Field K] {L : Type v} [Field L] [Algebra K L] [FiniteDimensional K L] [IsGalois K L]
    (A : ValuationSubring L) [IsDiscreteValuationRing ↥A]
    (p : ℕ) [Fact p.Prime] (hp : (p : ↥A) ∈ IsLocalRing.maximalIdeal ↥A) :
    ∃ Pw : Subgroup ↥(A.inertiaSubgroup K),
      (∀ σ : ↥(A.inertiaSubgroup K), σ ∈ Pw ↔
        ∀ ϖ : ↥A, Irreducible ϖ →
          ((σ : ↥(A.decompositionSubgroup K)) • ϖ - ϖ : ↥A) ∈ IsLocalRing.maximalIdeal ↥A ^ 2) ∧
      Pw.Normal ∧ IsPGroup p ↥Pw ∧
      ∀ a b : ↥(A.inertiaSubgroup K), a⁻¹ * b⁻¹ * a * b ∈ Pw := by p2m_exact_reverting @_root_.P2MW.S_ValuationSubring_exists_normal_isPGroup_commutator_le_inertiaSubgroup.solution

end
