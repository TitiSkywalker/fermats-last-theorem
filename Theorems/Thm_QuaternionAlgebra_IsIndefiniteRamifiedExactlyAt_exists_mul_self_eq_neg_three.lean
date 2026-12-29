module
public import Mathlib
public import Definitions.Def_QuaternionAlgebra_ReducedNorm
public import Definitions.Def_QuaternionAlgebra_Order
public import Definitions.Def_CerednikDrinfeld_ShimuraCurve
public import P2M.Util
public import P2M.Sol.S_QuaternionAlgebra_IsIndefiniteRamifiedExactlyAt_exists_mul_self_eq_neg_three
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
attribute [-simp] QuaternionAlgebra.baseChangeRight_tmul QuaternionAlgebra.mapOfAlgebraMapEq_apply QuaternionAlgebra.baseChange_tmul

set_option autoImplicit false

open scoped MatrixGroups Quaternion
open QuaternionAlgebra CerednikDrinfeld

theorem QuaternionAlgebra.IsIndefiniteRamifiedExactlyAt.exists_mul_self_eq_neg_three
    {a b : ℚ} (hB : IsIndefiniteRamifiedExactlyAt a b 2 3) :
    ∃ ξ : ℍ[ℚ, a, b], ξ * ξ = algebraMap ℚ ℍ[ℚ, a, b] (-3) := by p2m_exact_reverting @_root_.P2MW.S_QuaternionAlgebra_IsIndefiniteRamifiedExactlyAt_exists_mul_self_eq_neg_three.solution
