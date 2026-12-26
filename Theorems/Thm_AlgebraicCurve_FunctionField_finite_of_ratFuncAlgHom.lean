module
public import Mathlib
public import P2M.Util
public import P2M.Sol.S_AlgebraicCurve_FunctionField_finite_of_ratFuncAlgHom
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

theorem AlgebraicCurve.FunctionField.finite_of_ratFuncAlgHom {K F : Type*} [Field K] [Field F] [Algebra K F] [Algebra (RatFunc K) F] [IsScalarTower K (RatFunc K) F] [FiniteDimensional (RatFunc K) F] (φ : RatFunc K →ₐ[K] F) : @Module.Finite (RatFunc K) F _ _ (φ.toRingHom.toAlgebra).toModule := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicCurve_FunctionField_finite_of_ratFuncAlgHom.solution
