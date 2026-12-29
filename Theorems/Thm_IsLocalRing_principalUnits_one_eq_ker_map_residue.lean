module
public import Mathlib
public import Definitions.Def_LocalRing_PrincipalUnits
public import P2M.Util
public import P2M.Sol.S_IsLocalRing_principalUnits_one_eq_ker_map_residue
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false
open IsLocalRing
theorem IsLocalRing.principalUnits_one_eq_ker_map_residue {R : Type*} [CommRing R] [IsLocalRing R] :
    principalUnits R 1 = (Units.map (residue R : R →* ResidueField R)).ker := by p2m_exact_reverting @_root_.P2MW.S_IsLocalRing_principalUnits_one_eq_ker_map_residue.solution
