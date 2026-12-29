module
public import Mathlib
public import Definitions.Def_QuaternionAlgebra_Order
public import P2M.Util
public import P2M.Sol.S_QuaternionAlgebra_IsOrder_finrank_eq_four
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open scoped Quaternion

theorem QuaternionAlgebra.IsOrder.finrank_eq_four {a b : ℚ} {Λ : Submodule ℤ ℍ[ℚ, a, b]}
    (hΛ : QuaternionAlgebra.IsOrder Λ) : Module.finrank ℤ Λ = 4 := by p2m_exact_reverting @_root_.P2MW.S_QuaternionAlgebra_IsOrder_finrank_eq_four.solution
