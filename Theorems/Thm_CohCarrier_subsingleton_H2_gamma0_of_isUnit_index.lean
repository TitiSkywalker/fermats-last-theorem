module
public import Mathlib
public import Definitions.Def_CohCarrier_Level
public import P2M.Util
public import P2M.Sol.S_CohCarrier_subsingleton_H2_gamma0_of_isUnit_index
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

theorem CohCarrier.subsingleton_H2_gamma0_of_isUnit_index
    {k : Type} [CommRing k] (M r : ℕ) [NeZero M] (hrM : r ∣ M) (hr : 4 ≤ r)
    (H : Subgroup (ZMod M)ˣ) (hH : ∀ u ∈ H, ZMod.castHom hrM (ZMod r) (u : ZMod M) = 1)
    (hunit : IsUnit ((H.index : ℕ) : k))
    (A : Rep k ↥(CongruenceSubgroup.Gamma0 M)) : Subsingleton (groupCohomology A 2) := by p2m_exact_reverting @_root_.P2MW.S_CohCarrier_subsingleton_H2_gamma0_of_isUnit_index.solution
