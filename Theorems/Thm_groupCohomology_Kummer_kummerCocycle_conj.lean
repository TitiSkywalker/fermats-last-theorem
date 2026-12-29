module
public import Mathlib
public import Definitions.Def_GroupCohomology_Kummer
public import P2M.Util
public import P2M.Sol.S_groupCohomology_Kummer_kummerCocycle_conj
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

universe u v

open groupCohomology groupCohomology.Kummer
theorem groupCohomology.Kummer.kummerCocycle_conj
    {k Ω : Type} [Field k] [Field Ω] [Algebra k Ω] (α : Ωˣ) (g σ : Ω ≃ₐ[k] Ω) :
    kummerCocycle (g • α) (g * σ * g⁻¹) = g • kummerCocycle α σ := by p2m_exact_reverting @_root_.P2MW.S_groupCohomology_Kummer_kummerCocycle_conj.solution
