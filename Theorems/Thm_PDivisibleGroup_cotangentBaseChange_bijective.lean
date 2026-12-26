module
public import Mathlib
public import Definitions.Def_PDivisibleGroup_BaseChange
public import P2M.Util
public import P2M.Sol.S_PDivisibleGroup_cotangentBaseChange_bijective
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

theorem PDivisibleGroup.cotangentBaseChange_bijective
    {R : Type} [CommRing R] {p h : ℕ} (G : PDivisibleGroup R p h)
    (S : Type) [CommRing S] [Algebra R S] [Nontrivial S] (v : ℕ) :
    Function.Bijective (G.cotangentBaseChange S v) := by p2m_exact_reverting @_root_.P2MW.S_PDivisibleGroup_cotangentBaseChange_bijective.solution
