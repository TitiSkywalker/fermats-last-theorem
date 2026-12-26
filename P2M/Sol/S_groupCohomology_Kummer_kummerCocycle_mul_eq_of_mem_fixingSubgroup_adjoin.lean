module
public import Mathlib
public import Definitions.Def_GroupCohomology_Kummer
public import Theorems.Thm_groupCohomology_Kummer_kummerCocycle_mul_eq_of_apply_eq
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_groupCohomology_Kummer_kummerCocycle_mul_eq_of_mem_fixingSubgroup_adjoin

set_option autoImplicit false

universe u v

open groupCohomology groupCohomology.Kummer

theorem solution
    {K : Type u} {L : Type v} [Field K] [Field L] [Algebra K L]
    (α : Lˣ) (σ τ : L ≃ₐ[K] L) (hτ : τ ∈ (IntermediateField.adjoin K {(α : L)}).fixingSubgroup) :
    kummerCocycle α (σ * τ) = kummerCocycle α σ := by
  exact kummerCocycle_mul_eq_of_apply_eq α σ τ
    ((IntermediateField.mem_fixingSubgroup_iff _ _).1 hτ _
      (IntermediateField.subset_adjoin K _ (Set.mem_singleton _)))
