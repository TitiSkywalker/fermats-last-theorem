module
public import Mathlib
public import Definitions.Def_WeierstrassCurve_Velu
public import Definitions.Def_WeierstrassCurve_VeluOrderTwo
public import Definitions.Def_WeierstrassCurve_VeluPointMap2
public import P2M.Util
public import P2M.Sol.S_WeierstrassCurve_veluPointMap2_surjective_of_isAlgClosed
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

open Polynomial WeierstrassCurve WeierstrassCurve.Affine
theorem WeierstrassCurve.veluPointMap2_surjective_of_isAlgClosed
    {K : Type*} [Field K] [DecidableEq K] [IsAlgClosed K] (W : WeierstrassCurve K) [W.IsElliptic]
    (h2 : (2 : K) ≠ 0) {x₀ y₀ : K} (hQ : W.toAffine.Equation x₀ y₀)
    (hgy : W.veluGy x₀ y₀ = 0) (hΔ : (W.veluQuotient2 x₀ y₀).Δ ≠ 0) :
    Function.Surjective (veluPointMap2 h2 hQ hgy hΔ) := by p2m_exact_reverting @_root_.P2MW.S_WeierstrassCurve_veluPointMap2_surjective_of_isAlgClosed.solution
