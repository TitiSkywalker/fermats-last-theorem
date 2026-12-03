import Mathlib
import P2M.Util
import Lean
namespace P2MW.S_WeierstrassCurve_ellipticNet_three

set_option autoImplicit false

open Polynomial WeierstrassCurve

local macro "eval_simp" : tactic =>
  `(tactic| simp only [eval_C, eval_X, eval_neg, eval_add, eval_sub, eval_mul, eval_pow,
    eval_ofNat, eval_zero, eval_one, evalEval])

