module
public import Mathlib
public import Definitions.Def_WeierstrassCurve_FunctionFieldQuadratic
public import P2M.Util
public import P2M.Sol.S_WeierstrassCurve_Affine_finiteDimensional_ratFunc_functionField
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

theorem WeierstrassCurve.Affine.finiteDimensional_ratFunc_functionField {F : Type*} [Field F] (W : WeierstrassCurve.Affine F) :
    FiniteDimensional (RatFunc F) W.FunctionField := by p2m_exact_reverting @_root_.P2MW.S_WeierstrassCurve_Affine_finiteDimensional_ratFunc_functionField.solution
