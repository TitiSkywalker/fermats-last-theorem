module
public import Definitions.Def_ModularCurve_EtaQuotient
public import Definitions.Def_NumberTheory_DedekindSum
public import P2M.Util
public import P2M.Sol.S_ModularCurve_sharpUnitNecessary_of_mod_sixty_eq_thirtySeven
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

theorem ModularCurve.sharpUnitNecessary_of_mod_sixty_eq_thirtySeven (i : ℕ) : ModularCurve.SharpUnitNecessary (60 * i + 37) := by p2m_exact_reverting @_root_.P2MW.S_ModularCurve_sharpUnitNecessary_of_mod_sixty_eq_thirtySeven.solution
