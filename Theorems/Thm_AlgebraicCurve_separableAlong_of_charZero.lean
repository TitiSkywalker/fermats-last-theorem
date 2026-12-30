module
public import Definitions.Def_AlgebraicCurve_Correspondence
public import Mathlib.RingTheory.Norm.Basic
public import P2M.Util
public import P2M.Sol.S_AlgebraicCurve_separableAlong_of_charZero
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open AlgebraicCurve
theorem AlgebraicCurve.separableAlong_of_charZero {K F F₁ : Type*} [Field K] [Field F] [Field F₁] [Algebra K F] [Algebra K F₁] [CharZero F] (φ : F →ₐ[K] F₁) (hφ : φ.toRingHom.IsIntegral) : SeparableAlong K φ := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicCurve_separableAlong_of_charZero.solution
