module
public import Definitions.Def_GaloisRep_Flat
public import P2M.Util
public import P2M.Sol.S_GaloisRep_isPrincipalIdealRing_ratLocalizedAt
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

theorem GaloisRep.isPrincipalIdealRing_ratLocalizedAt (p : ℕ) :
    IsPrincipalIdealRing (GaloisRep.ratLocalizedAt p) := by p2m_exact_reverting @_root_.P2MW.S_GaloisRep_isPrincipalIdealRing_ratLocalizedAt.solution
