module
public import Mathlib
public import P2M.Util
public import P2M.Sol.S_WeierstrassCurve_Affine_CoordinateRing_exists_eq_XYIdeal
public import Definitions.Def_EllipticCurve_FunctionFieldPullback
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open Polynomial WeierstrassCurve WeierstrassCurve.Affine WeierstrassCurve.Affine.CoordinateRing
open scoped Polynomial.Bivariate
