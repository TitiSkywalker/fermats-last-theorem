module
public import Mathlib
public import Definitions.Def_ModularCurve_X1
public import P2M.Util
public import P2M.Sol.S_ModularCurve_coeffEmb_jq_ne_zero
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

theorem ModularCurve.coeffEmb_jq_ne_zero
    (L : Type) [Field L] [CharZero L] : ModularCurve.coeffEmb L ModularCurve.jq ≠ 0 := by p2m_exact_reverting @_root_.P2MW.S_ModularCurve_coeffEmb_jq_ne_zero.solution
