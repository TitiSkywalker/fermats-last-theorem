module
public import Mathlib
public import P2M.Util
public import P2M.Sol.S_IsRegularLocalRing_isDomain_and_isIntegrallyClosed_of_ringKrullDim_le_one
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

theorem IsRegularLocalRing.isDomain_and_isIntegrallyClosed_of_ringKrullDim_le_one
    (A : Type*) [CommRing A] [IsRegularLocalRing A] (h : ringKrullDim A ≤ 1) :
    IsDomain A ∧ IsIntegrallyClosed A := by p2m_exact_reverting @_root_.P2MW.S_IsRegularLocalRing_isDomain_and_isIntegrallyClosed_of_ringKrullDim_le_one.solution
