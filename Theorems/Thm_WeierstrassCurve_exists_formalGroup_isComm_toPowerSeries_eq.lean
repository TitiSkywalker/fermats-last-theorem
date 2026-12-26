module
public import Mathlib
public import Definitions.Def_WeierstrassCurve_FormalGroupLaw
public import P2M.Util
public import P2M.Sol.S_WeierstrassCurve_exists_formalGroup_isComm_toPowerSeries_eq
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
attribute [-instance] WeierstrassCurve.instIsCommFormalGroup

set_option autoImplicit false

universe u

theorem WeierstrassCurve.exists_formalGroup_isComm_toPowerSeries_eq
    {R : Type u} [CommRing R] (W : WeierstrassCurve R) :
    ∃ (F : FormalGroup R) (_ : F.IsComm), F.toPowerSeries = W.formalGroupLawFixed := by p2m_exact_reverting @_root_.P2MW.S_WeierstrassCurve_exists_formalGroup_isComm_toPowerSeries_eq.solution
