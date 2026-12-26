module
public import Definitions.Def_ModularCurve_UVCrossingChart
public import P2M.Util
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_ModularCurve_UVCrossingModel_chartHom_X

open ModularCurve ModularCurve.UVCrossingModel in
theorem solution {W : Type*} [CommRing W] (π : W) :
    chartHom π PowerSeries.X = S π :=
  by
  rw [chartHom_apply, PowerSeries.subst_X (hasSubst_sAmbient W), sAmbient, map_add, S_def]
  rfl
