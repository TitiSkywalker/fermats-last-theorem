module
public import Mathlib
public import Definitions.Def_GaloisRep_Flat
public import P2M.Util
public import P2M.Sol.S_GaloisRep_irreducible_natCast_ratLocalizedAt
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

theorem GaloisRep.irreducible_natCast_ratLocalizedAt (q : ℕ) (hq : q.Prime) :
    Irreducible ((q : ℕ) : GaloisRep.ratLocalizedAt q) := by p2m_exact_reverting @_root_.P2MW.S_GaloisRep_irreducible_natCast_ratLocalizedAt.solution
