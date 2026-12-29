module
public import Mathlib
public import P2M.Util
public import P2M.Sol.S_IsLocalRing_charP_residueField_of_natCast_mem_maximalIdeal
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

theorem IsLocalRing.charP_residueField_of_natCast_mem_maximalIdeal
    (A : Type*) [CommRing A] [IsLocalRing A] (p : ℕ) [Fact p.Prime]
    (hAp : (p : A) ∈ IsLocalRing.maximalIdeal A) :
    CharP (IsLocalRing.ResidueField A) p := by p2m_exact_reverting @_root_.P2MW.S_IsLocalRing_charP_residueField_of_natCast_mem_maximalIdeal.solution
