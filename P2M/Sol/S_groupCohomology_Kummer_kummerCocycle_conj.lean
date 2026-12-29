module
public import Mathlib
public import Definitions.Def_GroupCohomology_Kummer
public import P2M.Util
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_groupCohomology_Kummer_kummerCocycle_conj

set_option autoImplicit false

universe u v

open groupCohomology groupCohomology.Kummer

theorem solution
    {k Ω : Type} [Field k] [Field Ω] [Algebra k Ω] (α : Ωˣ) (g σ : Ω ≃ₐ[k] Ω) :
    kummerCocycle (g • α) (g * σ * g⁻¹) = g • kummerCocycle α σ := by
  rw [kummerCocycle_apply, kummerCocycle_apply, smul_units_div, ← mul_smul, ← mul_smul,
    inv_mul_cancel_right]
