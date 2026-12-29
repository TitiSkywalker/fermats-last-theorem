module
public import Mathlib
public import P2M.Util
public import P2M.Sol.S_AdicCompletion_isNoetherianRing_of_isNoetherianRing
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

universe u

theorem AdicCompletion.isNoetherianRing_of_isNoetherianRing {R : Type u} [CommRing R]
    [IsNoetherianRing R] (I : Ideal R) : IsNoetherianRing (AdicCompletion I R) := by p2m_exact_reverting @_root_.P2MW.S_AdicCompletion_isNoetherianRing_of_isNoetherianRing.solution
