module
public import Mathlib
public import Definitions.Def_ModularCurve_GenusNumerics
public import P2M.Util
public import P2M.Sol.S_ModularCurve_genusFormula_nine
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

theorem ModularCurve.genusFormula_nine : ModularCurve.genusFormula 9 = 0 := by p2m_exact_reverting @_root_.P2MW.S_ModularCurve_genusFormula_nine.solution
