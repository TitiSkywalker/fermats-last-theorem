module
public import Mathlib.AlgebraicGeometry.EllipticCurve.DivisionPolynomial.Basic
public import Mathlib.FieldTheory.Separable
public import P2M.Util
public import P2M.Sol.S_WeierstrassCurve_separable_Psi3
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open WeierstrassCurve
theorem WeierstrassCurve.separable_Psi3 {K : Type*} [Field K] (W : WeierstrassCurve K) (hΔ : W.Δ ≠ 0) (h3 : (3 : K) ≠ 0) : W.Ψ₃.Separable := by p2m_exact_reverting @_root_.P2MW.S_WeierstrassCurve_separable_Psi3.solution
