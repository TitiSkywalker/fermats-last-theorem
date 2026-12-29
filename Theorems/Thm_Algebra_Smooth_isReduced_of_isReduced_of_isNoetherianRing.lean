module
public import Mathlib
public import P2M.Util
public import P2M.Sol.S_Algebra_Smooth_isReduced_of_isReduced_of_isNoetherianRing
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

universe u

theorem Algebra.Smooth.isReduced_of_isReduced_of_isNoetherianRing
    (R S : Type u) [CommRing R] [CommRing S] [Algebra R S] [Algebra.Smooth R S]
    [IsReduced R] [IsNoetherianRing R] : IsReduced S := by p2m_exact_reverting @_root_.P2MW.S_Algebra_Smooth_isReduced_of_isReduced_of_isNoetherianRing.solution
