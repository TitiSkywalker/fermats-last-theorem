module
public import Mathlib
public import Definitions.Def_ModularCurve_XHDifferentialsModL
public import P2M.Sol.S_ModularCurve_heckeBetaModLHDefined
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

theorem ModularCurve.heckeBetaModLHDefined
    (K : Type*) [Field K] (N : ℕ) [NeZero N] (H' : Subgroup (ZMod N)ˣ) (ℓ : ℕ) [NeZero ℓ] :
    ModularCurve.HeckeBetaModLHDefined K N H' ℓ := by p2m_exact_reverting @_root_.P2MW.S_ModularCurve_heckeBetaModLHDefined.solution
