module
public import Definitions.Def_ModularCurve_TateFormal
public import P2M.Util
public import P2M.Sol.S_ModularCurve_c4_tatePowerSeries
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
attribute [-simp] ModularCurve.coeffEmb_coeff ModularCurve.coeffMap_coeff ModularCurve.coeffMap_id ModularCurve.coeffMap_single

open PowerSeries HahnSeries ModularCurve
theorem ModularCurve.c4_tatePowerSeries : tatePowerSeries.c₄ = eisenstein4 := by p2m_exact_reverting @_root_.P2MW.S_ModularCurve_c4_tatePowerSeries.solution
