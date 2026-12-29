module
public import Mathlib
public import Definitions.Def_ModularCurve_XHOperators
public import P2M.Util
public import P2M.Sol.S_ModularCurve_finiteAlong_inclusion_xHFunctionFieldBar_x1FunctionFieldBar
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

theorem ModularCurve.finiteAlong_inclusion_xHFunctionFieldBar_x1FunctionFieldBar
    (M : ℕ) [NeZero M] (H : Subgroup (ZMod M)ˣ)
    (hle : ModularCurve.xHFunctionFieldBar M H ≤ ModularCurve.x1FunctionFieldBar M) :
    AlgebraicCurve.FiniteAlong (AlgebraicClosure ℚ) (IntermediateField.inclusion hle) := by p2m_exact_reverting @_root_.P2MW.S_ModularCurve_finiteAlong_inclusion_xHFunctionFieldBar_x1FunctionFieldBar.solution
