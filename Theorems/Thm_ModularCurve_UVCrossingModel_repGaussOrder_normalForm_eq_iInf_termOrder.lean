module
public import Mathlib
public import Definitions.Def_ModularCurve_UVCrossingModel
public import Definitions.Def_ModularCurve_UVCrossingGaussOrder
public import Definitions.Def_ModularCurve_UVCrossingDominantIndices
public import P2M.Util
public import P2M.Sol.S_ModularCurve_UVCrossingModel_repGaussOrder_normalForm_eq_iInf_termOrder
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

universe u

open ModularCurve ModularCurve.UVCrossingModel IsLocalRing

theorem ModularCurve.UVCrossingModel.repGaussOrder_normalForm_eq_iInf_termOrder
    {W : Type u} [CommRing W] (v : W → ℕ∞) (hv0 : v 0 = ⊤) (E t : ℕ) (ab : PowerSeries W × PowerSeries W)
    (hb : PowerSeries.constantCoeff ab.2 = 0) :
    repGaussOrder v E t (inU ab.1 + inV ab.2) = ⨅ n : ℤ, termOrder v E t ab n := by p2m_exact_reverting @_root_.P2MW.S_ModularCurve_UVCrossingModel_repGaussOrder_normalForm_eq_iInf_termOrder.solution
