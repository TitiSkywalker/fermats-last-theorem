module
public import Mathlib
public import Definitions.Def_WeierstrassCurve_FunctionFieldQuadratic
public import P2M.Util
public import P2M.Sol.S_WeierstrassCurve_Affine_adjoin_yCoord_eq_top
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

theorem WeierstrassCurve.Affine.adjoin_yCoord_eq_top {F : Type*} [Field F] {W : WeierstrassCurve.Affine F} :
    IntermediateField.adjoin (RatFunc F) {WeierstrassCurve.Affine.yCoord W} = ⊤ := by p2m_exact_reverting @_root_.P2MW.S_WeierstrassCurve_Affine_adjoin_yCoord_eq_top.solution
