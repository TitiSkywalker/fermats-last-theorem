module
public import Mathlib
public import Definitions.Def_WeierstrassCurve_ConductorLevel
public import Definitions.Def_WeierstrassCurve_ModularityLiftingConductor
public import P2M.Util
public import P2M.Sol.S_WeierstrassCurve_isModularModelOfExactConductorLevel_of_level_conductorLevel
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false
theorem WeierstrassCurve.isModularModelOfExactConductorLevel_of_level_conductorLevel
    (W : WeierstrassCurve ℤ) (hΔ : W.Δ ≠ 0) (h : W.IsModularModelOfLevel W.conductorLevel) :
    W.IsModularModelOfExactConductorLevel := by p2m_exact_reverting @_root_.P2MW.S_WeierstrassCurve_isModularModelOfExactConductorLevel_of_level_conductorLevel.solution
