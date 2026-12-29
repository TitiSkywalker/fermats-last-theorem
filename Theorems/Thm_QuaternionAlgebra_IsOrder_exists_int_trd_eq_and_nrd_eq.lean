module
public import Mathlib
public import Definitions.Def_QuaternionAlgebra_Order
public import Definitions.Def_QuaternionAlgebra_ReducedNorm
public import P2M.Util
public import P2M.Sol.S_QuaternionAlgebra_IsOrder_exists_int_trd_eq_and_nrd_eq
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open scoped Quaternion
theorem QuaternionAlgebra.IsOrder.exists_int_trd_eq_and_nrd_eq
    {a b : ℚ} {Λ : Submodule ℤ ℍ[ℚ, a, b]} (hΛ : QuaternionAlgebra.IsOrder Λ)
    {x : ℍ[ℚ, a, b]} (hx : x ∈ Λ) :
    (∃ t n : ℤ, QuaternionAlgebra.trd x = t ∧ QuaternionAlgebra.nrd x = n) ∧
      (∀ r : ℚ, r • (1 : ℍ[ℚ, a, b]) ∈ Λ → ∃ k : ℤ, (k : ℚ) = r) := by p2m_exact_reverting @_root_.P2MW.S_QuaternionAlgebra_IsOrder_exists_int_trd_eq_and_nrd_eq.solution
