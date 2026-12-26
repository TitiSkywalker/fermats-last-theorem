module
public import Mathlib
public import Definitions.Def_LocalRing_PrincipalUnits
public import P2M.Util
public import P2M.Sol.S_IsLocalRing_exists_mem_principalUnits_coe_sub_one_eq
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false
open IsLocalRing
theorem IsLocalRing.exists_mem_principalUnits_coe_sub_one_eq {R : Type*} [CommRing R] [IsLocalRing R]
    {k : ℕ} (hk : 1 ≤ k) {x : R} (hx : x ∈ maximalIdeal R ^ k) :
    ∃ u ∈ principalUnits R k, (u : R) - 1 = x := by p2m_exact_reverting @_root_.P2MW.S_IsLocalRing_exists_mem_principalUnits_coe_sub_one_eq.solution
