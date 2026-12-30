module
public import Definitions.Def_AlgebraicCurve_PlaceEvaluation
public import Mathlib
public import P2M.Util
public import P2M.Sol.S_AlgebraicCurve_Place_evalAt_algebraMap
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open AlgebraicCurve
theorem AlgebraicCurve.Place.evalAt_algebraMap {K F : Type*} [Field K] [Field F] [Algebra K F] (v : Place K F) (a : K) : v.evalAt (algebraMap K F a) = a := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicCurve_Place_evalAt_algebraMap.solution
