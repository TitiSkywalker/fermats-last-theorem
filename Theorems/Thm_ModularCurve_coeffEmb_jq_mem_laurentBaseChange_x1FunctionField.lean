module
public import Mathlib
public import Definitions.Def_ModularCurve_X1
public import P2M.Util
public import P2M.Sol.S_ModularCurve_coeffEmb_jq_mem_laurentBaseChange_x1FunctionField
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
attribute [-simp] ModularCurve.jqNModC_one

set_option autoImplicit false

theorem ModularCurve.coeffEmb_jq_mem_laurentBaseChange_x1FunctionField
    (L : Type) [Field L] [CharZero L] (N : ℕ) [NeZero N] :
    ModularCurve.coeffEmb L ModularCurve.jq ∈ ModularCurve.laurentBaseChange L (ModularCurve.x1FunctionField N) := by p2m_exact_reverting @_root_.P2MW.S_ModularCurve_coeffEmb_jq_mem_laurentBaseChange_x1FunctionField.solution
