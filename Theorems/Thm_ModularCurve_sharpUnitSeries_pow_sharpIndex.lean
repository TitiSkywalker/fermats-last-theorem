module
public import Definitions.Def_ModularCurve_EtaQuotient
public import P2M.Util
public import P2M.Sol.S_ModularCurve_sharpUnitSeries_pow_sharpIndex
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

theorem ModularCurve.sharpUnitSeries_pow_sharpIndex (ℓ : ℕ) [NeZero ℓ] : ModularCurve.sharpUnitSeries ℓ ^ ModularCurve.sharpIndex ℓ = ModularCurve.modularUnitSeries ℓ := by p2m_exact_reverting @_root_.P2MW.S_ModularCurve_sharpUnitSeries_pow_sharpIndex.solution
