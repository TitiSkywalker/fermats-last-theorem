module
public import Mathlib
public import Definitions.Def_WeierstrassCurve_ConductorLevel
public import Definitions.Def_WeierstrassCurve_ModularityLiftingConductor
public import P2M.Util
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_WeierstrassCurve_isModularModelOfExactConductorLevel_of_level_conductorLevel

set_option autoImplicit false

theorem solution
    (W : WeierstrassCurve ℤ) (hΔ : W.Δ ≠ 0) (h : W.IsModularModelOfLevel W.conductorLevel) :
    W.IsModularModelOfExactConductorLevel :=
  ⟨W.conductorLevel, W.conductorLevel_pos, W.squarefree_conductorLevel,
    fun _ hq => W.prime_dvd_conductorLevel_iff hΔ hq, h⟩
