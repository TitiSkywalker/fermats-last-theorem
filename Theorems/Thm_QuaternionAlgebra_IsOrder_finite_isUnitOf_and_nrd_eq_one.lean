module
public import Mathlib
public import Definitions.Def_QuaternionAlgebra_Order
public import Definitions.Def_QuaternionAlgebra_ReducedNorm
public import P2M.Util
public import P2M.Sol.S_QuaternionAlgebra_IsOrder_finite_isUnitOf_and_nrd_eq_one
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open scoped Quaternion
theorem QuaternionAlgebra.IsOrder.finite_isUnitOf_and_nrd_eq_one
    {a b : ℚ} (ha : a < 0) (hb : b < 0) {Λ : Submodule ℤ ℍ[ℚ, a, b]}
    (hΛ : QuaternionAlgebra.IsOrder Λ) :
    Finite {u : ℍ[ℚ, a, b] // QuaternionAlgebra.IsUnitOf Λ u} ∧
      ∀ u : ℍ[ℚ, a, b], QuaternionAlgebra.IsUnitOf Λ u → QuaternionAlgebra.nrd u = 1 := by p2m_exact_reverting @_root_.P2MW.S_QuaternionAlgebra_IsOrder_finite_isUnitOf_and_nrd_eq_one.solution
