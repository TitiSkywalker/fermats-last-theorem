module
public import Definitions.Def_WeierstrassCurve_FormalGroupLaw
public import P2M.Util
public import P2M.Sol.S_WeierstrassCurve_formalGroupLawFixed_comm_of_commRing
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
attribute [-instance] WeierstrassCurve.instIsCommFormalGroup

set_option autoImplicit false

theorem WeierstrassCurve.formalGroupLawFixed_comm_of_commRing
    {R : Type*} [CommRing R] (W : WeierstrassCurve R) :
    W.formalGroupLawFixed =
      MvPowerSeries.subst ![MvPowerSeries.X 1, MvPowerSeries.X 0] W.formalGroupLawFixed := by p2m_exact_reverting @_root_.P2MW.S_WeierstrassCurve_formalGroupLawFixed_comm_of_commRing.solution
