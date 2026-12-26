module
public import Mathlib
public import Definitions.Def_ModularCurve_UVCrossingChart
public import P2M.Util
public import P2M.Sol.S_ModularCurve_UVCrossingModel_crossingSwap_chartHom
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open ModularCurve ModularCurve.UVCrossingModel
theorem ModularCurve.UVCrossingModel.crossingSwap_chartHom {W : Type*} [CommRing W] (π : W) (f : PowerSeries W) : crossingSwap π (chartHom π f) = chartHom π f := by p2m_exact_reverting @_root_.P2MW.S_ModularCurve_UVCrossingModel_crossingSwap_chartHom.solution
