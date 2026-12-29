module
public import Mathlib
public import Definitions.Def_FormalGroup_NSeries
public import Definitions.Def_FormalGroup_DrinfeldBasis
public import Definitions.Def_FormalGroup_PointTransport
public import Definitions.Def_WeierstrassCurve_FormalGroupLaw
public import Definitions.Def_WeierstrassCurve_VariableChangeSeries
public import P2M.Util
public import P2M.Sol.S_WeierstrassCurve_variableChangeSeries_one
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

universe u

open FormalGroup IsLocalRing

theorem WeierstrassCurve.variableChangeSeries_one
    {R : Type u} [CommRing R] (W : WeierstrassCurve R) :
    W.variableChangeSeries 1 = PowerSeries.X := by p2m_exact_reverting @_root_.P2MW.S_WeierstrassCurve_variableChangeSeries_one.solution
