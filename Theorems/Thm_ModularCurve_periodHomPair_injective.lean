module
public import Mathlib
public import Definitions.Def_Gamma0HeckeOperatorHom
public import Definitions.Def_ModularCurve_PeriodHomPair
public import P2M.Util
public import P2M.Sol.S_ModularCurve_periodHomPair_injective
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

theorem ModularCurve.periodHomPair_injective (N : ℕ) [NeZero N] :
    Function.Injective (ModularCurve.periodHomPair N) := by p2m_exact_reverting @_root_.P2MW.S_ModularCurve_periodHomPair_injective.solution
