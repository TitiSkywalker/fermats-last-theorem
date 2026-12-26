module
public import Mathlib
public import Definitions.Def_LocalRing_PrincipalUnits
public import P2M.Util
public import P2M.Sol.S_IsLocalRing_index_principalUnits_one
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false
open IsLocalRing
theorem IsLocalRing.index_principalUnits_one {R : Type*} [CommRing R] [IsLocalRing R] :
    (principalUnits R 1).index = Nat.card (ResidueField R)ˣ := by p2m_exact_reverting @_root_.P2MW.S_IsLocalRing_index_principalUnits_one.solution
