module
public import Definitions.Def_ModularCurve_JqCoeff
public import P2M.Util
public import P2M.Sol.S_ModularCurve_jqModC_ne_zero
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open ModularCurve
theorem ModularCurve.jqModC_ne_zero (K : Type*) [CommRing K] [Nontrivial K] :
    jqModC K ≠ 0 := by p2m_exact_reverting @_root_.P2MW.S_ModularCurve_jqModC_ne_zero.solution
