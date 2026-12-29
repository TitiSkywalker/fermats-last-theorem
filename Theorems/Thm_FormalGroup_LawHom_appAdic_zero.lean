module
public import Mathlib
public import Definitions.Def_FormalGroup_NSeries
public import Definitions.Def_FormalGroup_DrinfeldBasis
public import Definitions.Def_FormalGroup_PointTransport
public import P2M.Util
public import P2M.Sol.S_FormalGroup_LawHom_appAdic_zero
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

open FormalGroup IsLocalRing

theorem FormalGroup.LawHom.appAdic_zero
    {R : Type*} [CommRing R] (I : Ideal R) [IsAdicComplete I R]
    {F G : FormalGroup R} (φ : FormalGroup.LawHom F G) :
    φ.appAdic I (0 : R) = 0 := by p2m_exact_reverting @_root_.P2MW.S_FormalGroup_LawHom_appAdic_zero.solution
