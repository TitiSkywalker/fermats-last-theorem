module
public import Mathlib
public import Definitions.Def_ModularCurve_X1
public import P2M.Util
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_ModularCurve_coeffEmb_jq_ne_zero

set_option autoImplicit false

theorem solution
    (L : Type) [Field L] [CharZero L] : ModularCurve.coeffEmb L ModularCurve.jq ≠ 0 :=
  (map_ne_zero (ModularCurve.coeffEmb L)).mpr ModularCurve.jq_ne_zero
