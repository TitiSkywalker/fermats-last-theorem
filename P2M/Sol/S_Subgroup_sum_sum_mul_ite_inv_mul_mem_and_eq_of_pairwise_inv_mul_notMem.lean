module

public import Mathlib
public import P2M.Util

set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_Subgroup_sum_sum_mul_ite_inv_mul_mem_and_eq_of_pairwise_inv_mul_notMem

set_option autoImplicit false

open scoped Classical in
theorem solution
    {G : Type*} [Group G] (A V : Subgroup G) (Fa Ft : Finset G) (c : G → G → ℂ)
    (hFa : ∀ α ∈ Fa, ∀ α' ∈ Fa, α ≠ α' → α⁻¹ * α' ∉ A)
    (hFt : ∀ τ ∈ Ft, ∀ τ' ∈ Ft, τ ≠ τ' → τ⁻¹ * τ' ∉ V)
    (a t α τ : G) (hα : α ∈ Fa) (hτ : τ ∈ Ft) (hA : a⁻¹ * α ∈ A) (hV : t⁻¹ * τ ∈ V) :
    (∑ α' ∈ Fa, ∑ τ' ∈ Ft, c α' τ' * (if a⁻¹ * α' ∈ A ∧ t⁻¹ * τ' ∈ V then 1 else 0)) = c α τ := by
  classical
  have hαu : ∀ α' ∈ Fa, a⁻¹ * α' ∈ A → α' = α := by
    intro α' hα' hA'
    by_contra hne
    apply hFa α hα α' hα' (Ne.symm hne)
    have : α⁻¹ * α' = (a⁻¹ * α)⁻¹ * (a⁻¹ * α') := by group
    rw [this]
    exact A.mul_mem (A.inv_mem hA) hA'
  have hτu : ∀ τ' ∈ Ft, t⁻¹ * τ' ∈ V → τ' = τ := by
    intro τ' hτ' hV'
    by_contra hne
    apply hFt τ hτ τ' hτ' (Ne.symm hne)
    have : τ⁻¹ * τ' = (t⁻¹ * τ)⁻¹ * (t⁻¹ * τ') := by group
    rw [this]
    exact V.mul_mem (V.inv_mem hV) hV'
  rw [Finset.sum_eq_single_of_mem α hα]
  · rw [Finset.sum_eq_single_of_mem τ hτ]
    · rw [if_pos ⟨hA, hV⟩, mul_one]
    · intro τ' hτ' hne
      rw [if_neg, mul_zero]
      exact fun h => hne (hτu τ' hτ' h.2)
  · intro α' hα' hne
    refine Finset.sum_eq_zero fun τ' _ => ?_
    rw [if_neg, mul_zero]
    exact fun h => hne (hαu α' hα' h.1)

end S_Subgroup_sum_sum_mul_ite_inv_mul_mem_and_eq_of_pairwise_inv_mul_notMem
end P2MW
end

-- merged from Theorems/Thm_Subgroup_sum_sum_mul_ite_inv_mul_mem_and_eq_of_pairwise_inv_mul_notMem.lean
section
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false
open scoped Classical in

theorem Subgroup.sum_sum_mul_ite_inv_mul_mem_and_eq_of_pairwise_inv_mul_notMem
    {G : Type*} [Group G] (A V : Subgroup G) (Fa Ft : Finset G) (c : G → G → ℂ)
    (hFa : ∀ α ∈ Fa, ∀ α' ∈ Fa, α ≠ α' → α⁻¹ * α' ∉ A)
    (hFt : ∀ τ ∈ Ft, ∀ τ' ∈ Ft, τ ≠ τ' → τ⁻¹ * τ' ∉ V)
    (a t α τ : G) (hα : α ∈ Fa) (hτ : τ ∈ Ft) (hA : a⁻¹ * α ∈ A) (hV : t⁻¹ * τ ∈ V) :
    (∑ α' ∈ Fa, ∑ τ' ∈ Ft, c α' τ' * (if a⁻¹ * α' ∈ A ∧ t⁻¹ * τ' ∈ V then 1 else 0)) = c α τ := by p2m_exact_reverting @_root_.P2MW.S_Subgroup_sum_sum_mul_ite_inv_mul_mem_and_eq_of_pairwise_inv_mul_notMem.solution

end
