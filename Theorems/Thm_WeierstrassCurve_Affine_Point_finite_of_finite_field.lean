module
public import Mathlib
public import P2M.Util
public import P2M.Sol.S_WeierstrassCurve_Affine_Point_finite_of_finite_field
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open WeierstrassCurve WeierstrassCurve.Affine WeierstrassCurve.Affine.Point
theorem WeierstrassCurve.Affine.Point.finite_of_finite_field
    {F : Type*} [Field F] [DecidableEq F] [Finite F] (W : Affine F) :
    Finite W.Point := by p2m_exact_reverting @_root_.P2MW.S_WeierstrassCurve_Affine_Point_finite_of_finite_field.solution
