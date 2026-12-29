module
public import Mathlib
public import Definitions.Def_FLTPrelim_Modularity
public import Definitions.Def_FLTPrelim_Ramification
public import Definitions.Def_EllipticCurve_ZeroComponentAt
public import P2M.Util
public import P2M.Sol.S_WeierstrassCurve_mem_valuationSubring_of_equation
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open WeierstrassCurve WeierstrassCurve.Affine WeierstrassCurve.Affine.Point
theorem WeierstrassCurve.mem_valuationSubring_of_equation {K : Type*} [Field K] [Algebra ℚ K] (W : WeierstrassCurve ℤ) (A : ValuationSubring K) {x y : K} (h : ((W.map (Int.castRingHom ℚ))⁄K).toAffine.Equation x y) (hx : x ∈ A) : y ∈ A := by p2m_exact_reverting @_root_.P2MW.S_WeierstrassCurve_mem_valuationSubring_of_equation.solution
