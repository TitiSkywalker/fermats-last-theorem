module
public import Mathlib
public import P2M.Util
public import P2M.Sol.S_IsArtinianRing_finite_of_isLocalRing_of_finite_residueField
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

open IsLocalRing

theorem IsArtinianRing.finite_of_isLocalRing_of_finite_residueField
    (C : Type) [CommRing C] [IsLocalRing C] [IsArtinianRing C] [Finite (ResidueField C)] : Finite C := by p2m_exact_reverting @_root_.P2MW.S_IsArtinianRing_finite_of_isLocalRing_of_finite_residueField.solution
