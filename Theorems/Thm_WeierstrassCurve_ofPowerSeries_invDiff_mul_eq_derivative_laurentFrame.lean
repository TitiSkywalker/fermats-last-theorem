module
public import Mathlib
public import Definitions.Def_FormalGroup_NSeries
public import Definitions.Def_FormalGroup_DrinfeldBasis
public import Definitions.Def_WeierstrassCurve_FormalGroupLaw
public import Definitions.Def_WeierstrassCurve_FormalGroup
public import Definitions.Def_WeierstrassCurve_HasseInvariant
public import Definitions.Def_FormalGroup_PointTransport
public import P2M.Util
public import P2M.Sol.S_WeierstrassCurve_ofPowerSeries_invDiff_mul_eq_derivative_laurentFrame
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

open FormalGroup

theorem WeierstrassCurve.ofPowerSeries_invDiff_mul_eq_derivative_laurentFrame
    {R : Type*} [CommRing R] (W : WeierstrassCurve R) (G : FormalGroup R)
    (hG : G.toPowerSeries = W.formalGroupLawFixed) :
    HahnSeries.ofPowerSeries ℤ R G.invDiff *
        (2 * (-(HahnSeries.single (-3 : ℤ) (1 : R) * HahnSeries.ofPowerSeries ℤ R W.wUnitFactor)) + HahnSeries.C W.a₁ * (HahnSeries.single (-2 : ℤ) (1 : R) * HahnSeries.ofPowerSeries ℤ R W.wUnitFactor) + HahnSeries.C W.a₃)
      = LaurentSeries.derivative R (HahnSeries.single (-2 : ℤ) (1 : R) * HahnSeries.ofPowerSeries ℤ R W.wUnitFactor) := by p2m_exact_reverting @_root_.P2MW.S_WeierstrassCurve_ofPowerSeries_invDiff_mul_eq_derivative_laurentFrame.solution
