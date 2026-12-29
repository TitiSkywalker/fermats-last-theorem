module
public import Mathlib
public import Definitions.Def_FormalGroup_NSeries
public import Definitions.Def_FormalGroup_DrinfeldBasis
public import Definitions.Def_FormalGroup_PointTransport
public import P2M.Util
public import P2M.Sol.S_FormalGroup_exists_isBaseChange
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

open FormalGroup IsLocalRing

theorem FormalGroup.exists_isBaseChange
    {R S : Type*} [CommRing R] [CommRing S] (F : FormalGroup R) (f : R →+* S) :
    ∃ G : FormalGroup S, F.IsBaseChange f G := by p2m_exact_reverting @_root_.P2MW.S_FormalGroup_exists_isBaseChange.solution
