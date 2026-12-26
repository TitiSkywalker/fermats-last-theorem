module
public import Definitions.Def_WeierstrassCurve_ModularityLiftingConductor
public import P2M.Util
public import P2M.Sol.S_WeierstrassCurve_IsModularModelOfExactConductorLevel_isModularModelOfConductorLevel
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

theorem WeierstrassCurve.IsModularModelOfExactConductorLevel.isModularModelOfConductorLevel
    {W : WeierstrassCurve ℤ}
    (h : W.IsModularModelOfExactConductorLevel) : W.IsModularModelOfConductorLevel := by p2m_exact_reverting @_root_.P2MW.S_WeierstrassCurve_IsModularModelOfExactConductorLevel_isModularModelOfConductorLevel.solution
