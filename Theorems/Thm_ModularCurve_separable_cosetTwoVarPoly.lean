module
public import Mathlib
public import Definitions.Def_ModularCurve_X0
public import Definitions.Def_ModularCurve_JqCoeff
public import Definitions.Def_ModularCurve_PrimCosetReps
public import P2M.Util
public import P2M.Sol.S_ModularCurve_separable_cosetTwoVarPoly
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

theorem ModularCurve.separable_cosetTwoVarPoly (K : Type*) [Field K] (N : ℕ) (hN : N ≠ 0)
    (ζ : Kˣ) (hζ : IsPrimitiveRoot ζ N) (J : LaurentSeries K)
    (hJ : J.coeff (-1) ≠ 0) (hJ' : ∀ m : ℤ, m < -1 → J.coeff m = 0) :
    (ModularCurve.cosetTwoVarPoly ζ N J).Separable := by p2m_exact_reverting @_root_.P2MW.S_ModularCurve_separable_cosetTwoVarPoly.solution
