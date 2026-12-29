module
public import Mathlib.AlgebraicGeometry.EllipticCurve.Weierstrass
public import P2M.Util
public import P2M.Sol.S_WeierstrassCurve_Delta_ne_one_and_Delta_ne_neg_one
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open WeierstrassCurve
theorem WeierstrassCurve.Delta_ne_one_and_Delta_ne_neg_one (W : WeierstrassCurve ℤ) : W.Δ ≠ 1 ∧ W.Δ ≠ -1 := by p2m_exact_reverting @_root_.P2MW.S_WeierstrassCurve_Delta_ne_one_and_Delta_ne_neg_one.solution
