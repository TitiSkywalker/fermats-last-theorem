module
public import Mathlib
public import P2M.Util
public import P2M.Sol.S_WeierstrassCurve_Phi_nodalCubic_eq_X_pow
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

universe u

theorem WeierstrassCurve.Phi_nodalCubic_eq_X_pow (R : Type u) [CommRing R] (n : ℤ) :
    (WeierstrassCurve.mk 1 0 0 0 0 : WeierstrassCurve R).Φ n = Polynomial.X ^ (n.natAbs ^ 2) := by p2m_exact_reverting @_root_.P2MW.S_WeierstrassCurve_Phi_nodalCubic_eq_X_pow.solution
