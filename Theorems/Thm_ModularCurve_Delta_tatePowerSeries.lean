module
public import Definitions.Def_ModularCurve_TateFormal
public import P2M.Util
public import P2M.Sol.S_ModularCurve_Delta_tatePowerSeries
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open PowerSeries HahnSeries ModularCurve
theorem ModularCurve.Delta_tatePowerSeries :
    tatePowerSeries.Δ = PowerSeries.X * dedekindEtaUnit := by p2m_exact_reverting @_root_.P2MW.S_ModularCurve_Delta_tatePowerSeries.solution
