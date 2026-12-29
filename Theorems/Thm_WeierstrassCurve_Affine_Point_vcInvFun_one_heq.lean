module
public import Mathlib
public import Definitions.Def_WeierstrassCurve_VariableChangePointEquiv
public import P2M.Util
public import P2M.Sol.S_WeierstrassCurve_Affine_Point_vcInvFun_one_heq
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

open WeierstrassCurve WeierstrassCurve.Affine

theorem WeierstrassCurve.Affine.Point.vcInvFun_one_heq
    {K : Type*} [Field K] [DecidableEq K]
    (W : WeierstrassCurve.Affine K) (T : W.Point) :
    HEq (Point.vcInvFun (1 : VariableChange K) W T) T := by p2m_exact_reverting @_root_.P2MW.S_WeierstrassCurve_Affine_Point_vcInvFun_one_heq.solution
