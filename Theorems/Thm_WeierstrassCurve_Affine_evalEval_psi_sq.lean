module
public import Mathlib
public import P2M.Util
public import P2M.Sol.S_WeierstrassCurve_Affine_evalEval_psi_sq
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

theorem WeierstrassCurve.Affine.evalEval_psi_sq {R : Type*} [CommRing R] (W : WeierstrassCurve R) {x y : R} (h : W.toAffine.Equation x y) (n : ℤ) : (W.ψ n).evalEval x y ^ 2 = (W.ΨSq n).eval x := by p2m_exact_reverting @_root_.P2MW.S_WeierstrassCurve_Affine_evalEval_psi_sq.solution
