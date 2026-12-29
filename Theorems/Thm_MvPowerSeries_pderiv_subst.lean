module
public import Mathlib
public import Definitions.Def_FormalGroup_NSeries
public import Definitions.Def_FormalGroup_DrinfeldBasis
public import Definitions.Def_WeierstrassCurve_FormalGroupLaw
public import Definitions.Def_WeierstrassCurve_FormalGroup
public import Definitions.Def_WeierstrassCurve_HasseInvariant
public import Definitions.Def_FormalGroup_PointTransport
public import P2M.Util
public import P2M.Sol.S_MvPowerSeries_pderiv_subst
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

open FormalGroup

theorem MvPowerSeries.pderiv_subst
    {σ : Type*} {R : Type*} [CommRing R] (i : σ) (a : MvPowerSeries σ R)
    (ha : MvPowerSeries.constantCoeff a = 0) (h : PowerSeries R) :
    MvPowerSeries.pderivLin i (PowerSeries.subst a h) =
      PowerSeries.subst a (PowerSeries.derivative R h) * MvPowerSeries.pderivLin i a := by p2m_exact_reverting @_root_.P2MW.S_MvPowerSeries_pderiv_subst.solution
