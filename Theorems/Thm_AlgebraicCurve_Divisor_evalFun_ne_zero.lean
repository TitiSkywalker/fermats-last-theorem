module
public import Definitions.Def_AlgebraicCurve_PlaceEvaluation
public import Mathlib
public import P2M.Util
public import P2M.Sol.S_AlgebraicCurve_Divisor_evalFun_ne_zero
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open AlgebraicCurve
theorem AlgebraicCurve.Divisor.evalFun_ne_zero {K F : Type*} [Field K] [Field F] [Algebra K F] {f : F} {D : Divisor K F} (h : ∀ v ∈ D.support, Place.evalAt v f ≠ 0) : Divisor.evalFun f D ≠ 0 := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicCurve_Divisor_evalFun_ne_zero.solution
