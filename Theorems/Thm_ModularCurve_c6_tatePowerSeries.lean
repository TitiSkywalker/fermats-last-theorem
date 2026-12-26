module
public import Definitions.Def_ModularCurve_TateFormal
public import P2M.Util
public import P2M.Sol.S_ModularCurve_c6_tatePowerSeries
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
attribute [-simp] ModularCurve.coeffEmb_coeff ModularCurve.coeffMap_coeff ModularCurve.coeffMap_id ModularCurve.coeffMap_single

open PowerSeries HahnSeries ModularCurve
theorem ModularCurve.c6_tatePowerSeries : tatePowerSeries.c₆ = -eisenstein6 := by p2m_exact_reverting @_root_.P2MW.S_ModularCurve_c6_tatePowerSeries.solution
