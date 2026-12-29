module
public import Mathlib
public import Definitions.Def_QuaternionAlgebra_Order
public import Definitions.Def_QuaternionAlgebra_ReducedNorm
public import P2M.Util
public import P2M.Sol.S_QuaternionAlgebra_norm_nrd_add_le_max_of_forall_isUnit
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

open scoped Quaternion

theorem QuaternionAlgebra.norm_nrd_add_le_max_of_forall_isUnit
    (p : ℕ) [Fact p.Prime] (a b : ℚ_[p])
    (hdiv : ∀ x : ℍ[ℚ_[p], a, b], x ≠ 0 → IsUnit x)
    (x y : ℍ[ℚ_[p], a, b]) :
    ‖QuaternionAlgebra.nrd (x + y)‖ ≤ max ‖QuaternionAlgebra.nrd x‖ ‖QuaternionAlgebra.nrd y‖ := by p2m_exact_reverting @_root_.P2MW.S_QuaternionAlgebra_norm_nrd_add_le_max_of_forall_isUnit.solution
