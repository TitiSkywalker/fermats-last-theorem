module
public import Mathlib.RingTheory.LocalRing.Defs
public import Mathlib.RingTheory.Ideal.Quotient.Basic
public import P2M.Util
public import P2M.Sol.S_IsLocalRing_quotient_of_ne_top
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

theorem IsLocalRing.quotient_of_ne_top
    {A : Type} [CommRing A] [IsLocalRing A] (I : Ideal A) (hI : I ≠ ⊤) :
    IsLocalRing (A ⧸ I) := by p2m_exact_reverting @_root_.P2MW.S_IsLocalRing_quotient_of_ne_top.solution
