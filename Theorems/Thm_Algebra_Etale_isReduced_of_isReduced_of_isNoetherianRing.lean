module
public import Mathlib
public import P2M.Util
public import P2M.Sol.S_Algebra_Etale_isReduced_of_isReduced_of_isNoetherianRing
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

universe u

theorem Algebra.Etale.isReduced_of_isReduced_of_isNoetherianRing
    (R S : Type u) [CommRing R] [CommRing S] [Algebra R S]
    [IsNoetherianRing R] [_root_.IsReduced R] [Algebra.Etale R S] :
    _root_.IsReduced S := by p2m_exact_reverting @_root_.P2MW.S_Algebra_Etale_isReduced_of_isReduced_of_isNoetherianRing.solution
