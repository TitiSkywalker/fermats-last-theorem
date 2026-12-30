module
public import Definitions.Def_WeierstrassCurve_FormalGroupLaw
public import P2M.Util
public import P2M.Sol.S_WeierstrassCurve_formalW_map_and_formalGroupLawFixed_map
public import Mathlib
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

open PowerSeries

theorem WeierstrassCurve.formalW_map_and_formalGroupLawFixed_map
    {R S : Type*} [CommRing R] [CommRing S] (W : WeierstrassCurve R) (f : R →+* S) :
    (W.map f).formalW = PowerSeries.map f W.formalW ∧
      (W.map f).formalGroupLawFixed = MvPowerSeries.map f W.formalGroupLawFixed := by p2m_exact_reverting @_root_.P2MW.S_WeierstrassCurve_formalW_map_and_formalGroupLawFixed_map.solution
