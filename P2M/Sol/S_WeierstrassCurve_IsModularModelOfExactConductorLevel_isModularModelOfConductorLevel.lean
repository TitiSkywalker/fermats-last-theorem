module
public import Definitions.Def_WeierstrassCurve_ModularityLiftingConductor
public import P2M.Util
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_WeierstrassCurve_IsModularModelOfExactConductorLevel_isModularModelOfConductorLevel

theorem solution {W : WeierstrassCurve ℤ}
    (h : W.IsModularModelOfExactConductorLevel) : W.IsModularModelOfConductorLevel := by
  obtain ⟨N, hN, -, hiff, hmod⟩ := h
  exact ⟨N, hN, hmod, fun ℓ hℓ hdvd => (hiff ℓ hℓ).mpr hdvd⟩
