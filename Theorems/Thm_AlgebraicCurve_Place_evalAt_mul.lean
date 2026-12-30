module
public import Definitions.Def_AlgebraicCurve_PlaceEvaluation
public import Mathlib
public import P2M.Util
public import P2M.Sol.S_AlgebraicCurve_Place_evalAt_mul
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open AlgebraicCurve
theorem AlgebraicCurve.Place.evalAt_mul {K F : Type*} [Field K] [Field F] [Algebra K F] (v : Place K F) (hv : v.IsRational) {f g : F} (hf : f ∈ v.toValuationSubring) (hg : g ∈ v.toValuationSubring) : v.evalAt (f * g) = v.evalAt f * v.evalAt g := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicCurve_Place_evalAt_mul.solution
