module
public import Mathlib
public import Definitions.Def_PDivisibleGroup_Dimension
public import P2M.Util
public import P2M.Sol.S_PDivisibleGroup_formallyEtale_level_of_hasDimension_zero
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

theorem PDivisibleGroup.formallyEtale_level_of_hasDimension_zero
    {R : Type} [CommRing R] {p h : ℕ} (G : PDivisibleGroup R p h) (hG : G.HasDimension 0) (v : ℕ) :
    Algebra.FormallyEtale R (G.level v) := by p2m_exact_reverting @_root_.P2MW.S_PDivisibleGroup_formallyEtale_level_of_hasDimension_zero.solution
