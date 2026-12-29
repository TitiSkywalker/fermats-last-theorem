module
public import Mathlib
public import P2M.Util
public import P2M.Sol.S_IsRegularLocalRing_isRegularRing_of_ringKrullDim_le_two
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

theorem IsRegularLocalRing.isRegularRing_of_ringKrullDim_le_two
    (R : Type) [CommRing R] [IsRegularLocalRing R] (hdim : ringKrullDim R ≤ 2) :
    IsRegularRing R := by p2m_exact_reverting @_root_.P2MW.S_IsRegularLocalRing_isRegularRing_of_ringKrullDim_le_two.solution
