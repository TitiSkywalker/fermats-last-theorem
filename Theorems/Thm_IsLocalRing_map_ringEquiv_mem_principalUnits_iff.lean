module
public import Mathlib
public import Definitions.Def_LocalRing_PrincipalUnits
public import P2M.Util
public import P2M.Sol.S_IsLocalRing_map_ringEquiv_mem_principalUnits_iff
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false
open IsLocalRing
theorem IsLocalRing.map_ringEquiv_mem_principalUnits_iff {R : Type*} [CommRing R] [IsLocalRing R]
    (σ : R ≃+* R) {k : ℕ} {u : Rˣ} :
    Units.map (σ : R →* R) u ∈ principalUnits R k ↔ u ∈ principalUnits R k := by p2m_exact_reverting @_root_.P2MW.S_IsLocalRing_map_ringEquiv_mem_principalUnits_iff.solution
