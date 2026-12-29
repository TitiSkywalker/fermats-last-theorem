module
public import Mathlib
public import Definitions.Def_ModularCurve_X1
public import Definitions.Def_ModularCurve_HeckeDifferential
public import P2M.Util
public import P2M.Sol.S_ModularCurve_diffQExp_x1FunctionFieldBar_injective
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

theorem ModularCurve.diffQExp_x1FunctionFieldBar_injective (M : ℕ) [NeZero M] :
    Function.Injective ⇑(ModularCurve.diffQExp (ModularCurve.x1FunctionFieldBar M)) := by p2m_exact_reverting @_root_.P2MW.S_ModularCurve_diffQExp_x1FunctionFieldBar_injective.solution
