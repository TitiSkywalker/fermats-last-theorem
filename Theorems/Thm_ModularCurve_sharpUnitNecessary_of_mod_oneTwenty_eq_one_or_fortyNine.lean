module
public import Definitions.Def_ModularCurve_EtaQuotient
public import P2M.Util
public import P2M.Sol.S_ModularCurve_sharpUnitNecessary_of_mod_oneTwenty_eq_one_or_fortyNine
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

theorem ModularCurve.sharpUnitNecessary_of_mod_oneTwenty_eq_one_or_fortyNine (ℓ : ℕ) [Fact (Nat.Prime ℓ)] (h : ℓ % 120 = 1 ∨ ℓ % 120 = 49) : ModularCurve.SharpUnitNecessary ℓ := by p2m_exact_reverting @_root_.P2MW.S_ModularCurve_sharpUnitNecessary_of_mod_oneTwenty_eq_one_or_fortyNine.solution
