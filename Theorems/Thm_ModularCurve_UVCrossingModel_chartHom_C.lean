module
public import Mathlib
public import Definitions.Def_ModularCurve_UVCrossingChart
public import P2M.Util
public import P2M.Sol.S_ModularCurve_UVCrossingModel_chartHom_C
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open ModularCurve ModularCurve.UVCrossingModel
theorem ModularCurve.UVCrossingModel.chartHom_C {W : Type*} [CommRing W] (π : W) (w : W) : chartHom π (PowerSeries.C w) = const π w := by p2m_exact_reverting @_root_.P2MW.S_ModularCurve_UVCrossingModel_chartHom_C.solution
